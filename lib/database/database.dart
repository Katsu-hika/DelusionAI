import 'dart:async';

import 'package:chatia_proj/database/color_converter.dart';
import 'package:chatia_proj/models/expression.dart';
import 'package:chatia_proj/models/group_expression.dart';
import 'package:chatia_proj/models/group_model.dart';
import 'package:chatia_proj/models/group_visual_novel_greeting.dart';
import 'package:chatia_proj/models/participant.dart';
import 'package:chatia_proj/models/cg_scene.dart';
import 'package:chatia_proj/models/character_tag.dart';
import 'package:chatia_proj/models/chat.dart';
import 'package:chatia_proj/models/tag.dart';
import 'package:chatia_proj/models/visual_novel_greeting.dart';
import 'package:chatia_proj/models/vn_group_message.dart';
import 'package:chatia_proj/models/vn_message.dart';
import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';
import 'package:flutter/material.dart' show Color;
import 'package:path_provider/path_provider.dart';
import 'package:chatia_proj/models/character.dart';
import 'package:flutter/material.dart' show debugPrint;

part 'database.g.dart';

final database = AppDatabase();

@UseRowClass(Character)
class Characters extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get name => text().withLength()();
  TextColumn get description => text().nullable()();
  TextColumn get firstMessage => text().nullable()();
  TextColumn get personalitySummary => text().nullable()();
  TextColumn get scenario => text().nullable()();
  TextColumn get exampleDialogue => text().nullable()();
  TextColumn get author => text().withLength().nullable()();
  TextColumn get photoPath => text().nullable()();
  TextColumn get bannerPath => text().nullable()();
  BoolColumn get isPersona => boolean()();
}

@TableIndex(name: 'idx_chat_scenario', columns: {#vnScenarioId})
@UseRowClass(Chat)
class Chats extends Table{
  IntColumn get id => integer().autoIncrement()();
  TextColumn get name => text()();
  TextColumn get type => text()(); //ex 'normal' or 'vn'
  IntColumn get groupId => integer().nullable()();
  IntColumn get vnScenarioId => integer().named('vn_scenario_id').references(VisualNovelScenarios, #id, onDelete: KeyAction.cascade)();
  DateTimeColumn get createdAt => dateTime()();
  DateTimeColumn get lastMessage => dateTime()();
}

@TableIndex(name: 'idx_participant_chat', columns: {#chatId})
@TableIndex(name: 'idx_participant_character', columns: {#characterId})
@UseRowClass(Participant)
class Participants extends Table{
  IntColumn get id => integer().autoIncrement()();
  IntColumn get chatId => integer().named('chat_id').references(Chats, #id, onDelete: KeyAction.cascade)();
  IntColumn get characterId => integer().named('character_id').references(Characters, #id, onDelete: KeyAction.cascade)();
}

@TableIndex(name: 'idx_vn_message_chat', columns: {#chatId})
@TableIndex(name: 'idx_vn_message_sender', columns: {#senderId})
@UseRowClass(VnMessage)
class VnMessages extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get chatId => integer().named('chat_id').references(Chats, #id, onDelete: KeyAction.cascade)();
  IntColumn get senderId => integer().named('sender_id').references(Characters, #id, onDelete: KeyAction.cascade)();
  BoolColumn get isPersona => boolean()();
  TextColumn get content => text()();
  DateTimeColumn get timestamp => dateTime()();
  TextColumn get expression => text().nullable()();
}

@TableIndex(name: 'idx_vn_group_message_chat', columns: {#chatId})
@UseRowClass(VnGroupMessage)
class VnGroupMessages extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get chatId => integer().named('chat_id').references(Chats, #id, onDelete: KeyAction.cascade)();
  BoolColumn get isPersona => boolean()();
  TextColumn get content => text()();
  DateTimeColumn get timestamp => dateTime()();
  TextColumn get expression => text().nullable()();
}

@TableIndex(name: 'idx_vn_scenario_character', columns: {#characterId})
@UseRowClass(VisualNovelScenarioModel)
class VisualNovelScenarios extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get characterId => integer().named('character_id').references(Characters, #id, onDelete: KeyAction.cascade)();
  TextColumn get content => text()();
  TextColumn get scenarioSummary => text().nullable()();
  TextColumn get backgroundImgPath => text().nullable()();
}

@TableIndex(name: 'idx_group_vn_scenario_group', columns: {#groupId})
@UseRowClass(GroupVisualNovelScenarioModel)
class GroupVisualNovelScenarios extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get groupId => integer().named('group_id').references(Groups, #id, onDelete: KeyAction.cascade)();
  TextColumn get content => text()();
  TextColumn get scenarioSummary => text().nullable()();
  TextColumn get backgroundImgPath => text().nullable()();
}

@TableIndex(name: 'idx_cg_scene_scenario', columns: {#vnScenarioId})
@UseRowClass(CgSceneModel)
class CgScenes extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get vnScenarioId => integer().named('vn_scenario_id').references(VisualNovelScenarios, #id, onDelete: KeyAction.cascade)();
  TextColumn get name => text()();
  TextColumn get imagePath => text().named('image_path')();
}

@TableIndex(name: 'idx_expression_scenario', columns: {#vnScenarioId})
@UseRowClass(ExpressionModel)
class Expressions extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get name => text()();
  TextColumn get meaning => text()();
  IntColumn get vnScenarioId => integer().named('vn_scenario_id').references(VisualNovelScenarios, #id, onDelete: KeyAction.cascade)();
  BoolColumn get nude => boolean().named('nude').withDefault(const Constant(false))();
  IntColumn get sheet => integer().named('sheet').withDefault(const Constant(1))();
  TextColumn get expressionImgPath => text()();
}

@TableIndex(name: 'idx_group_expression_scenario', columns: {#vnScenarioId})
@TableIndex(name: 'idx_group_expression_character', columns: {#characterId})
@UseRowClass(GroupExpressionModel)
class GroupExpressions extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get name => text()();
  TextColumn get meaning => text()();
  IntColumn get vnScenarioId => integer().named('vn_scenario_id').references(GroupVisualNovelScenarios, #id, onDelete: KeyAction.cascade)();
  IntColumn get characterId => integer().named('character_id').references(Characters, #id, onDelete: KeyAction.cascade)();
  BoolColumn get nude => boolean().named('nude').withDefault(const Constant(false))();
  IntColumn get sheet => integer().named('sheet').withDefault(const Constant(1))();
  TextColumn get expressionImgPath => text()();
}

@UseRowClass(Tag)
class Tags extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get name => text()();
}

@TableIndex(name: 'idx_chartag_tag', columns: {#tagId})
@TableIndex(name: 'idx_chartag_character', columns: {#characterId})
@UseRowClass(CharacterTag)
class CharacterTags extends Table{
  IntColumn get id => integer().autoIncrement()();
  IntColumn get tagId => integer().named('tag_id').references(Tags, #id, onDelete: KeyAction.cascade)();
  IntColumn get characterId => integer().named('character_id').references(Characters, #id, onDelete: KeyAction.cascade)();
}

@TableIndex(name: 'idx_defaultpersona_character', columns: {#defaultPersonaId})
class AppSettings extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get defaultPersonaId => integer().nullable().references(Characters, #id)();
  TextColumn get apiUrl => text().named('api_url').nullable()();
  TextColumn get apiKey => text().named('api_key').nullable()();
  TextColumn get modelId => text().named('model_id').nullable()();
  TextColumn get deepseekApiKey => text().named('deepseek_api_key').nullable()();
  TextColumn get deepseekModelId => text().named('deepseek_model_id').nullable()();
  TextColumn get openrouterApiKey => text().named('openrouter_api_key').nullable()();
  TextColumn get openrouterModelId => text().named('openrouter_model_id').nullable()();
  TextColumn get openrouterProvider => text().named('openrouter_provider').nullable()();
  TextColumn get customApiUrl => text().named('custom_api_url').nullable()();
  TextColumn get customApiKey => text().named('custom_api_key').nullable()();
  TextColumn get customModelId => text().named('custom_model_id').nullable()();
  IntColumn get contextSize => integer().named('context_size').withDefault(const Constant(32000))();
  IntColumn get maxTokens => integer().named('max_tokens').withDefault(const Constant(1024))();
  RealColumn get temperature => real().named('temperature').withDefault(const Constant(1.10))();
  RealColumn get frequencyPenalty => real().named('frequency_penalty').withDefault(const Constant(0.0))();
  RealColumn get presencePenalty => real().named('presence_penalty').withDefault(const Constant(0.0))();
  IntColumn get topK => integer().named('top_k').withDefault(const Constant(40))();
  RealColumn get topP => real().named('top_p').withDefault(const Constant(0.95))();
  RealColumn get repetitionPenalty => real().named('repetition_penalty').withDefault(const Constant(1.10))();
  RealColumn get minP => real().named('min_p').withDefault(const Constant(0.050))();
  RealColumn get topA => real().named('top_a').withDefault(const Constant(0.000))();
  TextColumn get mainPrompt => text().named('main_prompt').nullable()();
  BoolColumn get reasoning => boolean().named('reasoning').withDefault(const Constant(false))();
  IntColumn get chatShieldColor => integer().named('chat_shield_color').map(const ColorConverter()).nullable()();
  IntColumn get chatBaseTextColor => integer().named('chat_base_text_color').map(const ColorConverter()).nullable()();
  IntColumn get chatQuoteTextColor => integer().named('chat_quote_text_color').map(const ColorConverter()).nullable()();
  IntColumn get chatAsteriskTextColor => integer().named('chat_asterisk_text_color').map(const ColorConverter()).nullable()();
  IntColumn get chatCharacterNameColor => integer().named('chat_character_name_color').map(const ColorConverter()).nullable()();
  IntColumn get chatPersonaNameColor => integer().named('chat_persona_name_color').map(const ColorConverter()).nullable()();
  RealColumn get chatFontSize => real().named('chatFontSize').nullable()();
  BoolColumn get enableChatShield => boolean().named("enable_chat_shield").withDefault(const Constant(false))();
  BoolColumn get isDarkMode => boolean().named("is_dark_mode").withDefault(const Constant(false))();
}

@TableIndex(name: 'idx_character1_character', columns: {#characterId1})
@TableIndex(name: 'idx_character2_character', columns: {#characterId2})
@UseRowClass(GroupModel)
class Groups extends Table{
  IntColumn get id => integer().autoIncrement()();
  TextColumn get name => text().nullable()();
  IntColumn get characterId1 => integer().references(Characters, #id)();
  IntColumn get characterId2 => integer().references(Characters, #id)();
}

@DriftDatabase(tables: [
  Characters,
  Chats,
  Participants,
  VisualNovelScenarios,
  CgScenes,
  Tags,
  CharacterTags,
  AppSettings,
  Expressions,
  VnMessages,
  Groups,
  GroupVisualNovelScenarios,
  GroupExpressions,
  VnGroupMessages,
])
class AppDatabase extends _$AppDatabase {
  // After generating code, this class needs to define a `schemaVersion` getter
  // and a constructor telling drift where the database should be stored.
  // These are described in the getting started guide: https://drift.simonbinder.eu/setup/
  AppDatabase() : super(_openConnection());

  @override
  int get schemaVersion => 11;


  //dart run build_runner build

  @override
  MigrationStrategy get migration {

    Future<void> addColumnIfNotExists(Migrator m, TableInfo<Table, dynamic> table, GeneratedColumn column) async{
      try{
        await m.addColumn(table, column);
      } catch (e){
        if(!e.toString().contains('duplicate')){
          print("Column ${column.name} already exists, ignoring.");
          rethrow;
        }
      }
    }

    return MigrationStrategy(
      beforeOpen: (details) async{
        await customStatement('PRAGMA foreign_keys = ON');
      },
      onUpgrade: (Migrator m, int from, int to) async {
        debugPrint('$from $to');
        if (from < to) {
          print("updating database");
          await m.createTable(groups);
          await m.createTable(groupVisualNovelScenarios);
          await m.createTable(groupExpressions);
          await m.createTable(vnGroupMessages);
          await addColumnIfNotExists(m, chats, chats.groupId);
          await addColumnIfNotExists(m, appSettings, appSettings.deepseekApiKey);
          await addColumnIfNotExists(m, appSettings, appSettings.deepseekModelId);
          await addColumnIfNotExists(m, appSettings, appSettings.openrouterApiKey);
          await addColumnIfNotExists(m, appSettings, appSettings.openrouterModelId);
          await addColumnIfNotExists(m, appSettings, appSettings.customApiUrl);
          await addColumnIfNotExists(m, appSettings, appSettings.customApiKey);
          await addColumnIfNotExists(m, appSettings, appSettings.customModelId);
          if (from < 8) {
            // Expression sheets: the legacy standard set becomes sheet 1 and
            // the legacy NSFW set becomes sheet 2.
            await addColumnIfNotExists(m, expressions, expressions.sheet);
            // New rows already default to sheet 1; only the old NSFW rows need
            // to be moved to sheet 2.
            await customStatement(
              'UPDATE expressions SET sheet = 2 WHERE nude = 1',
            );
          }
          if (from < 9) {
            // Group scenarios get the same optional expression sheets.
            await addColumnIfNotExists(
              m,
              groupExpressions,
              groupExpressions.sheet,
            );
            await customStatement(
              'UPDATE group_expressions SET sheet = 2 WHERE nude = 1',
            );
          }
          if (from < 10) {
            // OpenRouter provider routing selection (empty/null means Auto).
            await addColumnIfNotExists(m, appSettings, appSettings.openrouterProvider);
          }
          if (from < 11) {
            // Static CG images attached to each single-character VN scenario.
            await m.createTable(cgScenes);
          }
          print("finished update");
        }
      }
    );
  }

  static QueryExecutor _openConnection() {
    return driftDatabase(
      name: 'chatiaProjDatabaseBeta1',
      native: const DriftNativeOptions(
        // By default, `driftDatabase` from `package:drift_flutter` stores the
        // database files in `getApplicationDocumentsDirectory()`.
        databaseDirectory: getApplicationSupportDirectory,
      ),
      // If you need web support, see https://drift.simonbinder.eu/platforms/web/
    ).interceptWith(LogInterceptor());
  }
}

class LogInterceptor extends QueryInterceptor {
  Future<T> _run<T>(
    String description,
    FutureOr<T> Function() operation,
  ) async {
    final stopwatch = Stopwatch()..start();
    debugPrint('Running $description');

    try {
      final result = await operation();
      debugPrint(' => succeeded after ${stopwatch.elapsedMilliseconds}ms');
      return result;
    } on Object catch (e) {
      debugPrint(' => failed after ${stopwatch.elapsedMilliseconds}ms ($e)');
      rethrow;
    }
  }

  @override
  TransactionExecutor beginTransaction(QueryExecutor parent) {
    debugPrint('begin');
    return super.beginTransaction(parent);
  }

  @override
  Future<void> commitTransaction(TransactionExecutor inner) {
    return _run('commit', () => inner.send());
  }

  @override
  Future<void> rollbackTransaction(TransactionExecutor inner) {
    return _run('rollback', () => inner.rollback());
  }

  @override
  Future<void> runBatched(
    QueryExecutor executor,
    BatchedStatements statements,
  ) {
    return _run(
      'batch with $statements',
      () => executor.runBatched(statements),
    );
  }

  @override
  Future<int> runInsert(
    QueryExecutor executor,
    String statement,
    List<Object?> args,
  ) {
    return _run(
      '$statement with $args',
      () => executor.runInsert(statement, args),
    );
  }

  @override
  Future<int> runUpdate(
    QueryExecutor executor,
    String statement,
    List<Object?> args,
  ) {
    return _run(
      '$statement with $args',
      () => executor.runUpdate(statement, args),
    );
  }

  @override
  Future<int> runDelete(
    QueryExecutor executor,
    String statement,
    List<Object?> args,
  ) {
    return _run(
      '$statement with $args',
      () => executor.runDelete(statement, args),
    );
  }

  @override
  Future<void> runCustom(
    QueryExecutor executor,
    String statement,
    List<Object?> args,
  ) {
    return _run(
      '$statement with $args',
      () => executor.runCustom(statement, args),
    );
  }

  @override
  Future<List<Map<String, Object?>>> runSelect(
    QueryExecutor executor,
    String statement,
    List<Object?> args,
  ) {
    return _run(
      '$statement with $args',
      () => executor.runSelect(statement, args),
    );
  }
}

