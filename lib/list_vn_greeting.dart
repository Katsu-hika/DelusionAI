import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:archive/archive.dart';
import 'package:chatia_proj/core/locator.dart';
import 'package:chatia_proj/core/snackbar_service.dart';
import 'package:chatia_proj/materials/custom_text_button.dart';
import 'package:chatia_proj/materials/error_page.dart';
import 'package:chatia_proj/materials/future_icon_button.dart';
import 'package:chatia_proj/models/expression.dart';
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
                            value: 'edit expressions',
                            child: Text("Edit Character Expressions"),
                          ),
                          const PopupMenuItem<String>(
                            value: 'edit expressions nude',
                            child: Text("Edit Character Expressions NSFW"),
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
                          if(value == 'edit expressions'){
                            return locator<GoRouter>().go("/characters/${widget.characterId}/visualnovelgreetings/expressions/${vnGreetings[index].id!}");
                          }
                          if(value == 'edit expressions nude'){
                            return locator<GoRouter>().go("/characters/${widget.characterId}/visualnovelgreetings/expressionsnude/${vnGreetings[index].id!}");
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