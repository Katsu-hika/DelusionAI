import 'package:chatia_proj/database/database.dart';
import 'package:chatia_proj/models/group_expression.dart';
import 'package:drift/drift.dart';

class GroupVisualNovelScenarioModel {
  final int? id;
  final int groupId;
  final String content;
  final String? scenarioSummary;
  final String? backgroundImgPath;
  final List<GroupExpressionModel> expressions;
  final int initialExpressionSheet;


  GroupVisualNovelScenarioModel({this.id, required this.groupId, required this.content, this.scenarioSummary, this.backgroundImgPath, this.expressions = const [], this.initialExpressionSheet = 1});
}

extension GroupVisualNovelScenarioExtension on GroupVisualNovelScenarioModel{
  GroupVisualNovelScenariosCompanion toCompanion(){
    return GroupVisualNovelScenariosCompanion(
      id: id == null ? const Value.absent() : Value(id!),
      groupId: Value(groupId),
      content: Value(content),
      scenarioSummary: Value(scenarioSummary),
      backgroundImgPath: Value(backgroundImgPath),
      initialExpressionSheet: Value(initialExpressionSheet),
    );
  }
}