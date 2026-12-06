import 'dart:io';
import 'dart:ui';

import 'package:chatia_proj/core/constants.dart';
import 'package:chatia_proj/core/locator.dart';
import 'package:chatia_proj/core/snackbar_service.dart';
import 'package:chatia_proj/materials/custom_text_button.dart';
import 'package:chatia_proj/materials/error_page.dart';
import 'package:chatia_proj/materials/future_button.dart';
import 'package:chatia_proj/materials/future_icon_button.dart';
import 'package:chatia_proj/models/expression.dart';
import 'package:chatia_proj/repository/alternate_greetings_repository.dart';
import 'package:chatia_proj/repository/character_repository.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:path_provider/path_provider.dart';
import 'package:path/path.dart' as p;
import 'dart:typed_data';
import 'package:archive/archive.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/foundation.dart';

class EditExpressionsPage2 extends StatefulWidget {
  final int vnScenarioId;
  const EditExpressionsPage2({required this.vnScenarioId, super.key});

  @override
  State<EditExpressionsPage2> createState() => _EditExpressionsPage2State();
}

class _EditExpressionsPage2State extends State<EditExpressionsPage2> {
  final ValueNotifier<List<File?>> _expressionImg = ValueNotifier([]);
  late Future<List<ExpressionModel>> futureExpressions;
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
  bool isExpressionsLoaded = false;
  bool hasExpressions = false;


  @override
  void initState() {
    super.initState();
    futureExpressions = locator<AlternateGreetingsRepository>().getExpressions(widget.vnScenarioId);
  }

  @override
  void dispose(){
    super.dispose();
    _expressionImg.dispose();
  }

  //0 - neutral
  //1 - happy
  //2 - sad
  //3 - angry
  //4 -surprised
  //5- flustered
  //6 - smug

  void atualizarLista(int index, File? newValue){
    List<File?> novaLista = [..._expressionImg.value];
    novaLista[index] = newValue;
    _expressionImg.value = novaLista; 
  }

  void _loadExpressions(List<ExpressionModel> expressions) {
    List<File?> novaLista = [null, null, null, null, null, null, null];
    if(expressions.isNotEmpty){
      for(int i = 0; i < expressions.length; i++){
        for(int j = 0; j < expressionNames.length; j++){
          if(expressions[i].name == expressionNames[j] && expressions[i].nude == true){
            hasExpressions = true;
            novaLista[j] = File(expressions[i].expressionImgPath);
          }
        }
      }
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if(hasExpressions){
          _expressionImg.value = novaLista;
        }
      });
    }
    isExpressionsLoaded = true;
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      child: Scaffold(
        // Botão para voltar do appbar cancela automaticamente a imagem não salva, pois destrói o estado. Sem preocupação.
        appBar: AppBar(
          backgroundColor: Theme.of(context).colorScheme.surface.withValues(alpha: 0.3),
          flexibleSpace: ClipRect(
            child: BackdropFilter(
              filter: ImageFilter.blur(sigmaX: 15, sigmaY: 15), // Desfoca a lista atrás dela
              child: Container(color: Colors.transparent),
            ),
          ),
          title: const Text("Edit Expressions NSFW"),
          centerTitle: true,
          elevation: 0,
          actions: [
            ValueListenableBuilder(
              valueListenable: _expressionImg, 
              builder:(context, expressionList, child) {
                return FutureTextButton(
                  onPressed: expressionList.isEmpty ? null : () async{
                    try{
                      await _saveExpressions();
                      return SnackbarService.showSnackbar("Expressions have been saved.");
                    }
                    catch (e){
                      return SnackbarService.showSnackbar(e.toString());
                    }
                  },
                  child: const Text("Save", style: TextStyle(fontSize: 18)),
                );
              },
            )
          ],
        ),
        extendBodyBehindAppBar: true,
        body: FutureBuilder(
          future: futureExpressions,
          builder: (context, snapshot) {
            if(snapshot.connectionState == ConnectionState.waiting){
              return const Center(child: CircularProgressIndicator());
            }
            if(snapshot.hasError){
              return ErrorPage(errorException: snapshot.error);
            }

            final List<ExpressionModel> expressions = snapshot.data ?? [];

            if (!isExpressionsLoaded) {
              _loadExpressions(expressions);
            }

            return Stack(
              children: [ 
                SafeArea(
                  child: SizedBox(
                    width: double.infinity,
                    child: Column(
                      children: [
                        Expanded(
                          child: ValueListenableBuilder(
                            valueListenable: _expressionImg, 
                            builder: (context, expressionImg, _){
                              print("passou aqui com valor ${expressionImg.length}");
                              if(expressionImg.isEmpty){
                                return Column(
                                  mainAxisSize: MainAxisSize.max,
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    FutureIconButton(
                                      onPressed: () async => fazerUploadEParserZip(),
                                      icon: const Icon(Icons.upload, size: 100,)
                                    ),
                                    const Text(
'''Upload a zip file containing your character's expressions.
The allowed expressions are:

neutral, happy, flustered, surprised, sad, smug, angry

Keep the expressions in PNG format; the filenames must match the listed expressions exactly.''',
                                      textAlign: TextAlign.center,
                                      style: TextStyle(height: 1.5, fontSize: 15),
                                    ),
                                  ],
                                );
                              }
                              else{
                                return GridView.count(
                                  crossAxisCount: 2,
                                  childAspectRatio: 1.0,
                                  mainAxisSpacing: 10,
                                  padding: const EdgeInsets.symmetric(horizontal: 20),
                                  children: List.generate(7, (index) {
                                    return Column(
                                      children: [
                                        Container(
                                          width: gcPhotoWidth.toDouble(),
                                          height: gcPhotoHeight.toDouble(),
                                          decoration: BoxDecoration(
                                            border: Border.all(width: 1.5, color: Theme.of(context).colorScheme.outline),
                                            image: expressionImg[index] != null
                                              ? DecorationImage(image: FileImage(expressionImg[index]!), fit: BoxFit.cover)
                                              : null,
                                          ),
                                        ),
                                        const SizedBox(height: 10),
                                        Text(expressionNames[index]),
                                      ],
                                    );
                                  }),
                                );
                              }
                            }
                          ),
                        ),
                        ValueListenableBuilder(
                          valueListenable: _expressionImg, 
                          builder:(context, expressionList, child) {
                            if(expressionList.isEmpty){
                              return const SizedBox.shrink();
                            }
                            else{
                              return FutureButton(
                                width: double.infinity,
                                onPressed: _expressionImg.value.isEmpty ? null : () async {
                                  final bool decision = await confirmDelete();
                                  if(decision == true){ 
                                    //DEPRECATED - Já é feito no repositório
                                    /*for(var expressionImg in _expressionImg.value){
                                      if(expressionImg != null){
                                        await deleteOldPhotoFile(expressionImg.path);
                                      }
                                    }*/
                                    _expressionImg.value = [];
                                    hasExpressions = false;
                                  }
                                },
                                child: const Text("Delete Expressions", style: TextStyle(fontSize: 18)),
                              );
                            }
                          },
                        ),
                      ],
                    ),
                  ),
                ),
              ]
            );
          }
        ),
      ),
    );
  }
  
  Future<void> _saveExpressions() async {

    //TODO excluir as antigas expressões
    if(_expressionImg.value.isEmpty){
      throw Exception("Fill at least one field.");
    }
    final List<ExpressionModel> expressions = [];
    for(int i = 0; i < _expressionImg.value.length; i++){
      if(_expressionImg.value[i]?.path == null || _expressionImg.value[i]?.path == ""){
        continue; //ignora e passa para o próximo
      }
      
      String? fotoPathFinal;
      fotoPathFinal = await savePhotoFile(_expressionImg.value[i]!);
      expressions.add(
        ExpressionModel(
          name: expressionNames[i],
          meaning: expressionMeanings[i],
          vnScenarioId: widget.vnScenarioId,
          expressionImgPath: fotoPathFinal,
          nude: true,
        )
      );
    }
    await locator<AlternateGreetingsRepository>().updateVnExpressionsSimple(widget.vnScenarioId, expressions, true);
  }

  Future<String> savePhotoFile(File newPhotoFile) async {
    final directory = await getApplicationDocumentsDirectory();
    final String fileName = "${DateTime.now().millisecondsSinceEpoch.toString()}.jpg";
    final pathFinal = p.join(directory.path, fileName);
    //1. Salva a nova imagem
    await newPhotoFile.copy(pathFinal);
    return pathFinal;
  }

  //DEPRECATED - já é feito no repositório
  /*Future<void> deleteOldPhotoFile(String oldPhotoPath) async {
    final oldFile = File(oldPhotoPath);
    if (await oldFile.exists()) {
      //deleta a antiga imagem
      await oldFile.delete();
    }
  }*/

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

  Future<void> fazerUploadEParserZip() async {
    // Abre o seletor de arquivos filtrando por arquivos .zip
    FilePickerResult? result = await FilePicker.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['zip'],
      withData: true, // Crucial para plataformas web/mobile pegarem os bytes na memória
    );

    if (result != null && result.files.first.bytes != null) {
      Uint8List fileBytes = result.files.first.bytes!;
      
      // Chama a função que destrincha o ZIP
      //listarConteudoZip(fileBytes);
      processarEGravarPngs(fileBytes);
    } else {
      print('Nenhum arquivo selecionado ou falha ao ler bytes.');
    }
  }

  Future<void> processarEGravarPngs(Uint8List zipBytes) async {
    try {
      // 2. Decodifica o arquivo ZIP
      final archive = ZipDecoder().decodeBytes(zipBytes);
      
      // Lista temporária para armazenar os arquivos criados
      List<File?> listaDeArquivos = [null, null, null, null, null, null, null];
      
      // 3. Pega o diretório temporário do sistema operacional
      final tempDir = await getTemporaryDirectory();

      // 4. Itera sobre o ZIP filtrando os PNGs (limite máximo de 7)
      for (final file in archive) {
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

      // 6. Atualiza o ValueNotifier com a nova lista
      // Nota: Como mudamos a referência da lista, o ValueNotifier vai notificar a UI instantaneamente.
      print("chamou lista de arquivos");

      _expressionImg.value = listaDeArquivos;
      hasExpressions = true;
      print('Sucesso! ${listaDeArquivos.length} imagens PNG foram carregadas.');

    } catch (e) {
      print('Erro ao processar o arquivo ZIP: $e');
    }
  }

    Future<bool> confirmDelete() async{
    final bool? deleted = await showDialog(
      context: context, builder: (context) {
        return AlertDialog(
          title: const Text('Confirm deletion'),
          content: const Text('Are you sure you want to delete all expressions? This action cannot be undone.'),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('Cancel'),
            ),
            TextButton(
              onPressed: () async{
                try{
                  await locator<AlternateGreetingsRepository>().deleteVnExpressions(widget.vnScenarioId, true);
                  SnackbarService.showSnackbar("Expressions deleted.");
                  locator<GoRouter>().pop(true);
                } 
                catch (e) {
                  SnackbarService.showSnackbar("An error occurred while deleting expressions.");
                  debugPrint("ocorreu um erro ao excluir as expressões: $e");
                  locator<GoRouter>().pop(false);
                }
              },
              style: TextButton.styleFrom(foregroundColor: Theme.of(context).colorScheme.error),
              child: const Text('Delete'),
            ),
          ],
        );
      }
    );
    return deleted ?? false;
  }

}