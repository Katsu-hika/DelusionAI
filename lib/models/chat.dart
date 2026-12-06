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
  final int? selectedExpressionSheet;
  final int? selectedGroupExpressionSheetCharacter1;
  final int? selectedGroupExpressionSheetCharacter2;

  Chat({
    this.id,
    required this.type,
    required this.name,
    required this.vnScenarioId,
    required this.createdAt,
    required this.lastMessage,
    this.groupId,
    this.selectedExpressionSheet,
    this.selectedGroupExpressionSheetCharacter1,
    this.selectedGroupExpressionSheetCharacter2,
  });
}

extension ChatExtension on Chat {
  ChatsCompanion toCompanion() {
    return ChatsCompanion(
      id: id == null ? const Value.absent() : Value(id!),
      type: Value(type),
      name: Value(name),
      vnScenarioId: Value(vnScenarioId),
      createdAt: Value(createdAt),
      lastMessage: Value(lastMessage),
      groupId: groupId == null ? const Value.absent() : Value(groupId!),
      selectedExpressionSheet: selectedExpressionSheet == null
          ? const Value.absent()
          : Value(selectedExpressionSheet!),
      selectedGroupExpressionSheetCharacter1:
          selectedGroupExpressionSheetCharacter1 == null
              ? const Value.absent()
              : Value(selectedGroupExpressionSheetCharacter1!),
      selectedGroupExpressionSheetCharacter2:
          selectedGroupExpressionSheetCharacter2 == null
              ? const Value.absent()
              : Value(selectedGroupExpressionSheetCharacter2!),
    );
  }
}
