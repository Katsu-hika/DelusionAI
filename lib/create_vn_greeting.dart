import 'dart:convert';

import 'package:chatia_proj/core/locator.dart';
import 'package:chatia_proj/core/snackbar_service.dart';
import 'package:chatia_proj/materials/custom_text_button.dart';
import 'package:chatia_proj/models/visual_novel_greeting.dart';
import 'package:chatia_proj/repository/alternate_greetings_repository.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class CreateVnGreetingPage extends StatefulWidget {
  final int characterId;
  const CreateVnGreetingPage({super.key, required this.characterId});

  @override
  State<CreateVnGreetingPage> createState() => _CreateVnGreetingPageState();
}

class _CreateVnGreetingPageState extends State<CreateVnGreetingPage> {
  final List<_GreetingEntry> _entries = [_GreetingEntry()];
  final TextEditingController summaryController = TextEditingController();
  List<int> _availableSheets = const [];
  int _startingSheet = 1;

  @override
  void initState() {
    super.initState();
    _loadSheetOptions();
  }

  Future<void> _loadSheetOptions() async {
    final List<int> sheets = await locator<AlternateGreetingsRepository>()
        .getCharacterExpressionSheets(widget.characterId);
    if (!mounted) return;
    setState(() {
      _availableSheets = sheets;
      if (sheets.isNotEmpty && !sheets.contains(_startingSheet)) {
        _startingSheet = sheets.first;
      }
    });
  }

  List<int> get _sheetOptions {
    final Set<int> values = <int>{..._availableSheets, _startingSheet};
    if (values.isEmpty) values.add(1);
    final List<int> sorted = values.toList()..sort();
    return sorted;
  }

  @override
  void dispose() {
    for (final entry in _entries) {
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
      body: Padding(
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
                    const Text("Starting Expression Sheet", style: TextStyle(fontWeight: FontWeight.w600)),
                    const SizedBox(height: 8),
                    InputDecorator(
                      decoration: const InputDecoration(
                        border: OutlineInputBorder(),
                        helperText: "The chat will start with this expression sheet. You can change it later in the chat drawer.",
                      ),
                      child: DropdownButtonHideUnderline(
                        child: DropdownButton<int>(
                          value: _startingSheet,
                          isExpanded: true,
                          items: _sheetOptions.map((int sheet) {
                            return DropdownMenuItem<int>(
                              value: sheet,
                              child: Text('Expression Sheet $sheet'),
                            );
                          }).toList(),
                          onChanged: (int? value) {
                            if (value == null) return;
                            setState(() {
                              _startingSheet = value;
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
      ),
    );
  }
  
  Future<void> processResults(List<_GreetingEntry> entries) async{
    try{
      //cria o vnmessage
      String jsonString = prepararJsonParaOBanco(entries);
      final vnGreeting = VisualNovelScenarioModel(
        characterId: widget.characterId,
        content: jsonString,
        scenarioSummary: summaryController.text,
        startingExpressionSheet: _startingSheet,
      );
      //salva no banco
      await locator<AlternateGreetingsRepository>().saveVisualNovelGreeting(vnGreeting);
      SnackbarService.showSnackbar("Visual Novel script created");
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
      if(entries[i].textController.text.isEmpty || entries[i].emotionController.text.isEmpty){
        throw Exception("One or more fields are incomplete.");
      }
      listaDeTextos.add({"text": entries[i].textController.text, "expression": entries[i].emotionController.text});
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
      : textController = TextEditingController(),
        emotionController = TextEditingController();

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
