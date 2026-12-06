import 'package:chatia_proj/core/locator.dart';
import 'package:chatia_proj/core/snackbar_service.dart';
import 'package:chatia_proj/materials/error_page.dart';
import 'package:chatia_proj/materials/textfield.dart';
import 'package:chatia_proj/models/character.dart';
import 'package:chatia_proj/models/visual_novel_greeting.dart';
import 'package:chatia_proj/models/vn_message.dart';
import 'package:chatia_proj/repository/appsettings_repository.dart';
import 'package:chatia_proj/repository/character_repository.dart';
import 'package:chatia_proj/repository/chat_repository.dart';
import 'package:chatia_proj/repository/message_repository.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class CreateVnChatPage extends StatelessWidget {
  final int characterId;
  const CreateVnChatPage({super.key, required this.characterId});

  @override
  Widget build(BuildContext context) {
    final nameController = TextEditingController();
    bool processing = false;
    return Scaffold(
      appBar: AppBar(
        title: const Text("Create Visual Novel Chat"),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsetsGeometry.symmetric(vertical: 10, horizontal: 10),
          child: Column(
            spacing: 20,
            children: [
              CustomTextField(
                controller: nameController,
                label: const Text("Chat Name (optional)"),
                maxLines: 1,
                keyboardType: TextInputType.name,
                textCapitalization: TextCapitalization.sentences,
              ),
              const Text("Select the initial greeting you want to start the chat"),
              FutureBuilder<Character>(
                future: locator<CharacterRepository>().getCharacterWithVisualNovelGreetings(characterId),
                builder: (context, snapshot){
                  if(snapshot.connectionState == ConnectionState.waiting){
                    return const Center(child: CircularProgressIndicator());
                  }
                  if(snapshot.hasError){
                    return ErrorPage(errorException: snapshot.error);
                  }
                  if(snapshot.data == null){
                    return const ErrorPage(errorException: "Character not found",);
                  }
                  final character = snapshot.data!;
                  if(character.visualNovelScenarios == null){
                    return Column(
                      spacing: 10,
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        const Text("Your character doesn't have a visual novel greeting. Create one on edit character page"),
                        TextButton(
                          onPressed: () => locator<GoRouter>().go("/characters/$characterId/edit/visualnovelgreetings"), 
                          child: const Text("Go to Visual Novel Greetings page of this character.")
                        )
                      ],
                    );
                  }
                  final List<VisualNovelScenarioModel> listScenarios = [];
                  for(var vnGreeting in character.visualNovelScenarios!){
                    listScenarios.add(vnGreeting);
                  }
                  return Expanded(
                    child: SingleChildScrollView(
                      child: Column(
                        spacing: 10,
                        children: [
                          for(int i = 0; i < listScenarios.length; i++)...[
                            InkWell(
                              onTap: () async{
                                if(processing == false){
                                  processing = true;
                                  final chatName = nameController.text.isEmpty ? character.name : nameController.text;
                                  try{
                                    int chatId = await _createNewChat(character, listScenarios[i], chatName);
                                    SnackbarService.showSnackbar("VN Chat criada");
                                    processing = false;
                                    locator<GoRouter>().go('/characters/$characterId/vnchat/$chatId');
                                  }
                                  catch (e){
                                    SnackbarService.showSnackbar(e.toString());
                                  }
                                }
                              },
                              child: Card(
                                child: Padding(
                                  padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 5),
                                  child: Column(
                                    spacing: 5,
                                    children: [
                                      Align(
                                        alignment: AlignmentGeometry.centerStart,
                                        child: Text("Greeting #${(i+1)}", style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),),
                                      ),
                                      Text(listScenarios[i].scenarioSummary ?? "[Visual Novel Greetings without scenario summary]", maxLines: 2, overflow: TextOverflow.ellipsis),
                                    ]
                                  )
                                ),
                              ),
                            ),
                          ],
                        ]
                      ),
                    ),
                  );
                },
              )
            ],
          )
        )
      ),
    );
  }
  
  Future<int> _createNewChat(Character character, VisualNovelScenarioModel vnScenario, String chatName) async {
    final personaId = await locator<AppsettingsRepository>().getDefaultPersona();
    if(personaId == null){
      throw Exception("Default persona not found. Go to settings and set a default persona.");
    }
    final newChatId = await locator<ChatRepository>().createNewVnChat(characterId, personaId, chatName, vnScenario.id!);
    final persona = await locator<CharacterRepository>().getCharacter(personaId);
    final String formattedMessage = vnScenario.content
      .replaceAll("<BOT>", character.name)
      .replaceAll("{{char}}", character.name)
      .replaceAll("<USER>", persona.name)
      .replaceAll("{{user}}", persona.name);
    
    await locator<MessageRepository>().sendVnMessage(
      VnMessage(chatId: newChatId, senderId: characterId, isPersona: false, content: formattedMessage, timestamp: DateTime.now())
    );
    return newChatId;
  }
}