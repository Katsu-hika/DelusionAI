import 'package:chatia_proj/core/locator.dart';
import 'package:chatia_proj/core/snackbar_service.dart';
import 'package:chatia_proj/materials/character_tile.dart';
import 'package:chatia_proj/materials/error_page.dart';
import 'package:chatia_proj/models/character.dart';
import 'package:chatia_proj/models/group_model.dart';
import 'package:chatia_proj/repository/character_repository.dart';
import 'package:chatia_proj/repository/group_repository.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class CreateGroupChatPage extends StatefulWidget {
  const CreateGroupChatPage({super.key});

  @override
  State<CreateGroupChatPage> createState() => _CreateGroupChatPageState();
}

class _CreateGroupChatPageState extends State<CreateGroupChatPage> {
  static const int maxCharacters = 2;

  late Stream<List<Character>> _charactersStream;
  final Set<Character> _selectedCharacters = {};

  @override
  void initState() {
    super.initState();
    _charactersStream = locator<CharacterRepository>().watchAllCharacters();
  }

  void _toggleCharacter(Character character) {
    setState(() {
      if (_selectedCharacters.contains(character)) {
        _selectedCharacters.remove(character);
      } else if (_selectedCharacters.length < maxCharacters) {
        _selectedCharacters.add(character);
      } else {
        SnackbarService.showSnackbar(
          'You can only select $maxCharacters characters for a group chat.',
        );
      }
    });
  }

  void _onCreatePressed() {
    final characters = _selectedCharacters.toList();
    if (characters.length != maxCharacters) {
      return;
    }
    final id1 = characters[0].id;
    final id2 = characters[1].id;
    if (id1 != null && id2 != null) {
      _createGroupChat(id1, id2);
    }
  }

  Future<void> _createGroupChat(int characterId1, int characterId2) async {
    final group = GroupModel(
      characterId1: characterId1,
      characterId2: characterId2,
    );
    try {
      int groupId = await locator<GroupRepository>().addGroup(group);
      SnackbarService.showSnackbar('Group created.');
      return locator<GoRouter>().go("/groups/$groupId");
    } catch (e) {
      SnackbarService.showSnackbar(e.toString());
    }
  }

  @override
  Widget build(BuildContext context) {
    final canCreate = _selectedCharacters.length == maxCharacters;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Create Group'),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsetsGeometry.all(10),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                'Select $maxCharacters characters to create a group',
                style: Theme.of(context).textTheme.titleMedium,
              ),
              const SizedBox(height: 5),
              Text(
                'Selected: ${_selectedCharacters.length}/$maxCharacters',
                style: Theme.of(context).textTheme.bodyMedium,
              ),
              const SizedBox(height: 10),
              Expanded(
                child: StreamBuilder<List<Character>>(
                  stream: _charactersStream,
                  builder: (context, snapshot) {
                    if (snapshot.connectionState == ConnectionState.waiting) {
                      return const Center(child: CircularProgressIndicator());
                    }
                    if (snapshot.hasError) {
                      return ErrorPage(errorException: snapshot.error);
                    }

                    final characters = (snapshot.data ?? []).toList()
                      ..sort((a, b) {
                        final aName = a.name.toLowerCase();
                        final bName = b.name.toLowerCase();
                        return aName.compareTo(bName);
                      });

                    if (characters.isEmpty) {
                      return const Center(
                        child: Text('No characters available to create a group.'),
                      );
                    }

                    return ListView.builder(
                      itemCount: characters.length,
                      itemBuilder: (context, index) {
                        final character = characters[index];
                        final isSelected = _selectedCharacters.contains(character);

                        return Padding(
                          padding: const EdgeInsets.symmetric(vertical: 7),
                          child: CharacterTile(
                            character: character,
                            onTap: () => _toggleCharacter(character),
                            additionalChild: IgnorePointer(
                              child: Checkbox(
                                value: isSelected,
                                onChanged: (_) {},
                              ),
                            ),
                          ),
                        );
                      },
                    );
                  },
                ),
              ),
              const SizedBox(height: 10),
              ElevatedButton(
                onPressed: canCreate ? _onCreatePressed : null,
                child: const Text('Create Group'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}