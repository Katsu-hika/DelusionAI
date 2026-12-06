import 'package:chatia_proj/database/database.dart';
import 'package:drift/drift.dart';

class CharacterTag {
  int? id;
  final int characterId;
  final int tagId;

  CharacterTag({this.id, required this.characterId, required this.tagId});
}

extension CharacterTagExtension on CharacterTag{
  CharacterTagsCompanion toCompanion(){
    return CharacterTagsCompanion(
      id: id == null ? const Value.absent() : Value(id!),
      characterId: Value(characterId),
      tagId: Value(tagId)
    );
  }
}