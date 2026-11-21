import 'package:chatia_proj/database/database.dart';
import 'package:drift/drift.dart';

class GroupExpressionModel{
  int? id;
  final String name;
  final String meaning;
  final int vnScenarioId;
  final int characterId;
  final String expressionImgPath;

  /// Optional expression sheet this image belongs to (1 to 10).
  final int sheet;

  /// Legacy compatibility flag. The sheet is the source of truth; sheet 2 is
  /// the old NSFW set.
  final bool nude;

  GroupExpressionModel({
    this.id,
    required this.name,
    required this.meaning,
    required this.vnScenarioId,
    required this.characterId,
    required this.expressionImgPath,
    required this.sheet,
    bool? nude,
  }) : nude = nude ?? (sheet == 2);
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
      nude: Value(sheet == 2),
      sheet: Value(sheet),
    );
  }
}