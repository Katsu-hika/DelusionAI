
import 'dart:io';

import 'package:chatia_proj/core/constants.dart';
import 'package:chatia_proj/core/locator.dart';
import 'package:chatia_proj/core/snackbar_service.dart';
import 'package:chatia_proj/materials/custom_text_button.dart';
import 'package:chatia_proj/materials/future_button.dart';
import 'package:chatia_proj/materials/error_page.dart';
import 'package:chatia_proj/models/character.dart';
import 'package:chatia_proj/models/chat.dart';
import 'package:chatia_proj/models/group_model.dart';
import 'package:chatia_proj/repository/character_repository.dart';
import 'package:chatia_proj/repository/chat_repository.dart';
import 'package:chatia_proj/repository/group_repository.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';


class GroupProfilePage extends StatefulWidget {
  final int groupId;
  const GroupProfilePage({
    super.key,
    required this.groupId
  });

  @override
  State<GroupProfilePage> createState() => _GroupProfilePageState();
}

class _GroupProfilePageState extends State<GroupProfilePage> {
  late Stream<GroupModel> groupStream;

  @override
  void initState(){
    super.initState();
    groupStream = locator<GroupRepository>().watchGroup(widget.groupId);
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
                value: 'edit visual novel greeting',
                child: Text("Edit Visual Novel Scenarios"),
              ),
              const PopupMenuItem<String>(
                value: 'delete group',
                child: Text("Delete Group", style: TextStyle(color: Colors.red)),
              ),
            ],
            onSelected: (String value) async{
              if(value == 'recent chats') {
                return locator<GoRouter>().go("/groups/${widget.groupId}/chats");
              }
              if(value == 'edit visual novel greeting'){
                return locator<GoRouter>().go("/groups/${widget.groupId}/visualnovelgreetings");
              }
              if(value == "delete group"){
                confirmDelete();
              }
            },
          )
        ],
      ),
      extendBodyBehindAppBar: true,
      resizeToAvoidBottomInset: false,
      body: StreamBuilder<GroupModel>(
        stream: groupStream,
        builder: (context, snapshot){
          if(snapshot.connectionState == ConnectionState.waiting){
            return waitingWidget();
          }

          if(snapshot.hasError) return ErrorPage(errorException: snapshot.error);

          if(snapshot.data == null){
            return const ErrorPage(errorException: "This character doesn't exist anymore.");
          }

          final GroupModel group = snapshot.data!;
          final character1Future = locator<CharacterRepository>().getCharacter(group.characterId1);
          final character2Future = locator<CharacterRepository>().getCharacter(group.characterId2);

          return FutureBuilder<List<Character>>(
            future: Future.wait([character1Future, character2Future]),
            builder: (context, futureSnapshot) {
              if (futureSnapshot.connectionState == ConnectionState.waiting) {
                return waitingWidget();
              }

              if (futureSnapshot.hasError) {
                return ErrorPage(errorException: futureSnapshot.error);
              }

              final characters = futureSnapshot.data ?? const <Character>[];
              if (characters.length < 2) {
                return const ErrorPage(errorException: "One or more characters no longer exist.");
              }

              final Character character1 = characters[0];
              final Character character2 = characters[1];

              return Stack(
                children:[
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
                                            Stack(
                                          children: [
                                            Container(
                                              height: gcPhotoHeight,
                                              width: gcPhotoWidth,
                                              decoration: BoxDecoration(
                                                borderRadius: const BorderRadius.only(topLeft: Radius.circular(5), topRight: Radius.circular(5)),
                                                border: Border.all(color: Colors.white, width: 2),
                                                image: character1.photoPath != null ? DecorationImage(image: FileImage(File(character1.photoPath!)), fit: BoxFit.cover) : null,
                                                boxShadow: [
                                                  const BoxShadow(
                                                    color: Color.fromARGB(180, 0, 0, 0), // Cor da sombra com opacidade
                                                    spreadRadius: 0, // O quanto a sombra vai se espalhar além do tamanho do container
                                                    blurRadius: 4,   // O quão "esfumada" (suave) a sombra vai ser
                                                    offset: Offset(1, 0), // Deslocamento da sombra (X = horizontal, Y = vertical)
                                                  ),
                                                ]
                                              ),
                                            ),
                                            Padding(
                                              padding: const EdgeInsetsGeometry.only(left: 20, top: 20),
                                              child: Container(
                                                height: gcPhotoHeight,
                                                width: gcPhotoWidth,
                                                decoration: BoxDecoration(
                                                  borderRadius: const BorderRadius.only(topLeft: Radius.circular(5), topRight: Radius.circular(5)),
                                                  border: Border.all(color: Colors.white, width: 2),
                                                  image: character2.photoPath != null ? DecorationImage(image: FileImage(File(character2.photoPath!)), fit: BoxFit.cover) : null,
                                                  boxShadow: [
                                                    const BoxShadow(
                                                      color: Color.fromARGB(180, 0, 0, 0), // Cor da sombra com opacidade
                                                      spreadRadius: 0, // O quanto a sombra vai se espalhar além do tamanho do container
                                                      blurRadius: 4,   // O quão "esfumada" (suave) a sombra vai ser
                                                      offset: Offset(1, 0), // Deslocamento da sombra (X = horizontal, Y = vertical)
                                                    ),
                                                  ]
                                                ),
                                              ),
                                            ),
                                          ],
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
                                                      Text(group.name ?? "${character1.name} and ${character2.name}", style: TextStyle(fontSize: 18, color: Theme.of(context).listTileTheme.titleTextStyle?.color), maxLines: 1, overflow: TextOverflow.ellipsis,),
                                                      const SizedBox(height:5),
                                                      //TagField(characterId: character.id!),
                                                    ],
                                                  ),
                                                ),
                                                StreamBuilder<Chat?>(
                                                  stream: locator<ChatRepository>().watchLastChatWithGroup(widget.groupId),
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
                                                              locator<GoRouter>().go('/groups/${widget.groupId}/vnchat/${recentChat.id!}');
                                                            }
                                                            else{
                                                              //vai para a tela de criar novo chat
                                                              locator<GoRouter>().go("/groups/${widget.groupId}/visualnovelgreetings");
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
                                                              return locator<GoRouter>().go("/groups/${widget.groupId}/visualnovelgreetings");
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
      );
    },
  ),
    );
  }

  void confirmDelete() {
    showDialog(
      context: context, builder: (context) {
        return AlertDialog(
          title: const Text('Confirm deletion'),
          content: const Text('Are you sure you want to delete this group? This action cannot be undone.'),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('Cancel'),
            ),
            TextButton(
              onPressed: () async{
                try{
                  await locator<GroupRepository>().deleteGroup(widget.groupId);
                  SnackbarService.showSnackbar("Group has been deleted.");
                  return locator<GoRouter>().go("/");
                } 
                catch (e) {
                  SnackbarService.showSnackbar("An error occurred while deleting the group.");
                  debugPrint("ocorreu um erro ao excluir o grupo: $e");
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
}