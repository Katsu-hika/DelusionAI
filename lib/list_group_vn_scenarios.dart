import 'dart:io';

import 'package:chatia_proj/core/expression_sheets.dart';
import 'package:chatia_proj/core/locator.dart';
import 'package:chatia_proj/core/snackbar_service.dart';
import 'package:chatia_proj/materials/custom_text_button.dart';
import 'package:chatia_proj/materials/error_page.dart';
import 'package:chatia_proj/models/group_visual_novel_greeting.dart';
import 'package:chatia_proj/models/vn_group_message.dart';
import 'package:chatia_proj/repository/alternate_greetings_repository.dart';
import 'package:chatia_proj/repository/appsettings_repository.dart' show AppsettingsRepository;
import 'package:chatia_proj/repository/character_repository.dart';
import 'package:chatia_proj/repository/chat_repository.dart';
import 'package:chatia_proj/repository/group_repository.dart';
import 'package:chatia_proj/repository/message_repository.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:path_provider/path_provider.dart';
import 'package:path/path.dart' as p;

class GroupListVnGreetingPage extends StatefulWidget {
  final int groupId;
  const GroupListVnGreetingPage({super.key, required this.groupId});

  @override
  State<GroupListVnGreetingPage> createState() => _GroupListVnGreetingPageState();
}

class _GroupListVnGreetingPageState extends State<GroupListVnGreetingPage> {
  late Stream<List<GroupVisualNovelScenarioModel>> vnGreetingStream;

  @override
  void initState(){
    vnGreetingStream = locator<AlternateGreetingsRepository>().watchAllVisualNovelGreetingsFromGroup(widget.groupId);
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
              return const Center(child: Text("There is no visual novels created for this group yet."),);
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
                            value: 'delete visual novel',
                            child: Text("Delete Visual Novel Scenario", style: TextStyle(color: Colors.red),)
                          )
                        ],
                        onSelected: (String value) async{
                          if(value == 'edit script'){
                            return locator<GoRouter>().go("/groups/${widget.groupId}/visualnovelgreetings/edit/${vnGreetings[index].id!}");
                          }
                          if(value == 'edit background'){
                            return locator<GoRouter>().go("/groups/${widget.groupId}/visualnovelgreetings/background/${vnGreetings[index].id!}");
                          }
                          if(value == 'initial expression sheet'){
                            return _pickInitialGroupExpressionSheet(vnGreetings[index]);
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
            locator<GoRouter>().go("/groups/${widget.groupId}/visualnovelgreetings/create");
          }
          else if(choice == 'import'){
            //locator<GoRouter>().go("/groups/${widget.groupId}/visualnovelgreetings/import");
            SnackbarService.showSnackbar("WIP");
          }
        }, child: const Icon(Icons.add)),
    );
  }

  Future<void> _pickInitialGroupExpressionSheet(
    GroupVisualNovelScenarioModel vnScenario,
  ) async {
    final group = await locator<GroupRepository>().getGroup(widget.groupId);
    if (!mounted) return;
    if (group == null) {
      SnackbarService.showSnackbar('Group not found.');
      return;
    }

    final repo = locator<AlternateGreetingsRepository>();
    final expressions1 =
        await repo.getCharacterExpressions(group.characterId1);
    final expressions2 =
        await repo.getCharacterExpressions(group.characterId2);
    if (!mounted) return;

    final Set<int> availableSheets = <int>{
      ...expressions1.map((expression) => expression.sheet),
      ...expressions2.map((expression) => expression.sheet),
    };
    if (availableSheets.isEmpty) {
      SnackbarService.showSnackbar(
        'These characters have no expression sheets yet. Add them from the character profiles first.',
      );
      return;
    }

    final Set<int> options = <int>{
      ...availableSheets,
      vnScenario.initialExpressionSheet,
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
                    sheet == vnScenario.initialExpressionSheet;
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
    if (selected == vnScenario.initialExpressionSheet) return;

    try {
      await repo.updateGroupVisualNovel(
        GroupVisualNovelScenarioModel(
          id: vnScenario.id,
          groupId: vnScenario.groupId,
          content: vnScenario.content,
          scenarioSummary: vnScenario.scenarioSummary,
          backgroundImgPath: vnScenario.backgroundImgPath,
          initialExpressionSheet: selected,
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
                    //return await importVnScenario();
                    locator<GoRouter>().pop();
                    return SnackbarService.showSnackbar("WIP");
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
                  await locator<AlternateGreetingsRepository>().deleteGroupVisualNovelGreeting(vnScenarioId);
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

  Future<void> confirmNewChat(GroupVisualNovelScenarioModel vnScenario) async{
    showDialog(
      context: context, builder: (context) {
        return AlertDialog(
          title: const Text('Start Visual Novel'),
          content: const Text('Do you want to start a new group chat using this visual novel?'),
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
                final newChatId = await locator<ChatRepository>().createNewVnGroupChat(widget.groupId, personaId, "Unnamed Chat", vnScenario.id!);

                final persona = await locator<CharacterRepository>().getCharacter(personaId);
                final String formattedMessage = vnScenario.content
                  .replaceAll("<USER>", persona.name)
                  .replaceAll("{{user}}", persona.name);
    
                await locator<MessageRepository>().sendVnGroupMessage(
                  VnGroupMessage(chatId: newChatId, isPersona: false, content: formattedMessage, timestamp: DateTime.now())
                );
                locator<GoRouter>().go('/groups/${widget.groupId}/vnchat/$newChatId');
              },
              child: Text('Confirm', style: TextStyle(color: Theme.of(context).colorScheme.primary)),
            ),
          ],
        );
      }
    );
  }

  ///TODO refazer o importvnscenario para funcionar em grupo
  /*
  Future<dynamic> importVnScenario() async {
    FilePickerResult? result = await FilePicker.pickFiles(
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

      late ArchiveFile backgroundArchiveFile;
      late ArchiveFile greetingArchiveFile;
      late ArchiveFile expressionsArchiveFile;
      late ArchiveFile expressions18ArchiveFile;

      //itera cada arquivo
      for(var file in archive){
        print(file.name.toLowerCase());
        if ((file.isFile && file.name.toLowerCase() == 'background.png') || (file.isFile && file.name.toLowerCase() == 'background.jpg') || (file.isFile && file.name.toLowerCase() == 'background.jpeg') || (file.isFile && file.name.toLowerCase() == 'background.webp')) {
          backgroundArchiveFile = file;
        }
        else if (file.isFile && file.name.toLowerCase().endsWith('.json')) {
          greetingArchiveFile = file;
        }
        else if(file.isFile && file.name.toLowerCase() == 'expressions.zip'){
          expressionsArchiveFile = file;
        }
        else if(file.isFile && file.name.toLowerCase() == 'expressions +18.zip'){
          expressions18ArchiveFile = file;
        }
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
      final int vnScenarioId = await locator<AlternateGreetingsRepository>().saveVisualNovelGreeting(vnGreeting);

      //agora as expressões
      // 3. Obtém os bytes do ZIP interno E decodifica ele
      final expressionsZipBytes = expressionsArchiveFile.content as List<int>;
      final unzipExpressions = ZipDecoder().decodeBytes(expressionsZipBytes);
      

      // Lista temporária para armazenar os arquivos criados
      List<File?> listaDeArquivos = [null, null, null, null, null, null, null];
      final List<String> expressionNames = ["neutral", "happy", "sad", "angry", "surprised", "flustered", "smug"];
      final List<String> expressionMeanings = [
        "(Calm, standard, attentive)",
        "(Smiling, joyful, amused, grateful)",
        "(Disappointed, grieving, pained, remorseful)",
        "(Annoyed, furious, disgusted, defensive)",
        "(Shocked, wide-eyed, realizing something, curious)",
        "(Embarrassed, nervous, blushing, shy)",
        "(Confident, teasing, prideful, knowing)"
      ];

      // 4. Itera sobre o ZIP filtrando os PNGs (limite máximo de 7)
      for (final file in unzipExpressions) {
        // Verifica se é um arquivo válido e se termina com .png
        if (file.isFile && file.name.toLowerCase().endsWith('.png')) {
          for(int i = 0; i < expressionNames.length; i++){
            if(p.basenameWithoutExtension(file.name).toLowerCase() == expressionNames[i]){
              // Pega os bytes brutos do arquivo extraído
              final List<int> data = file.content as List<int>;
          
              // Define o caminho onde o arquivo será gravado temporariamente
              // p.basename garante que pegamos só o nome do arquivo, ignorando subpastas do ZIP
              final nomeArquivo = p.basename(file.name);
              final caminhoFinal = '${tempDir.path}/$nomeArquivo';
              
              // 5. Cria o arquivo físico no disco e escreve os bytes nele
              File arquivoFisico = File(caminhoFinal);
              await arquivoFisico.writeAsBytes(data);
              
              // Adiciona na nossa lista local
              listaDeArquivos[i] = arquivoFisico;
              //só remove o nome da lista de reacts se for ocupada          
            }
          }
        }
      }
      List<ExpressionModel> expressions = List.empty(growable: true);

      for(int i = 0; i < listaDeArquivos.length; i++){
        if(listaDeArquivos[i]?.path == null || listaDeArquivos[i]?.path == ""){
          continue; //ignora e passa para o próximo
        }
      
        String? fotoPathFinal;

        fotoPathFinal = await savePhotoFile(listaDeArquivos[i]!);
        expressions.add(
          ExpressionModel(
            name: expressionNames[i],
            meaning: expressionMeanings[i],
            vnScenarioId: vnScenarioId,
            expressionImgPath: fotoPathFinal,
            nude: false,
          )
        );
      }
      await locator<AlternateGreetingsRepository>().updateVnExpressionsSimple(vnScenarioId, expressions, false);

      //agora faça a mesma com a expressions +18
      // 3. Obtém os bytes do ZIP interno E decodifica ele
      final expressions18ZipBytes = expressions18ArchiveFile.content as List<int>;
      final unzipExpressions18 = ZipDecoder().decodeBytes(expressions18ZipBytes);
      

      // Lista temporária para armazenar os arquivos criados
      List<File?> listaDeArquivos18 = [null, null, null, null, null, null, null];

      // 4. Itera sobre o ZIP filtrando os PNGs (limite máximo de 7)
      for (final file18 in unzipExpressions18) {
        // Verifica se é um arquivo válido e se termina com .png
        if (file18.isFile && file18.name.toLowerCase().endsWith('.png')) {
          for(int i = 0; i < expressionNames.length; i++){
            if(p.basenameWithoutExtension(file18.name).toLowerCase() == expressionNames[i]){
              // Pega os bytes brutos do arquivo extraído
              final List<int> data18 = file18.content as List<int>;
          
              // Define o caminho onde o arquivo será gravado temporariamente
              // p.basename garante que pegamos só o nome do arquivo, ignorando subpastas do ZIP
              final nomeArquivo18 = p.basename(file18.name);
              final caminhoFinal18 = '${tempDir.path}/$nomeArquivo18';
              
              // 5. Cria o arquivo físico no disco e escreve os bytes nele
              File arquivoFisico18 = File(caminhoFinal18);
              await arquivoFisico18.writeAsBytes(data18);
              
              // Adiciona na nossa lista local
              listaDeArquivos18[i] = arquivoFisico18;
              //só remove o nome da lista de reacts se for ocupada          
            }
          }
        }
      }
      List<ExpressionModel> expressions18 = List.empty(growable: true);

      for(int i = 0; i < listaDeArquivos18.length; i++){
        if(listaDeArquivos18[i]?.path == null || listaDeArquivos18[i]?.path == ""){
          continue; //ignora e passa para o próximo
        }
      
        String? fotoPathFinal;

        fotoPathFinal = await savePhotoFile(listaDeArquivos18[i]!);
        expressions18.add(
          ExpressionModel(
            name: expressionNames[i],
            meaning: expressionMeanings[i],
            vnScenarioId: vnScenarioId,
            expressionImgPath: fotoPathFinal,
            nude: true,
          )
        );
      }
      await locator<AlternateGreetingsRepository>().updateVnExpressionsSimple(vnScenarioId, expressions18, true);
      SnackbarService.showSnackbar("Scenario Imported");
    }

  }*/

  Future<String> savePhotoFile(File newPhotoFile) async {
    final directory = await getApplicationDocumentsDirectory();
    final String fileName = "${DateTime.now().millisecondsSinceEpoch.toString()}.jpg";
    final pathFinal = p.join(directory.path, fileName);
    //1. Salva a nova imagem
    await newPhotoFile.copy(pathFinal);
    return pathFinal;
  }
}
