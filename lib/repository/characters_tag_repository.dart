import 'package:chatia_proj/database/database.dart';
import 'package:chatia_proj/models/character_tag.dart';
import 'package:chatia_proj/models/tag.dart';
import 'package:chatia_proj/models/tagstate.dart';
import 'package:drift/drift.dart';
import 'package:rxdart/rxdart.dart';

class CharacterTagsRepository {
  final AppDatabase db = database;
  
  /// Gets all the tags related to a character in Tag model.
  Stream<List<Tag>> watchAllTagsFromCharacter(int characterId) {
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

  /// Gets all the Character Tags from the CharacterTags table.
  Stream<List<CharacterTag>> watchAllCharacterTags(int characterId){
    return (db.select(db.characterTags)
      ..where((ct) => ct.characterId.equals(characterId))).watch();
  }

  Stream<List<Tag>> watchAllTags() {
    return (db.select(db.tags)
          ..orderBy([
            (t) => OrderingTerm(
                  expression: t.name.collate(Collate.noCase),
                  mode: OrderingMode.asc,
                )
          ]))
        .watch();
  }

  Stream<List<Tag>> watchTagsCharacterDoesntHave(int characterId) {
    return Rx.combineLatest2(
      watchAllTags(),
      watchAllTagsFromCharacter(characterId),
      (List<Tag> allTags, List<Tag> characterTags) {
        final characterTagIds = characterTags.map((tag) => tag.id).toSet();
        return allTags.where((tag) => !characterTagIds.contains(tag.id)).toList();
      },
    );
  }

  

  Future<int> saveTag(Tag tag){
    return db.into(db.tags).insert(tag.toCompanion());
  }

  Future<void> updateTag(Tag tag){
    return db
      .into(db.tags)
      .insertOnConflictUpdate(
        TagsCompanion.insert(
          id: Value(tag.id!),
          name: tag.name,
        )
      );
  }

  Future<void> deleteTag(int tagId){
    return (db.delete(db.tags)
    ..where((t) => t.id.equals(tagId))).go();
  }

  Future<int> addTagToCharacter(CharacterTag characterTag){
    return db.into(db.characterTags).insert(characterTag.toCompanion());
  }

  /// Watches all tags with their association status to a character.
  /// Returns a stream of TagState objects containing:
  /// - tagId: the ID of the tag
  /// - name: the name of the tag
  /// - characterTagId: the ID from the characterTags table (null if not associated)
  Stream<List<TagState>> watchCharacterTagsState(int characterId) {
    return Rx.combineLatest2(
      watchAllTags(),
      watchAllCharacterTags(characterId),
      (List<Tag> allTags, List<CharacterTag> characterTags) {
        final characterTagMap = {
          for (var ct in characterTags) ct.tagId: ct.id
        };
        
        return allTags.map((tag) {
          return TagState(
            tagId: tag.id!,
            characterTagId: characterTagMap[tag.id],
            name: tag.name,
          );
        }).toList();
      },
    );
  }

  /// Disassociate a tag from a character
  Future<void> removeCharacterTag(int characterTagId){
    return (db.delete(db.characterTags)
    ..where((ct) => ct.id.equals(characterTagId))).go();
  }

}