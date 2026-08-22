import 'package:chatia_proj/database/database.dart';
import 'package:drift/drift.dart';

class VnMessage {
  int? id;
  final int chatId;
  final int senderId;
  final bool isPersona;
  final String content;
  final DateTime timestamp;
  String? expression;

  VnMessage({this.id, required this.chatId, required this.senderId, required this.isPersona, required this.content, required this.timestamp, this.expression});

}

extension VnMessageExtension on VnMessage{
  VnMessagesCompanion toCompanion(){
    return VnMessagesCompanion(
      id: id == null? const Value.absent() : Value(id!),
      chatId: Value(chatId),
      senderId: Value(senderId),
      isPersona: Value(isPersona),
      content: Value(content),
      timestamp: Value(timestamp),
      expression: expression == null ? const Value.absent() : Value(expression!)
    );
  }
}