import 'package:chatia_proj/database/database.dart';
import 'package:drift/drift.dart';

class VisualNovelScenarioModel {
  final int? id;
  final int characterId;
  final String content;
  final String? scenarioSummary;
  final String? backgroundImgPath;

  /// Expression sheet selected when the chat starts. The player can still
  /// switch to any other character sheet from the chat drawer.
  final int startingExpressionSheet;

  VisualNovelScenarioModel({
    this.id,
    required this.characterId,
    required this.content,
    this.scenarioSummary,
    this.backgroundImgPath,
    this.startingExpressionSheet = 1,
  });
}

extension VisualNovelScenarioExtension on VisualNovelScenarioModel {
  VisualNovelScenariosCompanion toCompanion() {
    return VisualNovelScenariosCompanion(
      id: id == null ? const Value.absent() : Value(id!),
      characterId: Value(characterId),
      content: Value(content),
      scenarioSummary: Value(scenarioSummary),
      backgroundImgPath: Value(backgroundImgPath),
      startingExpressionSheet: Value(startingExpressionSheet),
    );
  }
}
