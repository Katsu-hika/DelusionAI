import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:archive/archive.dart';
import 'package:chatia_proj/core/card_converter.dart';
import 'package:chatia_proj/core/expression_sheet_import.dart';
import 'package:chatia_proj/core/expression_sheets.dart';
import 'package:chatia_proj/core/locator.dart';
import 'package:chatia_proj/core/snackbar_service.dart';
import 'package:chatia_proj/materials/error_page.dart';
import 'package:chatia_proj/materials/group_tile.dart';
import 'package:chatia_proj/models/character.dart';
import 'package:chatia_proj/models/expression.dart';
import 'package:chatia_proj/models/group_model.dart';
import 'package:chatia_proj/models/visual_novel_greeting.dart';
import 'package:chatia_proj/repository/alternate_greetings_repository.dart';
import 'package:chatia_proj/repository/character_repository.dart';
import 'package:chatia_proj/repository/group_repository.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:chatia_proj/materials/character_tile.dart';
import 'package:go_router/go_router.dart';
import 'package:path_provider/path_provider.dart';
import 'package:path/path.dart' as p;

class _GroupWithCharacters {
  final GroupModel group;
  final Character character1;
  final Character character2;

  const _GroupWithCharacters({
    required this.group,
    required this.character1,
    required this.character2,
  });
}

class CharactersPage extends StatefulWidget {
  const CharactersPage({super.key});

  @override
  State<CharactersPage> createState() => _CharactersPageState();
}

class _CharactersPageState extends State<CharactersPage>
    with SingleTickerProviderStateMixin {
  late final TabController _tabController;
  late Stream<List<Character>> _charactersStream;
  late Stream<List<_GroupWithCharacters>> _groupsStream;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
    _charactersStream = locator<CharacterRepository>().watchAllCharacters();
    _groupsStream = locator<GroupRepository>().watchAllGroups().asyncMap(
      (groups) async {
        final loaded = <_GroupWithCharacters>[];
        for (final group in groups) {
          final character1 = await locator<CharacterRepository>().getCharacter(group.characterId1);
          final character2 = await locator<CharacterRepository>().getCharacter(group.characterId2);
          loaded.add(_GroupWithCharacters(
            group: group,
            character1: character1,
            character2: character2,
          ));
        }
        return loaded;
      },
    );
    _tabController.addListener(() {
      if (!mounted) return;
      setState(() {});
    });
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('DelusionAI'),
        bottom: TabBar(
          controller: _tabController,
          tabs: const [
            Tab(text: 'Characters'),
            Tab(text: 'Groups'),
          ],
        ),
        actions: [
          IconButton(onPressed: () => context.go('/config'), icon: const Icon(Icons.settings)),
        ],
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          _buildCharactersTab(),
          _buildGroupsTab(),
        ],
      ),
      floatingActionButton: _tabController.index == 0
          ? FloatingActionButton(
              child: const Icon(Icons.add),
              onPressed: () async {
                final choice = await createOrImportOptions();
                if (choice == 'create') {
                  return locator<GoRouter>().go('/newcharacter');
                }
                if (choice == 'import') {
                  return locator<GoRouter>().go('/importcharacter');
                }
              },
            )
          : FloatingActionButton(
              onPressed: () => context.go('/groups/create'),
              child: const Icon(Icons.group_add),
            ),
    );
  }

  Widget _buildCharactersTab() {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(10),
        child: StreamBuilder<List<Character>>(
          stream: _charactersStream,
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const Center(child: CircularProgressIndicator());
            }
            if (snapshot.hasError) {
              return ErrorPage(errorException: snapshot.error);
            }

            final lista = (snapshot.data ?? []).toList()
              ..sort((a, b) {
                final aName = a.name.toLowerCase();
                final bName = b.name.toLowerCase();
                return aName.compareTo(bName);
              });

            if (lista.isEmpty) {
              return const Center(child: Text('No characters created.'));
            }

            return ListView.builder(
              itemCount: lista.length,
              itemBuilder: (context, index) {
                final character = lista[index];
                return Padding(
                  padding: const EdgeInsets.symmetric(vertical: 7),
                  child: CharacterTile(
                    character: character,
                    onTap: () => context.go('/characters/${character.id}'),
                  ),
                );
              },
            );
          },
        ),
      ),
    );
  }

  Widget _buildGroupsTab() {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(10),
        child: StreamBuilder<List<_GroupWithCharacters>>(
          stream: _groupsStream,
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const Center(child: CircularProgressIndicator());
            }
            if (snapshot.hasError) {
              return ErrorPage(errorException: snapshot.error);
            }

            final groups = snapshot.data ?? [];
            if (groups.isEmpty) {
              return const Center(child: Text('No group chats created.'));
            }

            return ListView.builder(
              itemCount: groups.length,
              itemBuilder: (context, index) {
                final group = groups[index];
                return Padding(
                  padding: const EdgeInsets.symmetric(vertical: 7),
                  child: GroupTile(
                    character1: group.character1,
                    character2: group.character2,
                    onTap: () => context.go('/groups/${group.group.id}'),
                  ),
                );
              },
            );
          },
        ),
      ),
    );
  }
  
  Future<String?> createOrImportOptions() async {
    final String? choice = await showModalBottomSheet<String?>(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (BuildContext context){
        return SafeArea(
          child: Padding(
            padding: const EdgeInsetsGeometry.symmetric(horizontal: 10, vertical: 20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                ListTile(
                  leading: const Icon(Icons.add),
                  title: const Text('Create Character'),
                  onTap: () {
                    return locator<GoRouter>().pop('create');
                  },
                ),
                ListTile(
                  leading: const Icon(Icons.input),
                  title: const Text('Import Character'),
                  onTap: () async {
                    return await importAll();
                  },
                ),
                ListTile(
                  leading: const Icon(Icons.input),
                  title: const Text("Convert Silly Tavern Character"),
                  onTap: () async {
                    return await importCharacter();
                  }
                ),
                const SizedBox(height: 10,)
              ]
            ),
          ),
        );
      }
    );
    return choice;
  }

  Future<void> importCharacter() async{
    print("iniciando");
    try{
      print("esperando resultado");
      final result = await FilePicker.platform.pickFiles(
        type: FileType.any,
        withData: true, // loads bytes directly (works on all platforms)
      );
      print("resultado pego");
      if (result == null || result.files.isEmpty) {
        locator<GoRouter>().pop();
        return;
      } 

      final fileBytes = result.files.first.bytes;
      print("pegou filebytes $fileBytes");
      if (fileBytes == null) {
        print("fileBytes is null");
        // Fallback for desktop where bytes may not be loaded
        final path = result.files.first.path;
        if (path == null){
          locator<GoRouter>().pop();
          return;
        }
        final bytes = await File(path).readAsBytes();
        _process(bytes, result.files.first.path);
        return;
      }
      _process(fileBytes, result.files.first.path);
    }
    catch(e) {
      locator<GoRouter>().pop();
      return SnackbarService.showSnackbar(e.toString());
    }
  }
  Future<void> _process(dynamic bytes, String? path) async{
    final card = CharacterCardReader.readFromPngBytes(bytes);
    final character = Character(
      name: card.name,
      description: card.description,
      isPersona: card.isPersona,
      exampleDialogue: card.exampleDialogue,
      photoPath: path,
    );
    //pega a foto de perfil
    String? fotoPathFinal;
    //a photopath que está no character atualmente é do cache e será deletado em breve, iremos salvar ele na data do aplicativo
    if (character.photoPath != null) {
      fotoPathFinal = await savePhotoFile(File(character.photoPath!));
    }
    //pega todos os campos
    final Character newCharacter = Character(
      name: character.name,
      description: character.description!.isEmpty ? null : character.description,
      exampleDialogue: character.exampleDialogue!.isEmpty ? null : character.exampleDialogue,
      isPersona: false,
      photoPath: fotoPathFinal,
    );
    await locator<CharacterRepository>().saveCharacter(newCharacter);
    locator<GoRouter>().pop();
    return SnackbarService.showSnackbar("Character imported");
  }

  Future<String> savePhotoFile(File newPhotoFile) async {
    final directory = await getApplicationDocumentsDirectory();
    final String fileName = "${DateTime.now().millisecondsSinceEpoch.toString()}.jpg";
    final pathFinal = p.join(directory.path, fileName);
    //1. Salva a nova imagem
    await newPhotoFile.copy(pathFinal);
    return pathFinal;
  }

  Future<void> importAll() async{
    FilePickerResult? result = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['zip'],
      withData: true, // Crucial para plataformas web/mobile pegarem os bytes na memória
    );
    locator<GoRouter>().pop();

    if (result != null && result.files.first.bytes != null) {
      SnackbarService.showPermanentSnackbar("Importing character... please wait.");
      Uint8List zipBytes = result.files.first.bytes!;
      
      // Chama a função que destrincha o ZIP
      final archive = ZipDecoder().decodeBytes(zipBytes);

      final tempDir = await getTemporaryDirectory();

      ArchiveFile? characterArchiveFile;
      ArchiveFile? backgroundArchiveFile;
      ArchiveFile? greetingArchiveFile;
      final Map<int, ArchiveFile> expressionArchives = <int, ArchiveFile>{};

      //itera cada arquivo
      for(var file in archive){
        final String lowerName = file.name.toLowerCase();
        //character.png adiciona no banco
        if (file.isFile && lowerName == "character.png") {
          characterArchiveFile = file;
        }
        else if (file.isFile && (lowerName == 'background.png' || lowerName == 'background.jpg' || lowerName == 'background.jpeg' || lowerName == 'background.webp')) {
          backgroundArchiveFile = file;
        }
        else if (file.isFile && lowerName == 'greeting.json') {
          greetingArchiveFile = file;
        }
        else if (file.isFile && lowerName.endsWith('.zip')) {
          final int? sheet = expressionSheetFromZipFileName(file.name);
          if (sheet != null) {
            expressionArchives[sheet] = file;
          }
        }
      }

      if (characterArchiveFile == null ||
          backgroundArchiveFile == null ||
          greetingArchiveFile == null) {
        SnackbarService.showSnackbar(
          "The character package is missing character.png, a background image or greeting.json.",
        );
        return;
      }
      //começando pela background
      final List<int> backgroundData = backgroundArchiveFile.content as List<int>;
      final backgroundNomeArquivo = p.basename(backgroundArchiveFile.name);
      final backgroundCaminhoFinal = '${tempDir.path}/$backgroundNomeArquivo';

      //Cria o arquivo físico no disco e escreve os bytes nela
      File backgroundArquivoFisico = File(backgroundCaminhoFinal);
      await backgroundArquivoFisico.writeAsBytes(backgroundData);

      //Agora vai para personagem
      final List<int> characterData = characterArchiveFile.content as List<int>;
      final characterNomeArquivo = p.basename(characterArchiveFile.name);
      final characterCaminhoFinal = '${tempDir.path}/$characterNomeArquivo';

      // 5. Cria o arquivo físico no disco e escreve os bytes nele
      File characterArquivoFisico = File(characterCaminhoFinal);
      await characterArquivoFisico.writeAsBytes(characterData);

      final characterBytes = await characterArquivoFisico.readAsBytes();
      final card = CharacterCardReader.readFromPngBytes(characterBytes);

      //pega a foto de perfil e salva permanentemente
      String? fotoPathFinal;
      //a photopath que está no character atualmente é do cache e será deletado em breve, iremos salvar ele na data do aplicativo
      fotoPathFinal = await savePhotoFile(File(characterArquivoFisico.path));
      //faça o mesmo com a background
      String? bannerPathFinal;
      bannerPathFinal = await savePhotoFile(File(backgroundArquivoFisico.path));
      //copia o personagem do card com photopath e bannerpath modificados
      final Character newCharacter = Character(
        name: card.name,
        description: card.description!.isEmpty ? null : card.description,
        exampleDialogue: card.exampleDialogue!.isEmpty ? null : card.exampleDialogue,
        isPersona: false,
        photoPath: fotoPathFinal,
      );
      //id do personagem salvo no banco
      final characterId = await locator<CharacterRepository>().saveCharacter(newCharacter);

      //vamos adicionar o greeting
      // 1. Extrai os bytes do arquivo
      final List<int> greetingBytes = greetingArchiveFile.content as List<int>;

      // 2. Converte os bytes em String (UTF-8)
      String jsonString = utf8.decode(greetingBytes);

      print(jsonString); // Agora você tem o texto exato do JSON

      final List<int> importedSheets = expressionArchives.keys.toList()..sort();
      final vnGreeting = VisualNovelScenarioModel(
        characterId: characterId,
        content: jsonString,
        scenarioSummary: "Greeting #1",
        backgroundImgPath: bannerPathFinal,
        startingExpressionSheet: importedSheets.isEmpty ? 1 : importedSheets.first,
      );
      //salva no banco
      await locator<AlternateGreetingsRepository>().saveVisualNovelGreeting(vnGreeting);

      // As express?es agora pertencem ao personagem. Pacotes antigos
      // (expressions.zip / expressions +18.zip) continuam sendo sheet 1 e 2.
      final List<MapEntry<int, ArchiveFile>> sheetEntries =
          expressionArchives.entries.toList()
            ..sort((a, b) => a.key.compareTo(b.key));
      for (final MapEntry<int, ArchiveFile> entry in sheetEntries) {
        final List<File?> files = await extractExpressionSheetFiles(
          zipBytes: entry.value.content as List<int>,
          tempDir: tempDir,
          sheet: entry.key,
        );
        final List<ExpressionModel> expressions = await buildExpressionModels(
          files: files,
          characterId: characterId,
          sheet: entry.key,
        );
        if (expressions.isEmpty) {
          continue;
        }
        await locator<AlternateGreetingsRepository>()
            .updateCharacterExpressionSheet(characterId, expressions, entry.key);
      }
      SnackbarService.showSnackbar("Character Imported");
    }
  }

  void listarConteudoZip(Uint8List zipBytes) {
    // 1. Decodifica os bytes do arquivo ZIP
    final archive = ZipDecoder().decodeBytes(zipBytes);

    print('--- Conteúdo do Arquivo ZIP ---');

    // 2. Itera por todos os arquivos e pastas dentro do arquivo
    for (final file in archive) {
      final nomeItem = file.name;

      if (file.isFile) {
        print('📄 Arquivo: $nomeItem (Tamanho: ${file.size} bytes)');
      } else {
        // No formato ZIP, diretórios geralmente terminam com '/'
        print('📁 Diretório: $nomeItem');
      }
    }
    
    print('--------------------------------');
  }
}

