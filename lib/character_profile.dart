
import 'dart:io';

import 'package:chatia_proj/core/constants.dart';
import 'package:chatia_proj/core/locator.dart';
import 'package:chatia_proj/core/snackbar_service.dart';
import 'package:chatia_proj/materials/custom_text_button.dart';
import 'package:chatia_proj/materials/future_button.dart';
import 'package:chatia_proj/materials/error_page.dart';
import 'package:chatia_proj/materials/expandable_container.dart';
import 'package:chatia_proj/materials/tag_field.dart';
import 'package:chatia_proj/models/character.dart';
import 'package:chatia_proj/models/chat.dart';
import 'package:chatia_proj/repository/character_repository.dart';
import 'package:chatia_proj/repository/chat_repository.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';


class CharacterProfilePage extends StatefulWidget {
  final int characterId;
  const CharacterProfilePage({
    super.key,
    required this.characterId
  });

  @override
  State<CharacterProfilePage> createState() => _CharacterProfilePageState();
}

class _CharacterProfilePageState extends State<CharacterProfilePage> {
  late Stream<Character> characterStream;

  @override
  void initState(){
    super.initState();
    characterStream = locator<CharacterRepository>().watchCharacterWithFullDetails(widget.characterId);
  }

  @override
  void dispose() {
    super.dispose();
  }

  Widget waitingWidget(){
    return const Scaffold(
      body: Center(
        child: CircularProgressIndicator()
      )
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        actions: [
          PopupMenuButton<String>(
            position: PopupMenuPosition.under,
            icon: const Icon(Icons.more_horiz),
            itemBuilder: (BuildContext context) => [
              const PopupMenuItem<String>(
                value: 'recent chats',
                child: Text("Recent Chats"),
              ),
              const PopupMenuItem<String>(
                value: 'edit profile',
                child: Text("Edit Character Profile"),
              ),
              const PopupMenuItem<String>(
                value: 'edit visual novel greeting',
                child: Text("Edit Visual Novel Scenarios"),
              ),
              const PopupMenuItem<String>(
                value: 'delete character',
                child: Text("Delete Character", style: TextStyle(color: Colors.red)),
              ),
            ],
            onSelected: (String value) async{
              if(value == 'recent chats') {
                return locator<GoRouter>().go("/characters/${widget.characterId}/chats");
              }
              if(value == 'edit profile') {
                return locator<GoRouter>().go('/characters/${widget.characterId}/editprofile');
              }
              if(value == 'edit visual novel greeting'){
                return locator<GoRouter>().go("/characters/${widget.characterId}/visualnovelgreetings");
              }
              if(value == "delete character"){
                confirmDelete();
              }
            },
          )
        ],
      ),
      extendBodyBehindAppBar: true,
      resizeToAvoidBottomInset: false,
      body: StreamBuilder<Character>(
        stream: characterStream,
        builder: (context, snapshot){
          if(snapshot.connectionState == ConnectionState.waiting){
            return waitingWidget();
          }

          if(snapshot.hasError) return ErrorPage(errorException: snapshot.error);

          if(snapshot.data == null){
            return const ErrorPage(errorException: "This character doesn't exist anymore.");
          }

          final Character character = snapshot.data!;

          return Stack(
            children:[
              if (character.bannerPath != null)
                Positioned.fill(
                  child: ShaderMask(
                    blendMode: BlendMode.dstIn,
                    shaderCallback: (bounds){
                      return const LinearGradient(
                        begin: Alignment.topLeft, //começa de cima
                        end: Alignment.bottomRight, //termina embaixo
                        colors: [
                          Colors.white,
                          Colors.transparent
                        ],
                        stops: [0.0, 0.5],
                      ).createShader(bounds);
                    },
                    child: Image.file(
                      File(character.bannerPath!),
                      fit: BoxFit.cover,
                    ),
                  ),
                ),

              SafeArea(
                child: SizedBox(
                  width: double.infinity,
                  child: Padding(
                    padding: const EdgeInsetsGeometry.symmetric(horizontal: 15),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Expanded(
                            child: Column(
                              children: [
                                Column(
                                  spacing: 10,
                                  children: [
                                    const SizedBox(height:10),
                                    Row(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        //foto
                                        Container(
                                          height: gcPhotoHeight,
                                          width: gcPhotoWidth,
                                          decoration: BoxDecoration(
                                            borderRadius: const BorderRadius.only(topLeft: Radius.circular(5), topRight: Radius.circular(5)),
                                            border: Border.all(color: Colors.white, width: 2),
                                            image: character.photoPath != null ? DecorationImage(image: FileImage(File(character.photoPath!)), fit: BoxFit.cover) : null,
                                            boxShadow: [
                                              const BoxShadow(
                                                color: Color.fromARGB(180, 0, 0, 0),
                                                spreadRadius: 0,
                                                blurRadius: 4,
                                                offset: Offset(1, 0),
                                              ),
                                            ]
                                          ),
                                        ),
                                        const SizedBox(width: 15),
                                        //conteudo
                                        Expanded(
                                          child: SizedBox(
                                            height: gcPhotoHeight,
                                            width: gcPhotoWidth,
                                            child: Column(
                                              crossAxisAlignment: CrossAxisAlignment.start,
                                              children: [
                                                Expanded(
                                                  child: Column(
                                                    crossAxisAlignment: CrossAxisAlignment.start,
                                                    children: [
                                                      const SizedBox(height:5),
                                                      Text(character.name, style: TextStyle(fontSize: 18, color: Theme.of(context).listTileTheme.titleTextStyle?.color), maxLines: 1, overflow: TextOverflow.ellipsis,),
                                                      const SizedBox(height:5),
                                                      //TagField(characterId: character.id!),
                                                    ],
                                                  ),
                                                ),
                                                StreamBuilder<Chat?>(
                                                  stream: locator<ChatRepository>().watchLastChatWithCharacter(widget.characterId),
                                                  builder: (context, snapshot){
                                                    if(snapshot.connectionState == ConnectionState.waiting) {
                                                      return const Center(child: CircularProgressIndicator());
                                                    }
                                                    final Chat? recentChat = snapshot.data;
                                                    return Column(
                                                      children: [
                                                        FutureButton(
                                                          width: double.infinity,
                                                          onPressed: () async{
                                                            //se existe um chat
                                                            if(recentChat != null){
                                                              //mostre ao usuario de que existe um chat e deixe ele decidir
                                                              locator<GoRouter>().go('/characters/${widget.characterId}/vnchat/${recentChat.id!}');
                                                            }
                                                            else{
                                                              //vai para a tela de criar novo chat
                                                              locator<GoRouter>().go("/characters/${widget.characterId}/visualnovelgreetings");
                                                            }
                                                          },
                                                          buttonStyle: ElevatedButton.styleFrom(
                                                            padding: const EdgeInsets.only(top: 10, bottom: 10),
                                                            backgroundColor: Theme.of(context).colorScheme.primary,
                                                            foregroundColor: Theme.of(context).colorScheme.onPrimary,
                                                            shape: const RoundedRectangleBorder(
                                                              borderRadius: BorderRadius.all(Radius.circular(5))
                                                            ),
                                                          ),
                                                          child: Text(recentChat != null ? "Continue Chat" : "Start Chat", style: const TextStyle(fontSize: 17)),
                                                        ),
                                                        if(recentChat != null)
                                                          FutureTextButton(
                                                            onPressed: () async {
                                                              SnackbarService.showSnackbar("Tap on the visual novel you want to start the chat.");
                                                              return locator<GoRouter>().go("/characters/${widget.characterId}/visualnovelgreetings");
                                                            },
                                                            child: const Text("Or start new chat"),
                                                          ),
                                                      ],
                                                    );
                                                  }
                                                ),
                                              ],
                                            ),
                                          ),
                                        ),
                                      ]
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 40),
                                Expanded(
                                  child: SingleChildScrollView(
                                    child: Padding(
                                      padding: const EdgeInsets.symmetric(vertical: 10),
                                      child: Column(
                                        spacing: 20,
                                        children: [
                                          //Descrição
                                          character.description == null
                                          ? const SizedBox.shrink()
                                          :
                                          ExpandableTextContainer(
                                            title: "Description", 
                                            content: character.description!,
                                            maxLines: null,
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ),
                                FutureTextButton(
                                  onPressed: () async {
                                    await Navigator.push(
                                      context,
                                      PageRouteBuilder(
                                        //Impede que a tela por baixo seja descartada ou escondida
                                        opaque: false,
                                        transitionDuration: const Duration(milliseconds: 300),
                                        reverseTransitionDuration: const Duration(milliseconds: 300),
                                        //constroi a widget
                                        pageBuilder: (context, animation, secondaryAnimation){
                                          return moreDetails(character);
                                        },
                                        transitionsBuilder: (context, animation, secondaryAnimation, child){
                                          return FadeTransition(opacity: animation, child: child);
                                        }
                                      )
                                    );
                                  }, 
                                  icon: const Icon(Icons.read_more),
                                  child: const Text("Tap for more details")
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
              ),
            ],
          );
        }
      )
    );
  }

  Widget moreDetails(Character character){
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () => Navigator.pop(context), 
          icon: const Icon(Icons.arrow_back, color: Colors.white)
        ),
        backgroundColor: const Color.fromARGB(200, 0, 0, 0),
        title: Text(character.name, style: const TextStyle(color: Colors.white),),
        centerTitle: true,
      ),
      body: Stack(
        children: [
          Positioned.fill(
            child: Container(
              color: const Color.fromARGB(200, 0, 0, 0),
            )
          ),
          SafeArea(
            child: Padding(
              padding: const EdgeInsetsGeometry.all(5),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: SingleChildScrollView(
                      child: Column(
                        spacing: 20,
                        children: [
                          ExpandableTextContainer(
                            title: "Description", content: character.description ?? "[Empty]", maxLines: 4
                          ),
                          ExpandableTextContainer(
                            title: "Examples of dialogue", content: character.exampleDialogue ?? "[Empty]", maxLines: 4
                          ),
                          if(character.visualNovelScenarios?.isNotEmpty ?? false)...[
                            for(int i = 0; i < character.visualNovelScenarios!.length; i++)
                              ExpandableTextContainer(
                                title: "Visual Novel Scenario #${i+1}", content: character.visualNovelScenarios![i].scenarioSummary ?? "[Undefined Scenario Summary]", maxLines: 2
                              ),
                          ],
                        ],
                      )
                    ),
                  ),
                  Center(child: TextButton(onPressed: () => Navigator.pop(context), child: const Text("Back"),))
                ],
              ),
            ),
          ),
        ],
      )
    );
  }

  void confirmDelete() {
    showDialog(
      context: context, builder: (context) {
        return AlertDialog(
          title: const Text('Confirm deletion'),
          content: const Text('Are you sure you want to delete this character? This action cannot be undone.'),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('Cancel'),
            ),
            TextButton(
              onPressed: () async{
                try{
                  await locator<CharacterRepository>().deleteCharacter(widget.characterId);
                  SnackbarService.showSnackbar("Character has been deleted.");
                  return locator<GoRouter>().go("/");
                } 
                catch (e) {
                  SnackbarService.showSnackbar("An error occurred while deleting the character.");
                  debugPrint("ocorreu um erro ao excluir o personagem: $e");
                  if(context.mounted) Navigator.of(context).pop();
                }
              },
              style: TextButton.styleFrom(foregroundColor: Theme.of(context).colorScheme.error),
              child: const Text('Delete'),
            ),
          ],
        );
      }
    );
  }

  
  Future<String?> _continueOrStartNewChat() async {
    final String? choice = await showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Continue Chat?'),
          content: const Text('You have a recent chat with this character. Continue or create a new one?'),
          actions: [
            // Continuar
            TextButton(
              onPressed: () {
                locator<GoRouter>().pop("continue");
              },
              child: const Text('Continue'),
            ),
            // Criar
            TextButton(
              onPressed: () {
                locator<GoRouter>().pop("create");
              },
              child: const Text('Create New'),
            ),
          ],
        );
      },
    );
    return choice;
  }
}


