import 'package:chatia_proj/database/database.dart';
import 'package:drift/drift.dart';

class ExpressionModel{
  int? id;
  final String name;
  final String meaning;
  final int vnScenarioId;
  final String expressionImgPath;

  /// Optional expression sheet this image belongs to (1 to 10).
  final int sheet;

  /// Legacy compatibility flag. The sheet is the source of truth; sheet 2 is
  /// the old NSFW set.
  final bool nude;

  ExpressionModel({
    this.id,
    required this.name,
    required this.meaning,
    required this.vnScenarioId,
    required this.expressionImgPath,
    required this.sheet,
    bool? nude,
  }) : nude = nude ?? (sheet == 2);
}

extension ExpressionExtension on ExpressionModel{
  ExpressionsCompanion toCompanion(){
    return ExpressionsCompanion(
      id: id == null ? const Value.absent() : Value(id!),
      name: Value(name),
      meaning: Value(meaning),
      vnScenarioId: Value(vnScenarioId),
      expressionImgPath: Value(expressionImgPath),
      // Legacy column kept in sync so older versions/group scenarios still see
      // the standard and NSFW sets the same way.
      nude: Value(sheet == 2),
      sheet: Value(sheet),
    );
  }
}