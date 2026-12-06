import 'package:chatia_proj/api_config.dart';
import 'package:chatia_proj/appsettings_debug.dart';
import 'package:chatia_proj/character_profile.dart';
import 'package:chatia_proj/group_recent_chats.dart';
import 'package:chatia_proj/mainpage.dart';
import 'package:chatia_proj/config.dart';
import 'package:chatia_proj/create_group_chat.dart';
import 'package:chatia_proj/create_vn_chat.dart';
import 'package:chatia_proj/create_vn_greeting.dart';
import 'package:chatia_proj/duplicate_expression.dart';
import 'package:chatia_proj/edit_cg_scenes.dart';
import 'package:chatia_proj/edit_expressions.dart';
import 'package:chatia_proj/edit_persona.dart';
import 'package:chatia_proj/edit_vn_background.dart';
import 'package:chatia_proj/edit_vn_greeting.dart';
import 'package:chatia_proj/group_create_vn_chat.dart';
import 'package:chatia_proj/group_edit_expressions.dart';
import 'package:chatia_proj/group_edit_vn_background.dart';
import 'package:chatia_proj/group_edit_vn_greeting.dart';
import 'package:chatia_proj/import_visual_novel_greeting.dart';
import 'package:chatia_proj/group_profile.dart';
import 'package:chatia_proj/list_group_vn_scenarios.dart';
import 'package:chatia_proj/list_vn_greeting.dart';
import 'package:chatia_proj/import_character_page.dart';
import 'package:chatia_proj/new_character.dart';
import 'package:chatia_proj/edit_character.dart';
import 'package:chatia_proj/new_persona.dart';
import 'package:chatia_proj/recent_chats.dart';
import 'package:chatia_proj/splash.dart';
import 'package:chatia_proj/streaming_markup_parser_demo.dart';
import 'package:chatia_proj/persona_config.dart';
import 'package:chatia_proj/preset_config.dart';
import 'package:chatia_proj/tag_list.dart';
import 'package:chatia_proj/teste.dart';
import 'package:chatia_proj/vn_chat.dart';
import 'package:chatia_proj/vn_group_chat.dart';
import 'package:chatia_proj/vn_group_example.dart';
import 'package:go_router/go_router.dart';

GoRouter createRouter(){
  return GoRouter(
    initialLocation: '/splash',
    routes: [
      GoRoute(
        path: '/splash',
        builder: (context, state) => const SplashScreen(),
      ),
      // Rota Inicial: Lista de Personagens
      GoRoute(
        path: '/',
        builder: (context, state) => const CharactersPage(),
        routes: [
          // Rota de Detalhe: Perfil do Personagem
          // O ":id" captura o valor passado na URL/caminho
          GoRoute(
            path: 'newcharacter',
            builder: (context, state) {
              return const NewCharacterPage();
            }
          ),
          GoRoute(
            path: 'importcharacter',
            builder: (context, state) {
              return const ImportCharacter();
            }
          ),
          GoRoute(
            path: 'groups/create',
            builder: (context, state) {
              return const CreateGroupChatPage();
            }
          ),
          //visual novel scenarios from group
          GoRoute(
            path: 'groups/:groupId',
            builder:(context, state) {
              final groupId = state.pathParameters['groupId']!;
              return GroupProfilePage(groupId: int.parse(groupId));
            },
            routes: [
            GoRoute(
              path: 'visualnovelgreetings',
              builder: (context, state){
                final groupId = state.pathParameters['groupId']!;
                return GroupListVnGreetingPage(groupId: int.parse(groupId));
              },
              routes: [
                GoRoute(
                  path: 'create',
                  builder: (context, state) {
                    final groupId = state.pathParameters['groupId']!;
                    return GroupCreateVnGreetingPage(groupId: int.parse(groupId));
                  }
                ),
                GoRoute(
                  path: 'edit/:greetingId',
                  builder: (context, state) {
                    final groupId = state.pathParameters['groupId']!;
                    final greetingId = state.pathParameters['greetingId']!;
                    return GroupEditVnGreetingPage(
                      groupId: int.parse(groupId),
                      greetingId: int.parse(greetingId),
                    );
                  }
                ),
                GoRoute(
                  path: 'background/:greetingId',
                  builder: (context, state){
                    final greetingId = state.pathParameters['greetingId']!;
                    return GroupEditVnBackgroundPage(vnScenarioId: int.parse(greetingId));
                  }
                ),
                GoRoute(
                  path: 'expressions/:greetingId',
                  builder: (context, state){
                    final groupId = state.pathParameters['groupId']!;
                    final greetingId = state.pathParameters['greetingId']!;
                    return GroupEditExpressionsPage(
                      groupId: int.parse(groupId),
                      vnScenarioId: int.parse(greetingId),
                    );
                  }
                ),
                GoRoute(
                  path: 'expressionsnude/:greetingId',
                  builder: (context, state){
                    final groupId = state.pathParameters['groupId']!;
                    final greetingId = state.pathParameters['greetingId']!;
                    return GroupEditExpressionsPage(
                      groupId: int.parse(groupId),
                      vnScenarioId: int.parse(greetingId),
                      initialSheet: 2,
                    );
                  }
                ),
              ],
            ),
            GoRoute(
              path: 'vnchat/:chatId',
              builder: (context, state) {
                final chatId = state.pathParameters['chatId']!;
                return VnGroupChatPage(chatId: int.parse(chatId));
              },
            ),
            GoRoute(
              path: '/chats',
              builder: (context, state){
                final groupId = state.pathParameters['groupId']!;
                return RecentGroupChatsPage(groupId: int.parse(groupId));
              }
            )
          ]
        ),
        GoRoute(
          path: 'expressionscopy/:greetingId',
          builder: (context, state){
            final greetingId = state.pathParameters['greetingId']!;
            return DuplicateExpression(vnScenarioId: int.parse(greetingId));
          }
        ),
        GoRoute(
          path: 'characters/:characterId',
          builder: (context, state) {
            // Extraímos o ID dos parâmetros da rota
            final characterId = state.pathParameters['characterId']!;
            return CharacterProfilePage(characterId: int.parse(characterId));
          },
          routes: [
            GoRoute(
              path: 'editprofile',
              builder: (context, state) {
                final characterId = state.pathParameters['characterId']!;
                return EditPerfilPage(characterId: int.parse(characterId));
              }
            ),
            GoRoute(
              path: 'visualnovelgreetings',
              builder: (context, state){
                final characterId = state.pathParameters['characterId']!;
                return ListVnGreetingPage(characterId: int.parse(characterId));
              },
              routes: [
                GoRoute(
                  path: 'create',
                  builder: (context, state){
                    final characterId = state.pathParameters['characterId']!;
                    return CreateVnGreetingPage(characterId: int.parse(characterId));
                  }
                ),
                GoRoute(
                  path: 'import',
                  builder: (context, state){
                    final characterId = state.pathParameters['characterId']!;
                    return ImportVnGreeting(characterId: int.parse(characterId));
                  }
                ),
                GoRoute(
                  path: 'edit/:greetingId',
                  builder: (context, state){
                    final characterId = state.pathParameters['characterId']!;
                    final greetingId = state.pathParameters['greetingId']!;
                    return EditVnGreetingPage(characterId: int.parse(characterId), greetingId: int.parse(greetingId));
                  }
                ),
                GoRoute(
                  path: 'background/:greetingId',
                  builder: (context, state){
                    final greetingId = state.pathParameters['greetingId']!;
                    return EditVnBackgroundPage(vnScenarioId: int.parse(greetingId));
                  }
                ),
                GoRoute(
                  path: 'cg/:greetingId',
                  builder: (context, state){
                    final greetingId = state.pathParameters['greetingId']!;
                    return EditCgScenesPage(vnScenarioId: int.parse(greetingId));
                  }
                ),
                GoRoute(
                  path: 'expressions/:greetingId',
                  builder: (context, state){
                    final greetingId = state.pathParameters['greetingId']!;
                    return EditExpressionsPage(vnScenarioId: int.parse(greetingId));
                  }
                ),
                GoRoute(
                  path: 'expressionsnude/:greetingId',
                  builder: (context, state){
                    final greetingId = state.pathParameters['greetingId']!;
                    return EditExpressionsPage(
                      vnScenarioId: int.parse(greetingId),
                      initialSheet: 2,
                    );
                  }
                ),
              ],
            ),
            GoRoute(
              path: 'vnchat/:chatId',
              builder: (context, state) {
                final chatId = state.pathParameters['chatId']!;
                return VnChatPage(chatId: int.parse(chatId));
              },
            ),
            GoRoute(
              path: 'chats',
              builder: (context, state) {
                final characterId = state.pathParameters['characterId']!;
                return RecentChatsPage(characterId: int.parse(characterId));
              },
              routes: [
                GoRoute(
                  path: 'vn/new',
                  builder: (context, state){
                    final characterId = state.pathParameters['characterId']!;
                    return CreateVnChatPage(characterId: int.parse(characterId));
                  }
                )
              ]
            ),
          ]
        ),
        GoRoute(
          path: 'config',
          builder: (context, state) => const SettingsScreen(),
          routes: [
            GoRoute(
              path: 'api',
              builder: (context, state) => const ApiConfigForm(),
            ),
            GoRoute(
              path: 'presets',
              builder: (context, state) => const PresetsPage(),
            ),
            GoRoute(
              path: 'personas',
              builder: (context, state) => const PersonaConfigPage(),
              routes: [
                GoRoute(
                  path: 'newpersona',
                  builder: (context, state) => const NewPersonaPage(),
                ),
                GoRoute(
                  path: 'edit/:personaId',
                  builder: (context, state){
                    final personaId = state.pathParameters['personaId']!;
                    return EditPersonaPage(characterId: int.parse(personaId));
                  }
                )
              ]
            ),
            GoRoute(
              path: 'markupdemo',
              builder: (context, state) => const ChatScreen(),
            ),
            GoRoute(
              path: 'appsettingdemo',
              builder: (context, state) => const AppsettingsDebug(),
            ),
            GoRoute(
              path: 'teste',
              builder: (context, state) => const HomePage(),
            ),
            GoRoute(
              path: 'tags',
              builder: (context, state) => const TagListPage(),
            ),
            GoRoute(
              path:'grouptest',
              builder: (context, state) => const VnChatGroupExample(),
            )
          ]
        ),
      ],
    ),
  ],
);
}