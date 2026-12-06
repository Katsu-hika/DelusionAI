import 'package:chatia_proj/core/locator.dart';
import 'package:chatia_proj/core/snackbar_service.dart';
import 'package:chatia_proj/materials/textfield.dart';
import 'package:chatia_proj/models/recent_chat.dart';
import 'package:chatia_proj/repository/chat_repository.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class GroupChatSummary {
  String name;
  String description;

  GroupChatSummary({required this.name, required this.description});
}

class RecentGroupChatsPage extends StatefulWidget {
  final int groupId;
  const RecentGroupChatsPage({required this.groupId, super.key});

  @override
  State<RecentGroupChatsPage> createState() => _RecentGroupChatsPageState();
}

class _RecentGroupChatsPageState extends State<RecentGroupChatsPage> {
  late Stream<List<RecentChat>> _recentChatsStream;
  final TextEditingController _nameController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _recentChatsStream = locator<ChatRepository>().watchRecentChatsFromGroup(widget.groupId);
  }

  @override
  void dispose(){
    super.dispose();
    _nameController.dispose();
  }

  Future _editChatName(int chatId, String newChatName) async{
    //edit the chat name
    await locator<ChatRepository>().updateChatName(chatId, newChatName);
  }

  Future _deleteChat(int chatId) async{
    //delete the chat
    await locator<ChatRepository>().deleteChat(chatId);
  }


  void _showEditChatSummaryDialog(RecentChat recentChat) {
    _nameController.text = recentChat.chatName;

    showDialog(
      context: context,
      builder: (BuildContext context) {
        return GestureDetector(
          onTap: () => FocusScope.of(context).unfocus(),
          child: AlertDialog(
            title: const Text('Edit Chat'),
            content: CustomTextField(
              controller: _nameController,
              label: const Text("Chat Name"),
            ),
            actions: [
              TextButton(
                onPressed: () {
                  Navigator.of(context).pop();
                },
                child: const Text('Cancel'),
              ),
              ElevatedButton(
                onPressed: () async{
                  if (_nameController.text.isNotEmpty) {
                    await _editChatName(recentChat.chatId, _nameController.text);
                    if(context.mounted){
                      Navigator.of(context).pop();
                    }
                  } else {
                    SnackbarService.showSnackbar('Please enter a chat name');
                  }
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
                  foregroundColor: Colors.white,
                ),
                child: const Text('OK'),
              ),
            ],
          ),
        );
      },
    );
  }

  void _showDeleteConfirmationDialog(RecentChat recentChat) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Delete Chat'),
          content: Text(
            'Are you sure you want to delete "${recentChat.chatName}"?',
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
              },
              child: const Text('Cancel'),
            ),
            TextButton(
              onPressed: () async{
                await _deleteChat(recentChat.chatId);
                if(context.mounted){
                  Navigator.of(context).pop();
                }
              },
              child: const Text('Delete', style: TextStyle(color: Colors.red),),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Chats'), 
        ),
        body: StreamBuilder<List<RecentChat>>(
          stream: _recentChatsStream, 
          builder: (context, snapshot){
            if(snapshot.connectionState == ConnectionState.waiting){
              return const Center(child: CircularProgressIndicator());
            }
            if(snapshot.hasError){
              return Padding(
                padding: const EdgeInsetsGeometry.all(20),
                child: Center(child: Text("An error occurred.\n${snapshot.error}", textAlign: TextAlign.center))
              );
            }
            try{
              final recentChats = snapshot.data!;
              if(recentChats.isEmpty){
                return const Padding(
                  padding: EdgeInsetsGeometry.all(20),
                  child: Center(child: Text("Oops! There is no chat with this character to show. Create a new one!", textAlign: TextAlign.center,))
                );
              }
              
              return ListView.builder(
                itemCount: recentChats.length,
                itemBuilder: (context, index) {
                  return Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 4.0, vertical: 4.0),
                    child: ListTile(
                      title: Text(
                        recentChats[index].chatName,
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                      subtitle: Text(
                        "Last Message Time:\n(${recentChats[index].lastMessageTimestamp.day}/${recentChats[index].lastMessageTimestamp.month}/${recentChats[index].lastMessageTimestamp.year} - ${recentChats[index].lastMessageTimestamp.hour}:${recentChats[index].lastMessageTimestamp.minute})",
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                      trailing: SizedBox(
                        width: 100,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            IconButton(
                              icon: const Icon(Icons.edit),
                              onPressed: () => _showEditChatSummaryDialog(recentChats[index]),
                            ),
                            IconButton(
                              icon: const Icon(Icons.delete),
                              onPressed: () => _showDeleteConfirmationDialog(recentChats[index]),
                              color: Colors.red,
                            ),
                          ],
                        ),
                      ),
                      onTap: (){
                        locator<GoRouter>().go("/groups/${widget.groupId}/vnchat/${recentChats[index].chatId}");
                      }
                    ),
                  );
                },
              );
            }
            catch(e){
              debugPrint("Ocorreu um erro ao puxar a informação: $e");
              return const SizedBox.shrink();
            }
          }
        ),
      ),
    );
  }
}
