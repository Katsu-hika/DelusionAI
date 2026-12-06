import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:archive/archive.dart';
import 'package:chatia_proj/core/expression_sheets.dart';
import 'package:chatia_proj/core/locator.dart';
import 'package:chatia_proj/core/snackbar_service.dart';
import 'package:chatia_proj/materials/custom_text_button.dart';
import 'package:chatia_proj/materials/error_page.dart';
import 'package:chatia_proj/models/visual_novel_greeting.dart';
import 'package:chatia_proj/models/vn_message.dart';
import 'package:chatia_proj/repository/alternate_greetings_repository.dart';
import 'package:chatia_proj/repository/appsettings_repository.dart' show AppsettingsRepository;
import 'package:chatia_proj/repository/character_repository.dart';
import 'package:chatia_proj/repository/chat_repository.dart';
import 'package:chatia_proj/repository/message_repository.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:path_provider/path_provider.dart';
import 'package:path/path.dart' as p;

class ListVnGreetingPage extends StatefulWidget {
  final int characterId;
  const ListVnGreetingPage({super.key, required this.characterId});

  @override
  State<ListVnGreetingPage> createState() => _ListVnGreetingPageState();
}

class _ListVnGreetingPageState extends State<ListVnGreetingPage> {
  late Stream<List<VisualNovelScenarioModel>> vnGreetingStream;

  @override
  void initState(){
    vnGreetingStream = locator<AlternateGreetingsRepository>().watchAllVisualNovelGreetingsFromCharacter(widget.characterId);
    super.initState();
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Visual Novel Scenarios"),
      ),
      body: SafeArea(
        child: StreamBuilder(
          stream: vnGreetingStream, 
          builder: (context, snapshot){
            if(snapshot.connectionState == ConnectionState.waiting){
              return const Center(child: CircularProgressIndicator());
            }
            if(snapshot.hasError){
              return ErrorPage(errorException: snapshot.error);
            }

            final vnGreetings = snapshot.data ?? [];
            if(vnGreetings.isEmpty){
              return const Center(child: Text("There is no visual novels created for this character yet."),);
            }
            return ListView.builder(
              itemCount: vnGreetings.length,
              itemBuilder: (context, index){
                return ListTile(
                  onTap: () => confirmNewChat(vnGreetings[index]),
                  title: Text(vnGreetings[index].scenarioSummary == null || vnGreetings[index].scenarioSummary!.isEmpty ? '[Untitled Visual Novel]' : vnGreetings[index].scenarioSummary!, maxLines: 2, overflow: TextOverflow.ellipsis),
                  contentPadding: const EdgeInsets.only(left: 15, right: 5),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      PopupMenuButton<String>(
                        position: PopupMenuPosition.under,
                        icon: const Icon(Icons.more_horiz),
                        itemBuilder: (BuildContext context) => [
                          const PopupMenuItem<String>(
                            value: 'edit script',
                            child: Text("Edit Script"),
                          ),
                          const PopupMenuItem<String>(
                            value: 'edit background',
                            child: Text("Edit Background"),
                          ),
                          const PopupMenuItem<String>(
                            value: 'initial expression sheet',
                            child: Text("Initial Expression Sheet"),
                          ),
                          const PopupMenuItem<String>(
                            value: 'edit cg scenes',
                            child: Text("Edit CG Scenes"),
                          ),
                          const PopupMenuItem<String>(
                            value: 'delete visual novel',
                            child: Text("Delete Visual Novel Scenario", style: TextStyle(color: Colors.red),)
                          )
                        ],
                        onSelected: (String value) async{
                          if(value == 'edit script'){
                            return locator<GoRouter>().go("/characters/${widget.characterId}/visualnovelgreetings/edit/${vnGreetings[index].id!}");
                          }
                          if(value == 'edit background'){
                            return locator<GoRouter>().go("/characters/${widget.characterId}/visualnovelgreetings/background/${vnGreetings[index].id!}");
                          }
                          if(value == 'initial expression sheet'){
                            return _pickInitialExpressionSheet(vnGreetings[index]);
                          }
                          if(value == 'edit cg scenes'){
                            return locator<GoRouter>().go("/characters/${widget.characterId}/visualnovelgreetings/cg/${vnGreetings[index].id!}");
                          }
                          if(value == 'delete visual novel'){
                            return confirmDelete(vnGreetings[index].id!);
                          }
                        },
                      ),
                    ],
                  ),
                );
              });
          }
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          final choice = await _createOrImportOptions();
          if(choice == 'create'){
            locator<GoRouter>().go("/characters/${widget.characterId}/visualnovelgreetings/create");
          }
          else if(choice == 'import'){
            locator<GoRouter>().go("/characters/${widget.characterId}/visualnovelgreetings/import");
          }
        }, child: const Icon(Icons.add)),
    );
  }

  Future<void> _pickInitialExpressionSheet(
    VisualNovelScenarioModel vnScenario,
  ) async {
    final repo = locator<AlternateGreetingsRepository>();
    final List<int> availableSheets =
        await repo.getCharacterExpressionSheets(widget.characterId);
    if (!mounted) return;
    if (availableSheets.isEmpty) {
      SnackbarService.showSnackbar(
        "This character has no expression sheets yet. Add them from the character profile first.",
      );
      return;
    }

    final Set<int> options = <int>{
      ...availableSheets,
      vnScenario.startingExpressionSheet,
    };
    final List<int> sortedOptions = options.toList()..sort();
    final int? selected = await showDialog<int>(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Initial Expression Sheet'),
          content: SizedBox(
            width: double.maxFinite,
            child: ListView(
              shrinkWrap: true,
              children: sortedOptions.map((int sheet) {
                final bool isCurrent =
                    sheet == vnScenario.startingExpressionSheet;
                final bool isAvailable = availableSheets.contains(sheet);
                return ListTile(
                  leading: Icon(
                    isCurrent ? Icons.check_circle : Icons.layers_outlined,
                  ),
                  title: Text(expressionSheetLabel(sheet)),
                  subtitle: isAvailable
                      ? null
                      : const Text('This sheet is no longer uploaded.'),
                  onTap: () => Navigator.pop(context, sheet),
                );
              }).toList(),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Cancel'),
            ),
          ],
        );
      },
    );

    if (!mounted || selected == null) return;
    if (selected == vnScenario.startingExpressionSheet) return;

    try {
      await repo.updateVisualNovel(
        VisualNovelScenarioModel(
          id: vnScenario.id,
          characterId: vnScenario.characterId,
          content: vnScenario.content,
          scenarioSummary: vnScenario.scenarioSummary,
          backgroundImgPath: vnScenario.backgroundImgPath,
          startingExpressionSheet: selected,
        ),
      );
      if (!mounted) return;
      SnackbarService.showSnackbar(
        'Initial expression sheet set to ${expressionSheetLabel(selected)}.',
      );
    } catch (e) {
      SnackbarService.showSnackbar(
        'Could not update the initial expression sheet: $e',
      );
    }
  }

  Future<String?> _createOrImportOptions() async {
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
                  title: const Text('Create Visual Novel Script'),
                  onTap: () {
                    return locator<GoRouter>().pop('create');
                  },
                ),
                ListTile(
                  leading: const Icon(Icons.input),
                  title: const Text('Import Visual Novel Script'),
                  onTap: () {
                    return locator<GoRouter>().pop('import');
                  },
                ),
                ListTile(
                  leading: const Icon(Icons.input),
                  title: const Text("Import Visual Novel Scenario"),
                  onTap: () async {
                    return await importVnScenario();
                  },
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

  void confirmDelete(int vnScenarioId) { //TODO remover todas as expressões salvas no aparelho ao excluir uma VN
    showDialog(
      context: context, builder: (context) {
        return AlertDialog(
          title: const Text('Confirm deletion'),
          content: const Text('Are you sure you want to delete this Visual Novel Scenario? This action cannot be undone.'),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('Cancel'),
            ),
            TextButton(
              onPressed: () async{
                try{
                  await locator<AlternateGreetingsRepository>().deleteVisualNovelGreeting(vnScenarioId);
                  if(context.mounted) Navigator.of(context).pop();
                  return SnackbarService.showSnackbar("Visual Novel removed.");
                } 
                catch (e) {
                  SnackbarService.showSnackbar("An error occurred on deleting the visual novel. $e");
                  debugPrint("ocorreu um erro ao excluir a vn: $e");
                  if(context.mounted) Navigator.of(context).pop();
                }
              },
              style: TextButton.styleFrom(foregroundColor: Theme.of(context).colorScheme.error),
              child: const Text('Delete'),
            ),
          ],
        );
      }
    );
  }

  Future<void> confirmNewChat(VisualNovelScenarioModel vnScenario) async{
    showDialog(
      context: context, builder: (context) {
        return AlertDialog(
          title: const Text('Start Visual Novel'),
          content: const Text('Do you want to start a new chat using this visual novel?'),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('Cancel'),
            ),
            FutureTextButton(
              onPressed: () async{
                final personaId = await locator<AppsettingsRepository>().getDefaultPersona();
                if(personaId == null){
                  if(context.mounted) Navigator.of(context).pop();
                  SnackbarService.showSnackbar("Default persona not found. Go to settings and set a default persona");
                  return;
                }
                final newChatId = await locator<ChatRepository>().createNewVnChat(widget.characterId, personaId, "Unnamed Chat", vnScenario.id!);
                final character = await locator<CharacterRepository>().getCharacter(widget.characterId);
                final persona = await locator<CharacterRepository>().getCharacter(personaId);
                final String formattedMessage = vnScenario.content
                  .replaceAll("<BOT>", character.name)
                  .replaceAll("{{char}}", character.name)
                  .replaceAll("<USER>", persona.name)
                  .replaceAll("{{user}}", persona.name);
    
                await locator<MessageRepository>().sendVnMessage(
                  VnMessage(chatId: newChatId, senderId: widget.characterId, isPersona: false, content: formattedMessage, timestamp: DateTime.now())
                );
                locator<GoRouter>().go('/characters/${widget.characterId}/vnchat/$newChatId');
              },
              child: Text('Confirm', style: TextStyle(color: Theme.of(context).colorScheme.primary)),
            ),
          ],
        );
      }
    );
  }

  Future<dynamic> importVnScenario() async {
    FilePickerResult? result = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['zip'],
      withData: true, // Crucial para plataformas web/mobile pegarem os bytes na memória
    );
    locator<GoRouter>().pop();

    if (result != null && result.files.first.bytes != null) {
      SnackbarService.showPermanentSnackbar("Importing scenario... please wait.");
      Uint8List zipBytes = result.files.first.bytes!;
      
      // Chama a função que destrincha o ZIP
      final archive = ZipDecoder().decodeBytes(zipBytes);

      final tempDir = await getTemporaryDirectory();

      ArchiveFile? backgroundArchiveFile;
      ArchiveFile? greetingArchiveFile;

      //itera cada arquivo
      for(var file in archive){
        final String lowerName = file.name.toLowerCase();
        if (file.isFile && (lowerName == 'background.png' || lowerName == 'background.jpg' || lowerName == 'background.jpeg' || lowerName == 'background.webp')) {
          backgroundArchiveFile = file;
        }
        else if (file.isFile && lowerName.endsWith('.json')) {
          greetingArchiveFile = file;
        }
      }

      if (backgroundArchiveFile == null || greetingArchiveFile == null) {
        SnackbarService.showSnackbar(
          "The scenario package must contain a background image and a JSON greeting.",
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

      //salva permanentemente o banner
      String? bannerPathFinal;
      bannerPathFinal = await savePhotoFile(File(backgroundArquivoFisico.path));

      //vamos adicionar o greeting
      // 1. Extrai os bytes do arquivo
      final List<int> greetingBytes = greetingArchiveFile.content as List<int>;

      // 2. Converte os bytes em String (UTF-8)
      String jsonString = utf8.decode(greetingBytes);

      //salva o nome do greeting
      String greetingScenarioName = p.basenameWithoutExtension(greetingArchiveFile.name);

      final vnGreeting = VisualNovelScenarioModel(
        characterId: widget.characterId,
        content: jsonString,
        scenarioSummary: greetingScenarioName,
        backgroundImgPath: bannerPathFinal,
      );
      //salva no banco
      await locator<AlternateGreetingsRepository>().saveVisualNovelGreeting(vnGreeting);

      // Scenario packages no longer import expressions; expressions belong
      // to the character and are managed from the character profile.
      SnackbarService.showSnackbar("Scenario Imported");
    }

  }

  Future<String> savePhotoFile(File newPhotoFile) async {
    final directory = await getApplicationDocumentsDirectory();
    final String fileName = "${DateTime.now().millisecondsSinceEpoch.toString()}.jpg";
    final pathFinal = p.join(directory.path, fileName);
    //1. Salva a nova imagem
    await newPhotoFile.copy(pathFinal);
    return pathFinal;
  }
}