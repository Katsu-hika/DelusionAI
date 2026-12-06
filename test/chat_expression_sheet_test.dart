import 'package:chatia_proj/models/chat.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('Chat.toCompanion stores the selected expression sheet', () {
    final DateTime now = DateTime(2026, 1, 1);
    final Chat chat = Chat(
      type: 'vn',
      name: 'Test chat',
      vnScenarioId: 1,
      createdAt: now,
      lastMessage: now,
      selectedExpressionSheet: 7,
    );

    final companion = chat.toCompanion();
    expect(companion.selectedExpressionSheet.present, isTrue);
    expect(companion.selectedExpressionSheet.value, 7);
  });

  test('Chat.toCompanion stores group expression sheets', () {
    final DateTime now = DateTime(2026, 1, 1);
    final Chat chat = Chat(
      type: 'group',
      name: 'Group test',
      vnScenarioId: 2,
      createdAt: now,
      lastMessage: now,
      selectedGroupExpressionSheetCharacter1: 3,
      selectedGroupExpressionSheetCharacter2: 4,
    );

    final companion = chat.toCompanion();
    expect(companion.selectedGroupExpressionSheetCharacter1.value, 3);
    expect(companion.selectedGroupExpressionSheetCharacter2.value, 4);
  });
}
