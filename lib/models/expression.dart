import 'package:chatia_proj/database/database.dart';
import 'package:drift/drift.dart';

/// One expression image belonging to a character expression sheet.
///
/// Sheets are no longer attached to a visual novel scenario. A character can
/// have any number of sheets, and every scenario only stores which sheet it
/// starts with.
class ExpressionModel {
  int? id;
  final int characterId;
  final String name;
  final String meaning;
  final String expressionImgPath;
  final int sheet;

  /// Legacy compatibility getter. Sheet 2 is the old NSFW set.
  bool get nude => sheet == 2;

  ExpressionModel({
    this.id,
    required this.characterId,
    required this.name,
    required this.meaning,
    required this.expressionImgPath,
    required this.sheet,
  });
}

extension ExpressionExtension on ExpressionModel {
  CharacterExpressionsCompanion toCompanion() {
    return CharacterExpressionsCompanion(
      id: id == null ? const Value.absent() : Value(id!),
      characterId: Value(characterId),
      name: Value(name),
      meaning: Value(meaning),
      expressionImgPath: Value(expressionImgPath),
      sheet: Value(sheet),
    );
  }
}
