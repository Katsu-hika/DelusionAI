import 'package:chatia_proj/database/database.dart';
import 'package:chatia_proj/models/vn_group_message.dart';
import 'package:chatia_proj/models/vn_message.dart';
import 'package:drift/drift.dart';
import 'package:flutter/material.dart' show debugPrint;

class MessageRepository {
  final AppDatabase db = database;

  /// Save a VN message on database
  Future<int> sendVnMessage(VnMessage vnMessage) async {
    late int messageId;
    await db.transaction(() async {
      messageId = await db.into(db.vnMessages).insert(vnMessage.toCompanion());

      // Keep Chat.lastMessage current
      await (db.update(db.chats)..where((c) => c.id.equals(vnMessage.chatId)))
          .write(ChatsCompanion(lastMessage: Value(DateTime.now())));
    });
    return messageId;
  }

  /// Print all participants
  Future debugAllParticipants() async{
    // Executa o SQL bruto
    final query = await db.customSelect('SELECT * FROM participants;').get();
    for(var participant in query){
      debugPrint("${participant.data}");
    }
  }

  /// Print all chats
  Future debugAllChats() async{
    // Executa o SQL bruto
    final query = await db.customSelect('SELECT * FROM chats;').get();
    for(var chat in query){
      debugPrint("${chat.data}");
    }

  }

  Future<VnMessage?> getLastVnMessage(int chatId) async {
    final messages = await (db.select(db.vnMessages)
          ..where((m) => m.chatId.equals(chatId))
          ..orderBy([
            (m) => OrderingTerm.desc(m.timestamp),
            (m) => OrderingTerm.desc(m.id),
          ]))
        .get();

    if (messages.isEmpty) {
      return null;
    }

    return messages.first;
  }

  Future<void> deleteLastVnMessage(int chatId) async {
    final lastMessage = await getLastVnMessage(chatId);
    if (lastMessage == null || lastMessage.id == null) {
      return;
    }

    await (db.delete(db.vnMessages)
          ..where((m) => m.id.equals(lastMessage.id!)))
        .go();
  }

  Future<void> deleteMessage(int messageId) async {
    await (db.delete(db.vnMessages)
          ..where((m) => m.id.equals(messageId)))
        .go();
  }


  /////////// Group methods ////////////////
  ///Save a vn message for group chat
  Future<int> sendVnGroupMessage(VnGroupMessage vnMessage) async {
    late int messageId;
    await db.transaction(() async {
      messageId = await db.into(db.vnGroupMessages).insert(vnMessage.toCompanion());

      // Keep Chat.lastMessage current
      await (db.update(db.chats)..where((c) => c.id.equals(vnMessage.chatId)))
          .write(ChatsCompanion(lastMessage: Value(DateTime.now())));
    });
    return messageId;
  }

  /// Get the last vn message from a group chat
  Future<VnGroupMessage?> getLastVnGroupMessage(int chatId) async {
    final messages = await (db.select(db.vnGroupMessages)
          ..where((m) => m.chatId.equals(chatId))
          ..orderBy([
            (m) => OrderingTerm.desc(m.timestamp),
            (m) => OrderingTerm.desc(m.id),
          ]))
        .get();

    if (messages.isEmpty) {
      return null;
    }

    return messages.first;
  }

  /// Delete the last vn message from a group chat
  Future<void> deleteLastVnGroupMessage(int chatId) async {
    final lastMessage = await getLastVnGroupMessage(chatId);
    if (lastMessage == null || lastMessage.id == null) {
      return;
    }

    await (db.delete(db.vnGroupMessages)
          ..where((m) => m.id.equals(lastMessage.id!)))
        .go();
  }


}