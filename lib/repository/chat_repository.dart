import 'package:chatia_proj/core/locator.dart';
import 'package:chatia_proj/database/database.dart';
import 'package:chatia_proj/models/character.dart';
import 'package:chatia_proj/models/chat.dart';
import 'package:chatia_proj/models/expression.dart';
import 'package:chatia_proj/models/participant.dart';
import 'package:chatia_proj/models/recent_chat.dart';
import 'package:chatia_proj/models/vn_chat_state.dart';
import 'package:chatia_proj/models/vn_chatlog.dart';
import 'package:chatia_proj/models/vn_group_chat_state.dart';
import 'package:chatia_proj/models/vn_group_chatlog.dart';
import 'package:chatia_proj/models/vn_message.dart';
import 'package:chatia_proj/repository/group_repository.dart';
import 'package:drift/drift.dart';
import 'package:flutter/material.dart' show debugPrint;
import 'package:rxdart/rxdart.dart';

class ChatRepository {
  final AppDatabase db = database;

  /// Create new VN Chat
  Future<int> createNewVnChat(
    int characterId,
    int personaId,
    String chatName,
    int vnScenarioId,
  ) async {
    try {
      final createdAt = DateTime.now();
      final lastMessage = DateTime.now();
      final newChat = Chat(
        type: "vn",
        vnScenarioId: vnScenarioId,
        name: chatName,
        createdAt: createdAt,
        lastMessage: lastMessage,
      ).toCompanion();
      final newChatId = await db.into(db.chats).insert(newChat);
      final participantPersona = Participant(
        chatId: newChatId,
        characterId: personaId,
      ).toCompanion();
      final characterPersona = Participant(
        chatId: newChatId,
        characterId: characterId,
      ).toCompanion();
      await db.into(db.participants).insert(participantPersona);
      await db.into(db.participants).insert(characterPersona);
      return newChatId;
    } catch (e) {
      throw Exception("Database communication error: $e");
    }
  }

  /// Replaces the persona participant of a chat with a new persona.
  Future<void> changeChatPersona(int chatId, int newPersonaId) async {
    try {
      final personaRow = await (db.select(db.participants).join([
        innerJoin(
          db.characters,
          db.characters.id.equalsExp(db.participants.characterId),
        ),
      ])
        ..where(
          db.participants.chatId.equals(chatId) &
          db.characters.isPersona.equals(true),
        ))
        .getSingleOrNull();

      if(personaRow == null){
        throw Exception("No persona participant found for this chat.");
      }

      final participant = personaRow.readTable(db.participants);
      final int? participantId = participant.id;
      if(participantId == null){
        throw Exception("No persona participant id found for this chat.");
      }
      await (db.update(db.participants)
            ..where((p) => p.id.equals(participantId)))
          .write(
            ParticipantsCompanion(
              characterId: Value(newPersonaId),
            ),
          );
    } catch (e) {
      throw Exception("Database communication error: $e");
    }
  }

  /// Get last chat with character
  Future<Chat?> getLastChatWithCharacter(int characterId) async {
    final query = (db.select(db.chats))
      ..where(
        (c) => c.type.equals('vn') & c.id.isInQuery(
          db.selectOnly(db.participants)
            ..addColumns([db.participants.chatId])
            ..where(db.participants.characterId.equals(characterId)),
        ),
      )
      ..orderBy([(c) => OrderingTerm.desc(c.lastMessage)])
      ..limit(1);

    return query.getSingleOrNull();
  }

  
  /*Stream<int?> watchLastVnChatIdWithCharacter(int characterId) {
    final query = db.select(db.chats)
      ..where(
        (c) =>
            c.type.equals('vn') &
            c.id.isInQuery(
              db.selectOnly(db.participants)
                ..addColumns([db.participants.chatId])
                ..where(db.participants.characterId.equals(characterId)),
            ),
      )
      ..orderBy([(c) => OrderingTerm.desc(c.lastMessage)])
      ..limit(1);

    // Executamos o watch e mapeamos o objeto Chat para apenas o seu ID
    return query.watchSingleOrNull().map((chat) => chat?.id);
  }*/

  /// watches the most recent chat
  Stream<Chat?> watchLastChatWithCharacter(int characterId) {
    final query = (db.select(db.chats)
      ..where(
        (c) => c.type.equals('vn') &
            c.id.isInQuery(
              db.selectOnly(db.participants)
                ..addColumns([db.participants.chatId])
                ..where(db.participants.characterId.equals(characterId)),
            ),
      )
      ..orderBy([(c) => OrderingTerm.desc(c.lastMessage)])
      ..limit(1));

    // O Drift criará um stream que emite um novo valor
    // toda vez que as tabelas 'chats' ou 'participants' sofrerem alteração.
    return query.watchSingleOrNull();
  }

  Stream<List<RecentChat>> watchRecentChatsFromCharacter(int characterId) {
    // Get all chats where the character is a participant
    final chatsStream =
        (db.select(db.chats)
              ..where(
                (c) => c.type.equals("vn") & c.id.isInQuery(
                  db.selectOnly(db.participants)
                    ..addColumns([db.participants.chatId])
                    ..where(db.participants.characterId.equals(characterId)),
                ),
              )
              ..orderBy([(c) => OrderingTerm.desc(c.lastMessage)]))
            .watch();

    return chatsStream.map((chats) {
      return chats.map((chat) {
        return RecentChat(
          chatId: chat.id!,
          chatName: chat.name,
          type: chat.type,
          lastMessageTimestamp: chat.lastMessage,
        );
      }).toList();
    });
  }

  /// Watch a chat
  Stream<Chat> watchChat(int chatId) {
    return (db.select(
      db.chats,
    )..where((c) => c.id.equals(chatId))).watchSingle();
  }

  //watch all chats where the character is a participant
  Stream<List<Chat>> watchAllChatsFromCharacter(int characterId) {
    final query = (db.select(db.chats)
      ..where(
        (c) => c.id.isInQuery(
          db.selectOnly(db.participants)
            ..addColumns([db.participants.chatId])
            ..where(db.participants.characterId.equals(characterId)),
        ),
      )
      ..orderBy([(c) => OrderingTerm.desc(c.lastMessage)]));

    return query.watch();
  }

  /// Get all chats
  Future<List<Chat>> getAllChats() async {
    try {
      return await db.select(db.chats).get();
    } catch (e) {
      debugPrint("Ocorreu um erro na tabela Chats: $e");
      final empty = List<Chat>.empty();
      return empty;
    }
  }

  /// Get all participants
  Future<List<Participant>> getAllParticipants() async {
    try {
      return await db.select(db.participants).get();
    } catch (e) {
      debugPrint("Ocorreu um erro na tabela PARTICIPANTS: $e");
      final empty = List<Participant>.empty();
      return empty;
    }
  }

  /// Persists the expression sheet selected for a single-character VN chat.
  Future<void> saveVnChatExpressionSheet(int chatId, int sheet) async {
    try {
      await (db.update(db.chats)..where((c) => c.id.equals(chatId))).write(
        ChatsCompanion(selectedExpressionSheet: Value(sheet)),
      );
    } catch (e) {
      throw Exception("Database communication error: $e");
    }
  }

  /// Persists one or both character expression sheets for a group chat.
  Future<void> saveVnGroupChatExpressionSheets(
    int chatId, {
    int? character1Sheet,
    int? character2Sheet,
  }) async {
    if (character1Sheet == null && character2Sheet == null) return;
    try {
      await (db.update(db.chats)..where((c) => c.id.equals(chatId))).write(
        ChatsCompanion(
          selectedGroupExpressionSheetCharacter1: character1Sheet == null
              ? const Value.absent()
              : Value(character1Sheet),
          selectedGroupExpressionSheetCharacter2: character2Sheet == null
              ? const Value.absent()
              : Value(character2Sheet),
        ),
      );
    } catch (e) {
      throw Exception("Database communication error: $e");
    }
  }

  /// Update the chatname
  Future updateChatName(int chatId, String newChatName) async{
    return (db.update(db.chats)
      ..where((c) => c.id.equals(chatId)))
      .write(ChatsCompanion(
        name: Value(newChatName)
      )
    );
  }

  /// Carrega chat + characters uma única vez
  Future<(Chat, List<Character>)> loadChatLog(int chatId) async {
    final chat = await (db.select(db.chats)
      ..where((t) => t.id.equals(chatId)))
        .getSingle();

    final characters = await (db.select(db.participants).join([
      innerJoin(
        db.characters,
        db.characters.id.equalsExp(db.participants.characterId),
      ),
    ])..where(db.participants.chatId.equals(chatId)))
        .get()
        .then((rows) => rows.map((row) => row.readTable(db.characters)).toList());

    return (chat, characters);
  }

  /// Carrega chat + characters + expressões + background uma única vez
  Future<(Chat, List<Character>, List<ExpressionModel>, String?, int)>
      loadVnChatLog(int chatId) async {
    final chat = await (db.select(db.chats)
      ..where((t) => t.id.equals(chatId)))
        .getSingle();

    final characters = await (db.select(db.participants).join([
      innerJoin(
        db.characters,
        db.characters.id.equalsExp(db.participants.characterId),
      ),
    ])..where(db.participants.chatId.equals(chatId)))
        .get()
        .then((rows) => rows.map((row) => row.readTable(db.characters)).toList());

    // Expressions belong to the character now, not to the scenario.
    Character? vnCharacter;
    for (final character in characters) {
      if (!character.isPersona) {
        vnCharacter = character;
        break;
      }
    }
    final int? characterId = vnCharacter?.id;
    final List<ExpressionModel> expressions = characterId == null
        ? <ExpressionModel>[]
        : await (db.select(db.characterExpressions)
              ..where((e) => e.characterId.equals(characterId)))
            .get();
    final vnScenario = await (db.select(db.visualNovelScenarios)
          ..where((v) => v.id.equals(chat.vnScenarioId)))
        .getSingle();
    final backgroundImgPath = vnScenario.backgroundImgPath;

    return (
      chat,
      characters,
      expressions,
      backgroundImgPath,
      vnScenario.startingExpressionSheet,
    );
  }

  /// Watch vn chat state
  Stream<VnChatState> watchVnChatStateRedux(int chatId){
    // 1. Carrega tudo que não muda como Future, uma única vez
    final staticDataFuture = Future.wait([
      loadVnChatLog(chatId), //chat + characters + expressions
      (db.select(db.appSettings)..where((s) => s.id.equals(1))).getSingle(),
    ]);

    // 2. Converte o Future em Stream (emite 1 vez), depois switchMap para o Stream de mensagens
    return Stream.fromFuture(staticDataFuture).switchMap((results) {
      final chatLog = results[0] as (Chat, List<Character>, List<ExpressionModel>, String?, int);
      final appSettings = results[1] as AppSetting;

      //3. Agora sim, assiste somente as mensagens
      return watchVnMessages(chatId).map((vnMessages) {
        return VnChatState(
          log: VnChatLog(
            chat: chatLog.$1,
            characters: chatLog.$2,
            vnMessages: vnMessages,
          ),
          appSettings: appSettings,
          expressions: chatLog.$3,
          backgroundImgPath: chatLog.$4,
          startingExpressionSheet: chatLog.$5,
        );
      });
    });
  }

  /// get vn chat state
  Future<VnChatState> getVnChatStateRedux(int chatId) async {
    final chatLog = await loadVnChatLog(chatId);
    final appSettings = await (db.select(db.appSettings)..where((s) => s.id.equals(1))).getSingle();
    final vnMessages = await (db.select(db.vnMessages)
      ..where((t) => t.chatId.equals(chatId))
      ..orderBy([(t) => OrderingTerm.asc(t.timestamp)]))
      .get();
    final cgScenes = await (db.select(db.cgScenes)
      ..where((cg) => cg.vnScenarioId.equals(chatLog.$1.vnScenarioId))
      ..orderBy([(cg) => OrderingTerm.asc(cg.id)]))
      .get();

    return VnChatState(
      log: VnChatLog(
        chat: chatLog.$1,
        characters: chatLog.$2,
        vnMessages: vnMessages,
      ),
      appSettings: appSettings,
      expressions: chatLog.$3,
      backgroundImgPath: chatLog.$4,
      cgScenes: cgScenes,
      startingExpressionSheet: chatLog.$5,
    );
  }
  
  /// Watch vn messages
  Stream<List<VnMessage>> watchVnMessages(int chatId){
    return (db.select(db.vnMessages)
      ..where((t) => t.chatId.equals(chatId))
      ..orderBy([(t) => OrderingTerm.asc(t.timestamp)]))
    .watch();
  }

  /// Delete chat
  Future deleteChat(int chatId) async {
    return (db.delete(db.chats)..where((c) => c.id.equals(chatId))).go();
  }

  /// Deletes all chats where the specified character is a participant.
  /// This should be called before deleting a character to ensure all associated
  /// chats are completely removed. The database cascade will automatically delete
  /// all participants and messages linked to these chats.
  Future<void> deleteAllChatsForCharacter(int characterId) async {
    try {
      // Get all chat IDs where this character is a participant
      final chatIds = await (db.selectOnly(db.participants)
            ..addColumns([db.participants.chatId])
            ..where(db.participants.characterId.equals(characterId)))
          .map((row) => row.read(db.participants.chatId))
          .get();

      // Delete all those chats (cascade will handle participants and messages)
      for (final chatId in chatIds) {
        await deleteChat(chatId!);
      }
    } catch (e) {
      throw Exception("Database communication error: $e");
    }
  }


  /////////////////// Group Chat////////////////////////
  /// add vn group chat
  Future<int> createNewVnGroupChat(
    int groupId,
    int personaId,
    String chatName,
    int vnScenarioId,
  ) async {
    try {
      //get all characters id from group
      final group = await locator<GroupRepository>().getGroup(groupId);
      if(group == null){
        throw Exception("No group found");
      }
      final createdAt = DateTime.now();
      final lastMessage = DateTime.now();
      final newChat = Chat(
        type: "group",
        vnScenarioId: vnScenarioId,
        name: chatName,
        createdAt: createdAt,
        lastMessage: lastMessage,
        groupId: groupId,
      ).toCompanion();
      final newChatId = await db.into(db.chats).insert(newChat);
      final participantPersona = Participant(
        chatId: newChatId,
        characterId: personaId,
      ).toCompanion();
      final characterPersona1 = Participant(
        chatId: newChatId,
        characterId: group.characterId1,
      ).toCompanion();
      final characterPersona2 = Participant(
        chatId: newChatId,
        characterId: group.characterId2,
      ).toCompanion();
      await db.into(db.participants).insert(participantPersona);
      await db.into(db.participants).insert(characterPersona1);
      await db.into(db.participants).insert(characterPersona2);
      return newChatId;
    } catch (e) {
      throw Exception("Database communication error: $e");
    }
  }

  /// Carrega chat + characters + expressões + background uma única vez
  Future<(Chat, List<Character>, List<ExpressionModel>, String?, int)>
      loadVnGroupChatLog(int chatId) async {
    final chat = await (db.select(db.chats)
      ..where((t) => t.type.equals('group') & t.id.equals(chatId)))
        .getSingle();

    final characters = await (db.select(db.participants).join([
      innerJoin(
        db.characters,
        db.characters.id.equalsExp(db.participants.characterId),
      ),
    ])..where(db.participants.chatId.equals(chatId)))
        .get()
        .then((rows) => rows.map((row) => row.readTable(db.characters)).toList());

    // Group chats use the expressions owned by each participating character.
    final vnCharacterIds = characters
        .where((character) => !character.isPersona)
        .map((character) => character.id)
        .whereType<int>()
        .toList();
    final List<ExpressionModel> expressions = vnCharacterIds.isEmpty
        ? <ExpressionModel>[]
        : await (db.select(db.characterExpressions)
              ..where((e) => e.characterId.isIn(vnCharacterIds)))
            .get();
    final vnScenario = await (db.select(db.groupVisualNovelScenarios)
          ..where((v) => v.id.equals(chat.vnScenarioId)))
        .getSingle();
    final backgroundImgPath = vnScenario.backgroundImgPath;

    return (
      chat,
      characters,
      expressions,
      backgroundImgPath,
      vnScenario.initialExpressionSheet,
    );
  }

  /// get vn chat state
  Future<VnGroupChatState> getVnGroupChatStateRedux(int chatId) async {
    final chatLog = await loadVnGroupChatLog(chatId);
    final appSettings = await (db.select(db.appSettings)..where((s) => s.id.equals(1))).getSingle();
    final vnMessages = await (db.select(db.vnGroupMessages)
      ..where((t) => t.chatId.equals(chatId))
      ..orderBy([(t) => OrderingTerm.asc(t.timestamp)]))
      .get();

    return VnGroupChatState(
      log: VnGroupChatLog(
        chat: chatLog.$1,
        characters: chatLog.$2,
        vnMessages: vnMessages,
      ),
      appSettings: appSettings,
      expressions: chatLog.$3,
      backgroundImgPath: chatLog.$4,
      initialExpressionSheet: chatLog.$5,
    );
  }

  /// watches the most recent chat
  Stream<Chat?> watchLastChatWithGroup(int groupId) {
    final query = (db.select(db.chats)
      ..where(
        (c) => c.type.equals('group') &
            c.groupId.equals(groupId))
      ..orderBy([(c) => OrderingTerm.desc(c.lastMessage)])
      ..limit(1));

    // O Drift criará um stream que emite um novo valor
    // toda vez que as tabelas 'chats' ou 'participants' sofrerem alteração.
    return query.watchSingleOrNull();
  }

  Future<void> deleteAllChatsForGroup(int groupId) async {
    try {
      // Get all chat IDs where this character is a participant
      final chats = await (db.select(db.chats)
            ..where((c) => c.groupId.equals(groupId)))
          .get();

      // Delete all those chats (cascade will handle participants and messages)
      for (final chat in chats) {
        await deleteChat(chat.id!);
      }
    } catch (e) {
      throw Exception("Database communication error: $e");
    }
  }

  Stream<List<RecentChat>> watchRecentChatsFromGroup(int groupId) {
    // Get all chats from the group
    final chatsStream =
        (db.select(db.chats)
              ..where(
                (c) => c.type.equals('group') & c.groupId.equals(groupId)
              )
              ..orderBy([(c) => OrderingTerm.desc(c.lastMessage)]))
            .watch();

    return chatsStream.map((chats) {
      return chats.map((chat) {
        return RecentChat(
          chatId: chat.id!,
          chatName: chat.name,
          type: chat.type,
          lastMessageTimestamp: chat.lastMessage,
        );
      }).toList();
    });
  }
  
}
