import 'package:chatia_proj/database/database.dart';
import 'package:drift/drift.dart';

class Chat {
  final int? id;
  final String type;
  final String name;
  final int vnScenarioId;
  final DateTime createdAt;
  final DateTime lastMessage;
  final int? groupId;

  Chat({
    this.id, required this.type, required this.name, required this.vnScenarioId, required this.createdAt, required this.lastMessage, this.groupId
  });
}

extension ChatExtension on Chat{
  ChatsCompanion toCompanion(){
    return ChatsCompanion(
      id: id == null ? const Value.absent() : Value(id!),
      type: Value(type),
      name: Value(name),
      vnScenarioId: Value(vnScenarioId),
      createdAt: Value(createdAt),
      lastMessage: Value(lastMessage),
      groupId: groupId == null ? const Value.absent() : Value(groupId!),
    );
  }
}