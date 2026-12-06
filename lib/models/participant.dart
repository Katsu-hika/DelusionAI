import 'package:chatia_proj/database/database.dart';
import 'package:drift/drift.dart';

class Participant {
  int? id;
  final int chatId;
  final int characterId;

  Participant({this.id, required this.chatId, required this.characterId});
}

extension ParticipantExtension on Participant{
  ParticipantsCompanion toCompanion(){
    return ParticipantsCompanion(
      id: id == null? const Value.absent() : Value(id!),
      chatId: Value(chatId),
      characterId: Value(characterId)
    );
  }
}