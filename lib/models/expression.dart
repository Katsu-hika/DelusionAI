import 'package:chatia_proj/database/database.dart';
import 'package:drift/drift.dart';

class ExpressionModel{
  int? id;
  final String name;
  final String meaning;
  final int vnScenarioId;
  final String expressionImgPath;
  final bool nude;

  ExpressionModel({this.id, required this.name, required this.meaning, required this.vnScenarioId, required this.expressionImgPath, required this.nude});
}

extension ExpressionExtension on ExpressionModel{
  ExpressionsCompanion toCompanion(){
    return ExpressionsCompanion(
      id: id == null ? const Value.absent() : Value(id!),
      name: Value(name),
      meaning: Value(meaning),
      vnScenarioId: Value(vnScenarioId),
      expressionImgPath: Value(expressionImgPath),
      nude: Value(nude),
    );
  }
}