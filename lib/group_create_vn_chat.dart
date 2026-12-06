import 'dart:convert';

import 'package:chatia_proj/core/locator.dart';
import 'package:chatia_proj/core/snackbar_service.dart';
import 'package:chatia_proj/materials/custom_text_button.dart';
import 'package:chatia_proj/models/character.dart';
import 'package:chatia_proj/models/group_model.dart';
import 'package:chatia_proj/models/group_visual_novel_greeting.dart';
import 'package:chatia_proj/repository/alternate_greetings_repository.dart';
import 'package:chatia_proj/repository/character_repository.dart';
import 'package:chatia_proj/repository/group_repository.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class GroupCreateVnGreetingPage extends StatefulWidget {
  final int groupId;
  const GroupCreateVnGreetingPage({super.key, required this.groupId});

  @override
  State<GroupCreateVnGreetingPage> createState() => _GroupCreateVnGreetingPageState();
}

class _GroupCreateVnGreetingPageState extends State<GroupCreateVnGreetingPage> {
  final List<_GreetingEntry> _entries = [_GreetingEntry()];
  final TextEditingController summaryController = TextEditingController();

  GroupModel? _group;
  List<Character> _characters = [];
  List<int> _availableSheets = const [];
  int _initialExpressionSheet = 1;
  bool _loading = true;
  String? _error;

  @override
  void initState() {
    super.initState();
    _loadGroup();
  }

  Future<void> _loadGroup() async {
    try {
      final group = await locator<GroupRepository>().getGroup(widget.groupId);
      if (group == null) {
        setState(() {
          _loading = false;
          _error = 'Group not found.';
        });
        return;
      }
      final character1 = await locator<CharacterRepository>()
          .getCharacter(group.characterId1);
      final character2 = await locator<CharacterRepository>()
          .getCharacter(group.characterId2);
      final repository = locator<AlternateGreetingsRepository>();
      final expressions1 = await repository.getCharacterExpressions(character1.id!);
      final expressions2 = await repository.getCharacterExpressions(character2.id!);
      final Set<int> sheets = <int>{
        ...expressions1.map((expression) => expression.sheet),
        ...expressions2.map((expression) => expression.sheet),
      };
      final List<int> sortedSheets = sheets.toList()..sort();
      setState(() {
        _group = group;
        _characters = [character1, character2];
        _availableSheets = sortedSheets;
        if (sortedSheets.isNotEmpty &&
            !sortedSheets.contains(_initialExpressionSheet)) {
          _initialExpressionSheet = sortedSheets.first;
        }
        _loading = false;
      });
    } catch (e) {
      setState(() {
        _loading = false;
        _error = e.toString();
      });
    }
  }

  @override
  void dispose() {
    for (final entry in _entries) {
      entry.nameController.dispose();
      entry.textController.dispose();
      entry.emotionController.dispose();
    }
    summaryController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('New Visual Novel Script'),
        actions: [
          FutureTextButton(onPressed: () async{
            processResults(_entries);
          },
          child: const Text("Save"))
        ],
      ),
      body: _buildBody(),
    );
  }

  Widget _buildBody() {
    if (_loading) {
      return const Center(child: CircularProgressIndicator());
    }
    if (_error != null) {
      return Center(child: Text(_error!));
    }

    return Padding(
      padding: const EdgeInsets.all(16),
      child: ListView(
        children: [
          Card(
            margin: const EdgeInsets.only(bottom: 16),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("Visual Novel Title", style: Theme.of(context).textTheme.titleMedium),
                  const SizedBox(height: 8),
                  TextField(
                    controller: summaryController,
                    minLines: 3,
                    maxLines: 6,
                    decoration: const InputDecoration(
                      border: OutlineInputBorder(),
                      hint: Text("Give a title or synopsis of the visual novel in a short sentence."),
                    ),
                  ),
                  const SizedBox(height: 16),
                  const Text("Initial Expression Sheet", style: TextStyle(fontWeight: FontWeight.w600)),
                  const SizedBox(height: 8),
                  InputDecorator(
                    decoration: const InputDecoration(
                      border: OutlineInputBorder(),
                      helperText: "Used when the group chat starts. Each character falls back to its first available sheet if needed.",
                    ),
                    child: DropdownButtonHideUnderline(
                      child: DropdownButton<int>(
                        value: _initialExpressionSheet,
                        isExpanded: true,
                        items: (_availableSheets.isEmpty ? <int>[1] : _availableSheets)
                            .map((int sheet) => DropdownMenuItem<int>(
                                  value: sheet,
                                  child: Text('Expression Sheet $sheet'),
                                ))
                            .toList(),
                        onChanged: (int? value) {
                          if (value == null) return;
                          setState(() {
                            _initialExpressionSheet = value;
                          });
                        },
                      ),
                    ),
                  ),
                ],
              )
            )
          ),
          ..._entries.asMap().entries.map((entry) {
            final index = entry.key;
            final greetingEntry = entry.value;

            return Card(
              margin: const EdgeInsets.only(bottom: 16),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Sentence ${index + 1}',
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    const SizedBox(height: 8),
                    DropdownButtonFormField<String>(
                      initialValue: greetingEntry.nameController.text.isEmpty
                          ? null
                          : greetingEntry.nameController.text,
                      decoration: const InputDecoration(
                        border: OutlineInputBorder(),
                        labelText: 'Character',
                      ),
                      items: [
                        ..._characters.map(
                          (character) => DropdownMenuItem<String>(
                            value: character.name,
                            child: Text(character.name),
                          ),
                        ),
                        const DropdownMenuItem<String>(
                          value: 'None',
                          child: Text('None'),
                        ),
                      ],
                      onChanged: (value) {
                        if (value != null) {
                          setState(() {
                            greetingEntry.nameController.text = value;
                          });
                        }
                      },
                    ),
                    const SizedBox(height: 12),
                    TextField(
                      controller: greetingEntry.textController,
                      minLines: 3,
                      maxLines: 6,
                      decoration: const InputDecoration(
                        border: OutlineInputBorder(),
                        labelText: 'Sentence text',
                        hintText: 'E.g: "Hello, how are you?"'
                      ),
                    ),
                    const SizedBox(height: 12),
                    DropdownButtonFormField<String>(
                      initialValue: greetingEntry.emotionController.text.isEmpty
                          ? null
                          : greetingEntry.emotionController.text,
                      decoration: const InputDecoration(
                        border: OutlineInputBorder(),
                        labelText: 'Expression',
                      ),
                      items: _emotionOptions
                          .map(
                            (emotion) => DropdownMenuItem<String>(
                              value: emotion,
                              child: Text(emotion),
                            ),
                          )
                          .toList(),
                      onChanged: (value) {
                        if (value != null) {
                          setState(() {
                            greetingEntry.emotionController.text = value;
                          });
                        }
                      },
                    ),
                  ],
                ),
              ),
            );
          }),
          FilledButton.icon(
            onPressed: () {
              setState(() {
                _entries.add(_GreetingEntry());
              });
            },
            icon: const Icon(Icons.add),
            label: const Text('Add another sentence'),
          ),
          const SizedBox(height: 10),
          FilledButton.icon(
            onPressed: () {
              setState(() {
                _entries.removeLast();
              });
            },
            icon: const Icon(Icons.remove),
            label: const Text('Remove sentence'),
          ),
        ],
      ),
    );
  }
  
  Future<void> processResults(List<_GreetingEntry> entries) async{
    try{
      //cria o vnmessage
      String jsonString = prepararJsonParaOBanco(entries);
      final vnGreeting = GroupVisualNovelScenarioModel(
        groupId: widget.groupId,
        content: jsonString,
        scenarioSummary: summaryController.text,
        initialExpressionSheet: _initialExpressionSheet,
      );
      //salva no banco
      await locator<AlternateGreetingsRepository>().saveGroupVisualNovelGreeting(vnGreeting);
      SnackbarService.showSnackbar("Scenario created");
      locator<GoRouter>().pop();
    }
    catch(e){
      SnackbarService.showSnackbar(e.toString());
    }
  }

  // Exemplo de função que você chamará no botão "Salvar"
  String prepararJsonParaOBanco(List<_GreetingEntry> entries) {
    // 1. Extrai o texto de cada controller
    List<Map<String, String>> listaDeTextos = [];
    String jsonString = "";
    for(int i = 0; i < entries.length; i++){
      if(entries[i].nameController.text.isEmpty || entries[i].textController.text.isEmpty || entries[i].emotionController.text.isEmpty){
        throw Exception("One or more fields are incomplete.");
      }
      listaDeTextos.add({
        "name": entries[i].nameController.text,
        "text": entries[i].textController.text,
        "expression": entries[i].emotionController.text
      });
    }

    // 2. Cria o mapa na estrutura exata que você precisa
    Map<String, dynamic> estruturaFinal = {
      "vn_sequence": listaDeTextos,
    };

    // 3. Converte tudo para uma String JSON segura
    // O jsonEncode vai automaticamente colocar as barras de escape (\") onde for necessário
    jsonString = jsonEncode(estruturaFinal);

    return jsonString; 
    // Prontinho! Essa String já pode ser enviada direto para o campo TEXT do seu SQLite/Drift
  }
}

class _GreetingEntry {
  _GreetingEntry()
      : nameController = TextEditingController(),
        textController = TextEditingController(),
        emotionController = TextEditingController();

  final TextEditingController nameController;
  final TextEditingController textController;
  final TextEditingController emotionController;
}

const List<String> _emotionOptions = <String>[
  'happy',
  'neutral',
  'sad',
  'surprised',
  'flustered',
  'angry',
  'smug',
  'none',
];