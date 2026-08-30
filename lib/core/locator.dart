import 'package:chatia_proj/core/routers.dart';
import 'package:chatia_proj/repository/alternate_greetings_repository.dart';
import 'package:chatia_proj/repository/appsettings_repository.dart';
import 'package:chatia_proj/repository/character_repository.dart';
import 'package:chatia_proj/repository/characters_tag_repository.dart';
import 'package:chatia_proj/repository/chat_repository.dart';
import 'package:chatia_proj/repository/group_repository.dart';
import 'package:chatia_proj/repository/message_repository.dart';
import 'package:get_it/get_it.dart';
import 'package:go_router/go_router.dart';


final locator = GetIt.instance;

void setupLocator() {
  // Inicializa seus repositórios como Singletons
  locator.registerLazySingleton<ChatRepository>(() => ChatRepository());
  locator.registerLazySingleton<AppsettingsRepository>(() => AppsettingsRepository());
  locator.registerLazySingleton<MessageRepository>(() => MessageRepository());
  locator.registerLazySingleton<CharacterRepository>(() => CharacterRepository());
  locator.registerLazySingleton<CharacterTagsRepository>(() => CharacterTagsRepository());
  locator.registerLazySingleton<AlternateGreetingsRepository>(() => AlternateGreetingsRepository());
  locator.registerLazySingleton<GroupRepository>(() => GroupRepository());
  locator.registerLazySingleton<GoRouter>(() => createRouter());
}