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

  ///////////////////// Character expression sheets /////////////////////

  /// Returns all expression images of a character. Optionally filter by sheet.
  Future<List<ExpressionModel>> getCharacterExpressions(
    int characterId, {
    int? sheet,
  }) async {
    final query = db.select(db.characterExpressions)
      ..where((expression) => expression.characterId.equals(characterId));
    if (sheet != null) {
      query.where((expression) => expression.sheet.equals(sheet));
    }
    query.orderBy([(expression) => OrderingTerm.asc(expression.id)]);
    return query.get();
  }

  /// Watches every expression image of a character.
  Stream<List<ExpressionModel>> watchCharacterExpressions(int characterId) {
    return (db.select(db.characterExpressions)
          ..where((expression) => expression.characterId.equals(characterId))
          ..orderBy([(expression) => OrderingTerm.asc(expression.sheet)]))
        .watch();
  }

  /// Returns the sorted sheet numbers available for a character.
  Future<List<int>> getCharacterExpressionSheets(int characterId) async {
    final rows = await (db.selectOnly(db.characterExpressions)
          ..addColumns([db.characterExpressions.sheet])
          ..where(db.characterExpressions.characterId.equals(characterId)))
        .get();
    final Set<int> sheets = <int>{};
    for (final row in rows) {
      final int? sheet = row.read(db.characterExpressions.sheet);
      if (sheet != null) {
        sheets.add(sheet);
      }
    }
    final List<int> sorted = sheets.toList()..sort();
    return sorted;
  }

  /// Returns the next free sheet number for a character.
  Future<int> getNextCharacterExpressionSheet(int characterId) async {
    final List<int> sheets = await getCharacterExpressionSheets(characterId);
    return sheets.isEmpty ? 1 : sheets.last + 1;
  }

  /// Replaces all images of one character expression sheet.
  Future<void> updateCharacterExpressionSheet(
    int characterId,
    List<ExpressionModel> newExpressions,
    int sheet,
  ) async {
    final List<ExpressionModel> oldExpressions = await getCharacterExpressions(
      characterId,
      sheet: sheet,
    );

    await db.transaction(() async {
      await (db.delete(db.characterExpressions)
            ..where((expression) =>
                expression.characterId.equals(characterId) &
                expression.sheet.equals(sheet)))
          .go();

      if (newExpressions.isNotEmpty) {
        await db.batch((batch) {
          batch.insertAll(
            db.characterExpressions,
            newExpressions.map((expression) => CharacterExpressionsCompanion.insert(
              characterId: characterId,
              name: expression.name,
              meaning: expression.meaning,
              expressionImgPath: expression.expressionImgPath,
              sheet: Value(sheet),
            )).toList(),
          );
        });
      }
    });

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

  /// Deletes one character expression sheet and its unreferenced files.
  Future<void> deleteCharacterExpressionSheet(int characterId, int sheet) async {
    final List<ExpressionModel> rows = await getCharacterExpressions(
      characterId,
      sheet: sheet,
    );
    await (db.delete(db.characterExpressions)
          ..where((expression) =>
              expression.characterId.equals(characterId) &
              expression.sheet.equals(sheet)))
        .go();

    for (final ExpressionModel expression in rows) {
      await _deleteExpressionFileIfUnreferenced(expression.expressionImgPath);
    }
  }

  /// Deletes every expression sheet of a character and its unreferenced files.
  Future<void> deleteAllCharacterExpressions(int characterId) async {
    final List<ExpressionModel> rows = await getCharacterExpressions(characterId);
    await (db.delete(db.characterExpressions)
          ..where((expression) => expression.characterId.equals(characterId)))
        .go();

    for (final ExpressionModel expression in rows) {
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
      final characterReference = await (db.select(db.characterExpressions)
            ..where((expression) => expression.expressionImgPath.equals(path))
            ..limit(1))
          .getSingleOrNull();
      if (characterReference != null) {
        return;
      }

      final groupReference = await (db.select(db.groupExpressions)
            ..where((expression) => expression.expressionImgPath.equals(path))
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
    try {
      await db
          .update(db.visualNovelScenarios)
          .replace(vnscenario.toCompanion());
    } catch (e) {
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
