import 'dart:convert';

import 'package:chatia_proj/core/locator.dart';
import 'package:chatia_proj/core/snackbar_service.dart';
import 'package:chatia_proj/materials/custom_text_button.dart';
import 'package:chatia_proj/materials/future_icon_button.dart';
import 'package:chatia_proj/models/visual_novel_greeting.dart';
import 'package:chatia_proj/repository/alternate_greetings_repository.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class ImportVnGreeting extends StatefulWidget {
  final int characterId;
  const ImportVnGreeting({super.key, required this.characterId});
  @override
  State<ImportVnGreeting> createState() => _ImportVnGreetingState();
}

class SequenceItem {
  final String text;
  final String expression;

  SequenceItem({
    required this.text,
    required this.expression,
  });

  // Construtor "factory" para transformar o mapa do JSON em um objeto Dart
  factory SequenceItem.fromJson(Map<String, dynamic> json) {
    return SequenceItem(
      text: json['text'] as String? ?? '', // Fallback para string vazia se for nulo
      expression: json['expression'] as String? ?? '',
    );
  }
}

class _ImportVnGreetingState extends State<ImportVnGreeting> {
  final ValueNotifier<List<SequenceItem>> _entries = ValueNotifier([]);
  final TextEditingController summaryController = TextEditingController();

  @override
  void dispose() {
    summaryController.dispose();
    _entries.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Import Visual Novel Script"),
        centerTitle: true,
        actions: [
          FutureTextButton(onPressed: () async{
            processResults(_entries.value);
          },
          child: const Text("Save"))
        ],
      ),
      body: Padding(
          padding: const EdgeInsetsGeometry.all(15),
          child: ValueListenableBuilder(
            valueListenable: _entries, 
            builder:(context, entries, child) {
              if(entries.isEmpty){
                return Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.max,
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    spacing: 15,
                    children: [
                      FutureIconButton(
                        onPressed: _pickAndRead,
                        icon: const Icon(Icons.upload, size: 100,)
                      ),
                      const Text(
                        'Upload your Visual Novel Script from a JSON.',
                        textAlign: TextAlign.center,
                        style: TextStyle(height: 1.5, fontSize: 16),
                      ),
                    ]
                  )
                );
              }
              else{
                return ListView(
                  children: [
                    Card(
                      margin: const EdgeInsets.only(bottom: 16),
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text("Scenario Summary", style: Theme.of(context).textTheme.titleMedium),
                            const SizedBox(height: 8),
                            TextField(
                              controller: summaryController,
                              minLines: 3,
                              maxLines: 6,
                              decoration: const InputDecoration(
                                border: OutlineInputBorder(),
                                hintText: "Give a summary about the scenario and context of the interaction"
                              ),
                            ),
                          ],
                        )
                      )
                    ),
                    ...entries.asMap().entries.map((entry) {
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
                                controller: TextEditingController(text: greetingEntry.text),
                                readOnly: true,
                                minLines: 3,
                                maxLines: 6,
                                decoration: const InputDecoration(
                                  border: OutlineInputBorder(),
                                  labelText: 'Sentence text',
                                ),
                              ),
                              const SizedBox(height: 12),
                              TextField(
                                controller: TextEditingController(text: greetingEntry.expression),
                                readOnly: true,
                                maxLines: 1,
                                decoration: const InputDecoration(
                                  border: OutlineInputBorder(),
                                  labelText: 'Expression',
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    }),
                    FilledButton.icon(
                      onPressed: () => _entries.value = [],
                      icon: const Icon(Icons.remove),
                      label: const Text('Clear'),
                    ),
                  ],
                );
              }
            }
          ),
        )
      );
  }

  Future<void> _pickAndRead() async {
    try{
      final result = await FilePicker.platform.pickFiles(
        type: FileType.custom,
        allowedExtensions: ['json'],
        withData: true, // loads bytes directly (works on all platforms)
      );

      if (result == null || result.files.isEmpty) return;

      final fileBytes = result.files.first.bytes!;
      String jsonStringPuro = utf8.decode(fileBytes);
      
      _entries.value = processarJsonSequence(jsonStringPuro);
    }
    catch(e){
      return SnackbarService.showSnackbar("fodeu");
    }
  }

  
  List<SequenceItem> processarJsonSequence(String jsonRaw) {
    try {
      // 1. Transforma a String crua em um Map/Objeto Dart
      final Map<String, dynamic> jsonMap = jsonDecode(jsonRaw);

      // 2. Acessa a array 'vn_sequence'
      // Se o campo não existir, usamos uma lista vazia como padrão
      final List<dynamic> sequenceList = jsonMap['vn_sequence'] as List<dynamic>? ?? [];

      // 3. Mapeia cada item da lista para o nosso modelo SequenceItem
      final List<SequenceItem> listaDeObjetos = sequenceList.map((item) {
        return SequenceItem.fromJson(item as Map<String, dynamic>);
      }).toList();

      return listaDeObjetos;

    } catch (e) {
      print('Erro ao processar o JSON: $e');
      return []; // Retorna lista vazia em caso de erro estrutural
    }
  }

  Future<void> processResults(List<SequenceItem> entries) async{
    //cria o vnmessage
    String jsonString = prepararJsonParaOBanco(entries);
    try{
      final vnGreeting = VisualNovelScenarioModel(
        characterId: widget.characterId,
        content: jsonString,
        scenarioSummary: summaryController.text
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
  String prepararJsonParaOBanco(List<SequenceItem> entries) {
    // 1. Extrai o texto de cada controller
    List<Map<String, String>> listaDeTextos = [];
    String jsonString = "";
    for(int i = 0; i < entries.length; i++){
      listaDeTextos.add({"text": entries[i].text, "expression": entries[i].expression});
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