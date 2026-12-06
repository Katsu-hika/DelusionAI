import 'dart:io';

import 'package:chatia_proj/database/database.dart';
import 'package:chatia_proj/models/expression.dart';
import 'package:chatia_proj/models/group_expression.dart';
import 'package:chatia_proj/models/group_visual_novel_greeting.dart';
import 'package:chatia_proj/models/visual_novel_greeting.dart';
import 'package:drift/drift.dart' show BooleanExpressionOperators, Value;

class AlternateGreetingsRepository {
  final AppDatabase db = database;

  /// Returns a future of all visual novel greetings from character
  Future<List<VisualNovelScenarioModel>> getAllVisualNovelGreetingsFromCharacter(int characterId) async{
    return (db.select(db.visualNovelScenarios)
      ..where((vg) => vg.characterId.equals(characterId))).get();
  }

  /// Returns a stream of all visual novel greetings from character
  Stream<List<VisualNovelScenarioModel>> watchAllVisualNovelGreetingsFromCharacter(int characterId){
    return (db.select(db.visualNovelScenarios)
      ..where((ag) => ag.characterId.equals(characterId))).watch();
  }

  /// Returns a future of a single visual novel greeting
  Future<VisualNovelScenarioModel?> getVisualNovelGreeting(int id) async{
    return await (db.select(db.visualNovelScenarios)..where((ag) => ag.id.equals(id))).getSingleOrNull();
  }

  /// Delete a visual novel greeting
  Future<void> deleteVisualNovelGreeting(int id) async{
    //precisamos deletar todos os arquivos de expressions primeiro
    await deleteVnExpressions(id, false);
    await deleteVnExpressions(id, true);
    //deleta também a background
    final vnscenario = await getVisualNovelGreeting(id);
    if(vnscenario?.backgroundImgPath != null)
    {
      final backgroundFile = File(vnscenario!.backgroundImgPath!);
      if (await backgroundFile.exists()) {
        //deleta a antiga imagem
        await backgroundFile.delete();
      }
    }

    await (db.delete(db.visualNovelScenarios)..where((vg) => vg.id.equals(id))).go();
  }

  /// Save a new visual novel greeting
  Future<int> saveVisualNovelGreeting(VisualNovelScenarioModel vnGreeting) async{
    return await db.into(db.visualNovelScenarios).insert(vnGreeting.toCompanion());
  }

  /// Update all expressions from a vn scenario
  Future<void> updateVnExpressionsSimple(int vnScenarioId, List<ExpressionModel> newExpressions, bool nude) async {
  // Uma transação garante que se algo falhar, nada muda, e o RxStream só dispara 1 vez
  await db.transaction(() async {
    // 1. Deleta TODAS as expressões atuais desta vn
    await (db.delete(db.expressions)
          ..where((e) => e.vnScenarioId.equals(vnScenarioId) & e.nude.equals(nude)))
        .go();

    // 2. Se a nova lista não estiver vazia, insere todo mundo em lote (batch)
    if (newExpressions.isNotEmpty) {
      await db.batch((batch) {
        batch.insertAll(
          db.expressions,
          newExpressions.map((expression) => ExpressionsCompanion.insert(
            name: expression.name,
            meaning: expression.meaning,
            vnScenarioId: vnScenarioId,
            expressionImgPath: expression.expressionImgPath,
            nude: Value(expression.nude),
          )).toList(),
        );
      });
    }
  });
  }

  /// Get all expressions from a VN
  Future<List<ExpressionModel>> getExpressions(int vnScenarioId) async{
    return (db.select(db.expressions)
      ..where((e) => e.vnScenarioId.equals(vnScenarioId)))
      .get();
  }

  /// Watch all expressions from a VN
  Stream<List<ExpressionModel>> watchExpressions(int vnScenarioId){
    return (db.select(db.expressions)
      ..where((e) => e.vnScenarioId.equals(vnScenarioId)))
      .watch();
  }

  Future<void> deleteVnExpressions(int vnScenarioId, bool nude) async {
    //deleta os arquivos de expressão no aparelho
    final List<ExpressionModel> vnExpressions = await getExpressions(vnScenarioId);
    for(var expression in vnExpressions){
      if(expression.nude != nude){
        continue;
      }
      final expressionFile = File(expression.expressionImgPath);
      if (await expressionFile.exists()) {
        //deleta a antiga imagem
        await expressionFile.delete();
      }
    }
    await (db.delete(db.expressions)
      ..where((e) => e.vnScenarioId.equals(vnScenarioId) & e.nude.equals(nude))).go();
  }

  Future<void> updateVisualNovel(VisualNovelScenarioModel vnscenario) async {
    try{
      final expressions = await getExpressions(vnscenario.id!);
      VisualNovelScenarioModel updatedVnScenario = VisualNovelScenarioModel(
        id: vnscenario.id!,
        characterId: vnscenario.characterId, 
        content: vnscenario.content,
        scenarioSummary: vnscenario.scenarioSummary,
        backgroundImgPath: vnscenario.backgroundImgPath,
        expressions: expressions,
      );
      await db.update(db.visualNovelScenarios).replace(updatedVnScenario.toCompanion());
    }
    catch (e) {
      throw Exception("Database communication error: $e");
    }
  }

  ///////////////////// Group scenarios /////////////////////
  ///Get vn from group
  Future<GroupVisualNovelScenarioModel?> getGroupVisualNovelGreeting(int id) async{
    return await (db.select(db.groupVisualNovelScenarios)..where((gvn) => gvn.id.equals(id))).getSingleOrNull();
  }

  ///Watch all vn from group
  Stream<List<GroupVisualNovelScenarioModel>> watchAllVisualNovelGreetingsFromGroup(int groupId){
    return (db.select(db.groupVisualNovelScenarios)
      ..where((gvn) => gvn.groupId.equals(groupId))).watch();
  }

  /// Save a new visual novel greeting
  Future<int> saveGroupVisualNovelGreeting(GroupVisualNovelScenarioModel vnGreeting) async{
    return await db.into(db.groupVisualNovelScenarios).insert(vnGreeting.toCompanion());
  }

  Future<void> updateGroupVisualNovel(GroupVisualNovelScenarioModel groupvnscenario) async {
    try{
      //TODO utilizar o getGroupExpressions ao invés de : final expressions = await getExpressions(groupvnscenario.id!);
      GroupVisualNovelScenarioModel updatedVnScenario = GroupVisualNovelScenarioModel(
        id: groupvnscenario.id!,
        groupId: groupvnscenario.groupId, 
        content: groupvnscenario.content,
        scenarioSummary: groupvnscenario.scenarioSummary,
        backgroundImgPath: groupvnscenario.backgroundImgPath,
        //expressions: expressions, //TODO provavelmente terá que alterar também nos models
      );
      await db.update(db.groupVisualNovelScenarios).replace(updatedVnScenario.toCompanion());
    }
    catch (e) {
      throw Exception("Database communication error: $e");
    }
  }

  /// Get all group expressions
  Future<List<GroupExpressionModel>> getGroupExpressions(int vnScenarioId) async{
    return (db.select(db.groupExpressions)
      ..where((e) => e.vnScenarioId.equals(vnScenarioId)))
      .get();
  }

  /// Update all expressions from a group vn
  Future<void> updateGroupVnExpressionsSimple(int vnScenarioId, List<GroupExpressionModel> newExpressions, bool nude) async {
  // Uma transação garante que se algo falhar, nada muda, e o RxStream só dispara 1 vez
  await db.transaction(() async {
    // 1. Deleta TODAS as expressões atuais desta vn
    await (db.delete(db.groupExpressions)
          ..where((e) => e.vnScenarioId.equals(vnScenarioId) & e.nude.equals(nude)))
        .go();

    // 2. Se a nova lista não estiver vazia, insere todo mundo em lote (batch)
    if (newExpressions.isNotEmpty) {
      await db.batch((batch) {
        batch.insertAll(
          db.groupExpressions,
          newExpressions.map((expression) => GroupExpressionsCompanion.insert(
            name: expression.name,
            meaning: expression.meaning,
            vnScenarioId: vnScenarioId,
            characterId: expression.characterId,
            expressionImgPath: expression.expressionImgPath,
            nude: Value(expression.nude),
          )).toList(),
        );
      });
    }
  });
  }

  /// Returns a future of all visual novel greetings from group
  Future<List<GroupVisualNovelScenarioModel>> getAllVisualNovelGreetingsFromGroup(int groupId) async{
    return (db.select(db.groupVisualNovelScenarios)
      ..where((vg) => vg.groupId.equals(groupId))).get();
  }
}
