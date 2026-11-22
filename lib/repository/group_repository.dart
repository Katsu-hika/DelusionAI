import 'package:chatia_proj/core/locator.dart';
import 'package:chatia_proj/database/database.dart';
import 'package:chatia_proj/models/group_model.dart';
import 'package:chatia_proj/repository/alternate_greetings_repository.dart';
import 'package:chatia_proj/repository/chat_repository.dart';

class GroupRepository {
  final AppDatabase db = database;

  /// Save Group
  Future<int> addGroup(GroupModel group){
    try{
      return db.into(db.groups).insert(group.toCompanion());
    }
    catch(e){
      throw Exception("An unexpected error occurred while saving the character to the database.");
    }
  }

  /// Watch all groups
  Stream<List<GroupModel>> watchAllGroups(){
    return db.select(db.groups).watch();
  }

  /// Get a group
  Future<GroupModel?> getGroup(int groupId){
    return (db.select(db.groups)..where((group) => group.id.equals(groupId))).getSingleOrNull();
  }

  /// Watch a group
  Stream<GroupModel> watchGroup(int groupId){
    return (db.select(db.groups)..where((group) => group.id.equals(groupId))).watchSingle();
  }

  /// Delete a character
  Future deleteGroup(int groupId) async{
    //delete all chats from the group first
    await locator<ChatRepository>().deleteAllChatsForGroup(groupId);
    //delete all visual novel from the character
    final vnscenarios = await locator<AlternateGreetingsRepository>().getAllVisualNovelGreetingsFromGroup(groupId);
    for(var vnscenario in vnscenarios){
      await locator<AlternateGreetingsRepository>().deleteGroupVisualNovelGreeting(vnscenario.id!);
    }
    //then delete the group
    return (db.delete(db.groups)
    ..where((g) => g.id.equals(groupId))).go();
  }

}