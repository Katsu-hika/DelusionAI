import 'package:chatia_proj/database/database.dart';
import 'package:drift/drift.dart';

class GroupExpressionModel{
  int? id;
  final String name;
  final String meaning;
  final int vnScenarioId;
  final int characterId;
  final String expressionImgPath;
  final bool nude;

  GroupExpressionModel({this.id, required this.name, required this.meaning, required this.vnScenarioId, required this.characterId, required this.expressionImgPath, required this.nude});
}

extension GroupExpressionExtension on GroupExpressionModel{
  GroupExpressionsCompanion toCompanion(){
    return GroupExpressionsCompanion(
      id: id == null ? const Value.absent() : Value(id!),
      name: Value(name),
      meaning: Value(meaning),
      vnScenarioId: Value(vnScenarioId),
      characterId: Value(characterId),
      expressionImgPath: Value(expressionImgPath),
      nude: Value(nude),
    );
  }
}