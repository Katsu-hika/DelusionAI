import 'package:chatia_proj/core/locator.dart';
import 'package:chatia_proj/database/database.dart';
import 'package:chatia_proj/models/character.dart';
import 'package:chatia_proj/models/character_tag.dart';
import 'package:chatia_proj/models/expression.dart';
import 'package:chatia_proj/models/persona_list.dart';
import 'package:chatia_proj/models/tag.dart';
import 'package:chatia_proj/models/visual_novel_greeting.dart';
import 'package:chatia_proj/repository/appsettings_repository.dart' show AppsettingsRepository;
import 'package:chatia_proj/repository/alternate_greetings_repository.dart';
import 'package:chatia_proj/repository/chat_repository.dart';
import 'package:drift/drift.dart';
import 'package:flutter/material.dart' show debugPrint;
import 'package:rxdart/rxdart.dart';


class CharacterRepository {
  final AppDatabase db = database;

  /// Save character
  Future<int> saveCharacter(Character character){
    try{
      return db.into(db.characters).insert(character.toCompanion());
    }
    catch(e){
      throw Exception("An unexpected error occurred while saving the character to the database.");
    }
  }

  /// List all characters
  Future<List<Character>> listAllCharacters(){
    return db.select(db.characters).get();
  }

  /// List all personas
  Future<List<Character>> listAllPersonas(){
    return (db.select(db.characters)..where((char) => char.isPersona.equals(true))).get();
  }

  /// Watch all personas
  Stream<List<Character>> watchAllPersonas(){
    return (db.select(db.characters)..where((char) => char.isPersona.equals(true))).watch();
  }

  /// Watch all characters
  Stream<List<Character>> watchAllCharacters(){
    return (db.select(db.characters)..where((char) => char.isPersona.equals(false))).watch();
  }

  /// Watch a single character
  Stream<Character> watchCharacter(int idCharacter){
    return (db.select(db.characters)..where((c) => c.id.equals(idCharacter))).watchSingle();
  }

  /// Get a single character
  Future<Character> getCharacter(int idCharacter) async{
    return await (db.select(db.characters)..where((c) => c.id.equals(idCharacter))).getSingle();
  }

  /// Get a character with visual novel greetings
  Future<Character> getCharacterWithVisualNovelGreetings(int characterId) async{
    final character = await getCharacter(characterId);
    final visualNovelScenarios = await locator<AlternateGreetingsRepository>().getAllVisualNovelGreetingsFromCharacter(characterId);
    return Character(
      id: character.id,
      name: character.name,
      description: character.description,
      isPersona: character.isPersona,
      photoPath: character.photoPath,
      bannerPath: character.bannerPath,
      exampleDialogue: character.exampleDialogue,
      visualNovelScenarios: visualNovelScenarios
    );
  }

  /// Get all characters with visual novel greetings
  Future<List<Character>> getCharactersWithVisualNovelGreetings() async{
    final characters = await listAllCharacters();
    final sortedCharacters = characters.toList()
      ..sort((a, b) => a.name.toLowerCase().compareTo(b.name.toLowerCase()));

    return Future.wait(sortedCharacters.map((character) async {
      final characterId = character.id;

      if (characterId == null) {
        return Character(
          id: character.id,
          name: character.name,
          description: character.description,
          isPersona: character.isPersona,
          photoPath: character.photoPath,
          bannerPath: character.bannerPath,
          exampleDialogue: character.exampleDialogue,
          visualNovelScenarios: const [],
        );
      }

      final visualNovelScenarios = await locator<AlternateGreetingsRepository>()
          .getAllVisualNovelGreetingsFromCharacter(characterId);

      return Character(
        id: character.id,
        name: character.name,
        description: character.description,
        isPersona: character.isPersona,
        photoPath: character.photoPath,
        bannerPath: character.bannerPath,
        exampleDialogue: character.exampleDialogue,
        visualNovelScenarios: visualNovelScenarios,
      );
    }));
  }

  /// Get all characters with expressions on their visualNovelScenario
  Future<List<Character>> getCharactersWithExpressions() async{
    final characters = await listAllCharacters();
    final sortedCharacters = characters.toList()
      ..sort((a, b) => a.name.toLowerCase().compareTo(b.name.toLowerCase()));

    final greetingRepository = locator<AlternateGreetingsRepository>();
    final filteredCharacters = <Character>[];

    for (final character in sortedCharacters) {
      final characterId = character.id;
      if (characterId == null) {
        continue;
      }

      final visualNovelScenarios = await greetingRepository
          .getAllVisualNovelGreetingsFromCharacter(characterId);
      final scenariosWithExpressions = <VisualNovelScenarioModel>[];

      for (final scenario in visualNovelScenarios) {
        final expressions = scenario.id == null
            ? <ExpressionModel>[]
            : await greetingRepository.getExpressions(scenario.id!);

        if (expressions.isNotEmpty) {
          scenariosWithExpressions.add(
            VisualNovelScenarioModel(
              id: scenario.id,
              characterId: scenario.characterId,
              content: scenario.content,
              scenarioSummary: scenario.scenarioSummary,
              backgroundImgPath: scenario.backgroundImgPath,
              expressions: expressions,
            ),
          );
        }
      }

      if (scenariosWithExpressions.isNotEmpty) {
        filteredCharacters.add(
          Character(
            id: character.id,
            name: character.name,
            description: character.description,
            isPersona: character.isPersona,
            photoPath: character.photoPath,
            bannerPath: character.bannerPath,
            exampleDialogue: character.exampleDialogue,
            visualNovelScenarios: scenariosWithExpressions,
          ),
        );
      }
    }

    return filteredCharacters;
  }

  

  /// Update a character
  Future<void> updateCharacter(Character character) async{
    try{
      await db.update(db.characters).replace(character.toCompanion());
    }
    catch (e){
      throw Exception("Database communication error: $e");
    }
  }

  /// Delete a character
  Future deleteCharacter(int characterId) async{
    //delete all chats from the character first
    await locator<ChatRepository>().deleteAllChatsForCharacter(characterId);
    //delete all visual novel from the character
    final vnscenarios = await locator<AlternateGreetingsRepository>().getAllVisualNovelGreetingsFromCharacter(characterId);
    for(var vnscenario in vnscenarios){
      await locator<AlternateGreetingsRepository>().deleteVisualNovelGreeting(vnscenario.id!);
    }
    //then delete the character
    return (db.delete(db.characters)
    ..where((c) => c.id.equals(characterId))).go();
  }

  /// Watch tags from a character
  Stream<List<Tag>> watchCharacterTags(int characterId) {
    final query = db.select(db.tags).join([
      innerJoin(
        db.characterTags,
        db.characterTags.tagId.equalsExp(db.tags.id),
      ),
    ])
    ..where(db.characterTags.characterId.equals(characterId));

    return query.watch().map(
      (rows) => rows.map((r) => r.readTable(db.tags)).toList(),
    );
  }

  /// Get tags from a character
  Future<List<Tag>> getCharacterTags(int characterId) async{
    final query = db.select(db.tags).join([
      innerJoin(
        db.characterTags,
        db.characterTags.tagId.equalsExp(db.tags.id),
      ),
    ])
    ..where(db.characterTags.characterId.equals(characterId));

    final rows = await query.get();
    
    return rows.map((r) => r.readTable(db.tags)).toList();
  }

  /*///Returns a stream of character with visual novel greetings and expressions
  Stream<Character> watchCharacterWithFullDetails(int characterId){
    final characterStream = watchCharacter(characterId);
    final visualNovelGreetingsStream = locator<AlternateGreetingsRepository>().watchAllVisualNovelGreetingsFromCharacter(characterId);
    final expressionsStream = watchExpressions(characterId);
    return Rx.combineLatest3(characterStream, visualNovelGreetingsStream, expressionsStream, (
      Character character,
      List<VisualNovelGreeting> visualNovelGreetings,
      List<ExpressionModel> expressions,
    ){
      return Character(
        id: character.id,
        name: character.name,
        description: character.description,
        photoPath: character.photoPath,
        bannerPath: character.bannerPath,
        isPersona: character.isPersona,
        exampleDialogue: character.exampleDialogue,
        visualNovelGreetings: visualNovelGreetings,
        expressions: expressions,
      );
    });
  }*/

  ///Returns a stream of character with visual novel greetings and expressions
  Stream<Character> watchCharacterWithFullDetails(int characterId){
    final characterStream = watchCharacter(characterId);
    final visualNovelScenariosStream = locator<AlternateGreetingsRepository>().watchAllVisualNovelGreetingsFromCharacter(characterId);
    return Rx.combineLatest2(characterStream, visualNovelScenariosStream, (
      Character character,
      List<VisualNovelScenarioModel> visualNovelScenarios,
    ){
      return Character(
        id: character.id,
        name: character.name,
        description: character.description,
        photoPath: character.photoPath,
        bannerPath: character.bannerPath,
        isPersona: character.isPersona,
        exampleDialogue: character.exampleDialogue,
        visualNovelScenarios: visualNovelScenarios,
      );
    });
  }


  /// Get all characters tags
  Future<List<CharacterTag>> getAllCharactersTags() async{
    try{
      return await db.select(db.characterTags).get();
    }
    catch(e){
      throw Exception("Database communication error: $e");
    }
  }

  /// get all tags
  Future<List<Tag>> getAllTags() async{
    try{
      return await db.select(db.tags).get();
    }
    catch(e){
      throw Exception("Database communication error: $e");
    }
  }

  /// Get all personas
  Future<List<Character>> getPersonas() async{
    return await (db.select(db.characters)..where((c) => c.isPersona.equals(true))).get();
  }

  /// Delete all personas
  Future deleteAllPersonas() async{
    try{
      return (db.delete(db.characters)..where((c) => c.isPersona.equals(true))).go();
    }
    catch(e){
      debugPrint("Deu erro $e");
    }
  }

  ///Print all characters
  Future debugAllCharacters() async {
    // Executa o SQL bruto
    final query = await db.customSelect('SELECT * FROM characters;').get();

    // Mapeia o resultado bruto para a classe de dados gerada pelo Drift (User)
    for(var character in query){
      debugPrint("${character.data}");
    }
  }

  /// Watch default persona Id and all other personas
  Stream<PersonaList> watchDefaultPersonaIdAndAllPersonas(){
    final Stream<int?> defaultPersonaIdStream = locator<AppsettingsRepository>().watchDefaultPersonaId();
    final Stream<List<Character>> personasStream = watchAllPersonas();

    return Rx.combineLatest2(defaultPersonaIdStream, personasStream, (
      int? defaultPersonaId,
      List<Character> personas,){
        return PersonaList(
          defaultPersonaId: defaultPersonaId, 
          personas: personas
        );
      }
    );
  }

  /// Convert character to persona
  Future<void> convertCharacterToPersona(int characterId) async{
    final character = await getCharacter(characterId);
    final updatedCharacter = Character(
      id: characterId,
      name: character.name, 
      isPersona: !character.isPersona,
      description: character.description,
    );
    await updateCharacter(updatedCharacter);
  }
}