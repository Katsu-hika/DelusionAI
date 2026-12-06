import 'package:chatia_proj/database/database.dart';
import 'package:drift/drift.dart';

class GroupModel {
  final int? id;
  final String? name;
  final int characterId1;
  final int characterId2;

  GroupModel({
    this.id, 
    this.name, 
    required this.characterId1, 
    required this.characterId2,
  });
}

extension GroupModelExtension on GroupModel{
  GroupsCompanion toCompanion(){
    return GroupsCompanion(
      id: id == null ? const Value.absent() : Value(id!),
      characterId1: Value(characterId1),
      characterId2: Value(characterId2)
    );
  }
}