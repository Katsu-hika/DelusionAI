import 'package:chatia_proj/core/snackbar_service.dart';
import 'package:chatia_proj/materials/streaming_markup_parser.dart';
import 'package:chatia_proj/vn_group_chat.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class GroupChatLog extends StatefulWidget {
  final List<VnGroupSentence> vnChatLog;
  const GroupChatLog({super.key, required this.vnChatLog});

  @override
  State<GroupChatLog> createState() => _GroupChatLogState();
}

class _GroupChatLogState extends State<GroupChatLog> {

  List<VnGroupSentence>? reversedChatLog;
  bool _isLoadingMore = false;
  bool _hasMore = true;
  final List<VnGroupSentence> _messages = List.empty(growable: true);
  
  @override
  void initState(){
    super.initState();
    reversedChatLog = widget.vnChatLog.reversed.toList();
    _loadInitialMessages();
  }

  void _loadInitialMessages() {
    final recentMessages = reversedChatLog?.take(20).toList() ?? const <VnGroupSentence>[];
    _messages.addAll(recentMessages);
    if(_messages.length == reversedChatLog?.length){
      _hasMore = false;
    }
    print("messages initial = ${_messages.length}");
  }

  Future<void> _loadMoreMessages() async {
    if(_isLoadingMore || !_hasMore) return;

    setState(() => _isLoadingMore = true);

    final nextMessages = reversedChatLog?.skip(_messages.length).take(20).toList() ?? const <VnGroupSentence>[];
    if (nextMessages.isNotEmpty) {
      setState(() { 
        _messages.addAll(nextMessages);
        if(_messages.length == reversedChatLog?.length){
          _hasMore = false;
        }
        print("messages ${_messages.length}");
        print("reversed chat log ${reversedChatLog?.length}");
        _isLoadingMore = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      appBar: AppBar(
        leading: IconButton(
          onPressed: () => Navigator.pop(context), 
          icon: const Icon(Icons.arrow_back, color: Colors.white)
        ),
        backgroundColor: const Color.fromARGB(200, 0, 0, 0),
        title: const Text("Log", style: TextStyle(color: Colors.white),),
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
              padding: const EdgeInsetsGeometry.symmetric(horizontal: 15, vertical: 10),
              child: NotificationListener<ScrollNotification>(
                onNotification: (scrollInfo) {
                  if(scrollInfo.metrics.pixels >= scrollInfo.metrics.maxScrollExtent - 200){
                    _loadMoreMessages();
                  }
                  return false;
                },
                child: ListView.separated(
                  reverse: true,
                  itemCount: _messages.length + (_isLoadingMore ? 1 : 0),
                  itemBuilder: (context, index) {
                    if(index == _messages.length && _hasMore == true) {
                      print("has more = $_hasMore");
                      return const Center(
                        child: Padding(padding: EdgeInsets.all(8),
                          child: CircularProgressIndicator(),
                        ),
                      );
                    }
                    return InkWell(
                      onLongPress: () async {
                        final textToCopy = _messages[index].sentence;

                        //copia o texto para a área de transferência do dispositivo
                        await Clipboard.setData(ClipboardData(text: textToCopy));

                        SnackbarService.showSnackbar("Message copied to clipboard");
                      } ,
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        spacing: 5,
                        children: [
                          Text(_messages[index].name, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                          StreamingMarkdownText(
                            text: _messages[index].sentence, 
                            customStyle: const CustomTextStyle(
                              baseTextColor: Colors.white,
                              asteriskTextColor: Color.fromARGB(255, 180, 180, 180),
                            ),
                            style: const TextStyle(
                              fontSize: 15,
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                  separatorBuilder: (context, index) {
                    return const SizedBox(height: 15);
                  },
                )
              ),
            ),
          ),
        ],
      ),
    );
  }
}