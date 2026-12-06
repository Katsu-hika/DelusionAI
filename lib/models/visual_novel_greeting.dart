import 'package:chatia_proj/database/database.dart';
import 'package:chatia_proj/models/expression.dart';
import 'package:drift/drift.dart';

class VisualNovelScenarioModel {
  final int? id;
  final int characterId;
  final String content;
  final String? scenarioSummary;
  final String? backgroundImgPath;
  final List<ExpressionModel> expressions;


  VisualNovelScenarioModel({this.id, required this.characterId, required this.content, this.scenarioSummary, this.backgroundImgPath, this.expressions = const []});
}

extension VisualNovelScenarioExtension on VisualNovelScenarioModel{
  VisualNovelScenariosCompanion toCompanion(){
    return VisualNovelScenariosCompanion(
      id: id == null ? const Value.absent() : Value(id!),
      characterId: Value(characterId),
      content: Value(content),
      scenarioSummary: Value(scenarioSummary),
      backgroundImgPath: Value(backgroundImgPath),
    );
  }
}