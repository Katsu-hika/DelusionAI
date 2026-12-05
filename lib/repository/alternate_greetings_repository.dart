import 'dart:io';

import 'package:chatia_proj/database/database.dart';
import 'package:chatia_proj/models/cg_scene.dart';
import 'package:chatia_proj/models/expression.dart';
import 'package:chatia_proj/models/group_expression.dart';
import 'package:chatia_proj/models/group_visual_novel_greeting.dart';
import 'package:chatia_proj/models/visual_novel_greeting.dart';
import 'package:drift/drift.dart' show BooleanExpressionOperators, OrderingTerm, Value;
import 'package:flutter/foundation.dart' show debugPrint;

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
    await deleteAllVnExpressions(id);
    //deleta também as CG scenes e seus arquivos
    await deleteAllCgScenes(id);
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

  /// Update all expressions from a vn scenario sheet
  Future<void> updateVnExpressionsSimple(int vnScenarioId, List<ExpressionModel> newExpressions, int sheet) async {
    // Guarda as expressões antigas para remover os arquivos que não são mais usados.
    final List<ExpressionModel> oldExpressions = await getExpressions(vnScenarioId, sheet: sheet);

    // Uma transação garante que se algo falhar, nada muda, e o RxStream só dispara 1 vez
    await db.transaction(() async {
      // 1. Deleta TODAS as expressões atuais desta vn nesta sheet
      await (db.delete(db.expressions)
            ..where((e) => e.vnScenarioId.equals(vnScenarioId) & e.sheet.equals(sheet)))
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
              // Mantém a coluna legada em sincronia com a sheet 2 (NSFW).
              nude: Value(expression.sheet == 2),
              sheet: Value(expression.sheet),
            )).toList(),
          );
        });
      }
    });

    // 3. Remove arquivos antigos que não são mais referenciados por nenhuma
    // expressão (inclusive expressões de grupos, que reutilizam os paths).
    final Set<String> newPaths = newExpressions
        .map((expression) => expression.expressionImgPath)
        .toSet();
    for (final ExpressionModel oldExpression in oldExpressions) {
      if (newPaths.contains(oldExpression.expressionImgPath)) {
        continue;
      }
      await _deleteExpressionFileIfUnreferenced(oldExpression.expressionImgPath);
    }
  }

  /// Get all expressions from a VN. Optionally filter by expression sheet.
  Future<List<ExpressionModel>> getExpressions(int vnScenarioId, {int? sheet}) async{
    final query = db.select(db.expressions)
      ..where((e) => e.vnScenarioId.equals(vnScenarioId));
    if (sheet != null) {
      query.where((e) => e.sheet.equals(sheet));
    }
    return query.get();
  }

  /// Watch all expressions from a VN. Optionally filter by expression sheet.
  Stream<List<ExpressionModel>> watchExpressions(int vnScenarioId, {int? sheet}){
    final query = db.select(db.expressions)
      ..where((e) => e.vnScenarioId.equals(vnScenarioId));
    if (sheet != null) {
      query.where((e) => e.sheet.equals(sheet));
    }
    return query.watch();
  }

  /// Delete every expression of one sheet and its files (when unreferenced).
  Future<void> deleteVnExpressions(int vnScenarioId, int sheet) async {
    final List<ExpressionModel> vnExpressions = await getExpressions(
      vnScenarioId,
      sheet: sheet,
    );
    await (db.delete(db.expressions)
      ..where((e) => e.vnScenarioId.equals(vnScenarioId) & e.sheet.equals(sheet))).go();

    for (final ExpressionModel expression in vnExpressions) {
      await _deleteExpressionFileIfUnreferenced(expression.expressionImgPath);
    }
  }

  /// Delete every expression sheet of a scenario and its files.
  Future<void> deleteAllVnExpressions(int vnScenarioId) async {
    final List<ExpressionModel> vnExpressions = await getExpressions(vnScenarioId);
    await (db.delete(db.expressions)
      ..where((e) => e.vnScenarioId.equals(vnScenarioId))).go();

    for (final ExpressionModel expression in vnExpressions) {
      await _deleteExpressionFileIfUnreferenced(expression.expressionImgPath);
    }
  }

  /// Deletes an expression image from the device only when no remaining
  /// character or group expression points to it.
  Future<void> _deleteExpressionFileIfUnreferenced(String path) async {
    if (path.isEmpty) {
      return;
    }
    try {
      final characterReference = await (db.select(db.expressions)
            ..where((e) => e.expressionImgPath.equals(path))
            ..limit(1))
          .getSingleOrNull();
      if (characterReference != null) {
        return;
      }

      final groupReference = await (db.select(db.groupExpressions)
            ..where((e) => e.expressionImgPath.equals(path))
            ..limit(1))
          .getSingleOrNull();
      if (groupReference != null) {
        return;
      }

      final File expressionFile = File(path);
      if (await expressionFile.exists()) {
        await expressionFile.delete();
      }
    } catch (e) {
      // A missing/unreadable file must never break a database operation.
      debugPrint('Could not delete expression file $path: $e');
    }
  }

  ///////////////////// CG scenes /////////////////////

  /// Returns every CG scene of a visual novel scenario in insertion order.
  Future<List<CgSceneModel>> getCgScenes(int vnScenarioId) async {
    return (db.select(db.cgScenes)
          ..where((cg) => cg.vnScenarioId.equals(vnScenarioId))
          ..orderBy([(cg) => OrderingTerm.asc(cg.id)]))
        .get();
  }

  /// Returns one CG scene by id, or null when it no longer exists.
  Future<CgSceneModel?> getCgScene(int id) async {
    return await (db.select(db.cgScenes)
          ..where((cg) => cg.id.equals(id)))
        .getSingleOrNull();
  }

  /// Saves a new CG scene and returns its generated id.
  Future<int> saveCgScene(CgSceneModel cgScene) async {
    return await db.into(db.cgScenes).insert(cgScene.toCompanion());
  }

  /// Updates a CG scene. When the image path changes, the old image file is
  /// removed after the database update succeeds.
  Future<void> updateCgScene(CgSceneModel cgScene) async {
    if (cgScene.id == null) {
      throw Exception('A CG scene must have an id to be updated.');
    }
    final CgSceneModel? oldCgScene = await getCgScene(cgScene.id!);
    await db.update(db.cgScenes).replace(cgScene.toCompanion());

    if (oldCgScene != null && oldCgScene.imagePath != cgScene.imagePath) {
      await _deleteCgSceneFileIfUnreferenced(oldCgScene.imagePath);
    }
  }

  /// Deletes one CG scene and its image file when it is not referenced anymore.
  Future<void> deleteCgScene(int id) async {
    final CgSceneModel? cgScene = await getCgScene(id);
    await (db.delete(db.cgScenes)..where((cg) => cg.id.equals(id))).go();

    if (cgScene != null) {
      await _deleteCgSceneFileIfUnreferenced(cgScene.imagePath);
    }
  }

  /// Deletes every CG scene of one scenario and their image files.
  Future<void> deleteAllCgScenes(int vnScenarioId) async {
    final List<CgSceneModel> cgScenes = await getCgScenes(vnScenarioId);
    await (db.delete(db.cgScenes)
          ..where((cg) => cg.vnScenarioId.equals(vnScenarioId)))
        .go();

    for (final CgSceneModel cgScene in cgScenes) {
      await _deleteCgSceneFileIfUnreferenced(cgScene.imagePath);
    }
  }

  /// Deletes a CG image from the device only when no remaining CG scene points
  /// to it.
  Future<void> _deleteCgSceneFileIfUnreferenced(String path) async {
    if (path.isEmpty) {
      return;
    }
    try {
      final CgSceneModel? reference = await (db.select(db.cgScenes)
            ..where((cg) => cg.imagePath.equals(path))
            ..limit(1))
          .getSingleOrNull();
      if (reference != null) {
        return;
      }

      final File cgFile = File(path);
      if (await cgFile.exists()) {
        await cgFile.delete();
      }
    } catch (e) {
      // A missing/unreadable file must never break a database operation.
      debugPrint('Could not delete CG scene file $path: $e');
    }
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


  /// Returns a future of all visual novel greetings from group
  Future<List<GroupVisualNovelScenarioModel>> getAllVisualNovelGreetingsFromGroup(int groupId) async{
    return (db.select(db.groupVisualNovelScenarios)
      ..where((vg) => vg.groupId.equals(groupId))).get();
  }


  /// Get all group expressions. Optionally filter by expression sheet.
  Future<List<GroupExpressionModel>> getGroupExpressions(int vnScenarioId, {int? sheet}) async{
    final query = db.select(db.groupExpressions)
      ..where((e) => e.vnScenarioId.equals(vnScenarioId));
    if (sheet != null) {
      query.where((e) => e.sheet.equals(sheet));
    }
    return query.get();
  }

  /// Update all expressions from a group vn sheet.
  Future<void> updateGroupVnExpressionsSimple(int vnScenarioId, List<GroupExpressionModel> newExpressions, int sheet) async {
    final List<GroupExpressionModel> oldExpressions = await getGroupExpressions(vnScenarioId, sheet: sheet);

    await db.transaction(() async {
      await (db.delete(db.groupExpressions)
            ..where((e) => e.vnScenarioId.equals(vnScenarioId) & e.sheet.equals(sheet)))
          .go();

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
              nude: Value(expression.sheet == 2),
              sheet: Value(expression.sheet),
            )).toList(),
          );
        });
      }
    });

    final Set<String> newPaths = newExpressions
        .map((expression) => expression.expressionImgPath)
        .toSet();
    for (final GroupExpressionModel oldExpression in oldExpressions) {
      if (newPaths.contains(oldExpression.expressionImgPath)) {
        continue;
      }
      await _deleteExpressionFileIfUnreferenced(oldExpression.expressionImgPath);
    }
  }

  /// Delete every group expression of one sheet.
  Future<void> deleteGroupVnExpressions(int vnScenarioId, int sheet) async {
    final List<GroupExpressionModel> rows = await getGroupExpressions(vnScenarioId, sheet: sheet);
    await (db.delete(db.groupExpressions)
      ..where((e) => e.vnScenarioId.equals(vnScenarioId) & e.sheet.equals(sheet))).go();
    for (final GroupExpressionModel expression in rows) {
      await _deleteExpressionFileIfUnreferenced(expression.expressionImgPath);
    }
  }

  /// Delete every group expression of a scenario.
  Future<void> deleteAllGroupVnExpressions(int vnScenarioId) async {
    final List<GroupExpressionModel> rows = await getGroupExpressions(vnScenarioId);
    await (db.delete(db.groupExpressions)
      ..where((e) => e.vnScenarioId.equals(vnScenarioId))).go();
    for (final GroupExpressionModel expression in rows) {
      await _deleteExpressionFileIfUnreferenced(expression.expressionImgPath);
    }
  }

  /// Delete a group visual novel scenario, its expressions and background.
  Future<void> deleteGroupVisualNovelGreeting(int id) async {
    await deleteAllGroupVnExpressions(id);
    final groupScenario = await getGroupVisualNovelGreeting(id);
    if (groupScenario?.backgroundImgPath != null) {
      final File backgroundFile = File(groupScenario!.backgroundImgPath!);
      if (await backgroundFile.exists()) {
        await backgroundFile.delete();
      }
    }
    await (db.delete(db.groupVisualNovelScenarios)
      ..where((gvn) => gvn.id.equals(id))).go();
  }
}
