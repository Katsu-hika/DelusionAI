import 'package:chatia_proj/models/character.dart';
import 'package:chatia_proj/models/chat.dart';
import 'package:chatia_proj/models/vn_message.dart';

class VnChatLog{
  final Chat chat;
  final List<Character> characters;
  final List<VnMessage> vnMessages;
  
  VnChatLog({required this.chat, required this.characters, required this.vnMessages});
}