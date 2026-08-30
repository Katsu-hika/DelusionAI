import 'package:chatia_proj/models/character.dart';
import 'package:chatia_proj/models/chat.dart';
import 'package:chatia_proj/models/vn_group_message.dart';

class VnGroupChatLog{
  final Chat chat;
  final List<Character> characters;
  final List<VnGroupMessage> vnMessages;
  
  VnGroupChatLog({required this.chat, required this.characters, required this.vnMessages});
}