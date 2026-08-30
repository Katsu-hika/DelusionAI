import 'package:chatia_proj/database/database.dart';
import 'package:drift/drift.dart';

class VnGroupMessage {
  int? id;
  final int chatId;
  final bool isPersona;
  final String content;
  final DateTime timestamp;
  String? expression;

  VnGroupMessage({this.id, required this.chatId, required this.isPersona, required this.content, required this.timestamp, this.expression});

}

extension VnGroupMessageExtension on VnGroupMessage{
  VnGroupMessagesCompanion toCompanion(){
    return VnGroupMessagesCompanion(
      id: id == null? const Value.absent() : Value(id!),
      chatId: Value(chatId),
      isPersona: Value(isPersona),
      content: Value(content),
      timestamp: Value(timestamp),
      expression: expression == null ? const Value.absent() : Value(expression!)
    );
  }
}