import 'dart:io';
import 'package:chatia_proj/core/locator.dart';
import 'package:chatia_proj/core/snackbar_service.dart';
import 'package:chatia_proj/materials/custom_text_button.dart';
import 'package:chatia_proj/materials/error_page.dart';
import 'package:chatia_proj/materials/future_button.dart';
import 'package:chatia_proj/models/group_visual_novel_greeting.dart';
import 'package:chatia_proj/repository/alternate_greetings_repository.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path_provider/path_provider.dart';
import 'package:path/path.dart' as p;

class GroupEditVnBackgroundPage extends StatefulWidget {
  final int vnScenarioId;
  const GroupEditVnBackgroundPage({super.key, required this.vnScenarioId});

  @override
  State<GroupEditVnBackgroundPage> createState() => GroupEditVnBackgroundPageState();
}

class GroupEditVnBackgroundPageState extends State<GroupEditVnBackgroundPage> {
  // Guarda o arquivo da imagem temporária na memória da tela
  File? _backgroundPreview; 
  final ImagePicker _backgroundPicker = ImagePicker();
  Future<GroupVisualNovelScenarioModel?>? futureVnScenario;

  bool isBackgroundLoaded = false;

  @override
  void initState(){
    SystemChrome.setPreferredOrientations([
      DeviceOrientation.landscapeLeft,
      DeviceOrientation.landscapeRight,
    ]);
    futureVnScenario = locator<AlternateGreetingsRepository>().getGroupVisualNovelGreeting(widget.vnScenarioId); 
    super.initState();
  }

  @override
  void dispose(){
    SystemChrome.setPreferredOrientations([
      DeviceOrientation.portraitUp,
      DeviceOrientation.portraitDown,
      DeviceOrientation.landscapeLeft,
      DeviceOrientation.landscapeRight,
    ]);
    super.dispose();
  }

  void _loadBackground(String? backgroundPath) {
    if (backgroundPath != null) {
      _backgroundPreview = File(backgroundPath);
    }
    isBackgroundLoaded = true;
  }


  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
        child: Scaffold(
        // Botão para voltar do appbar cancela automaticamente a imagem não salva, pois destrói o estado. Sem preocupação.
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          title: const Text("Edit Background"),
          centerTitle: true,
          elevation: 0,
          actions: [
            FutureTextButton(
              child: const Text("Save"), onPressed: () async {
                await _saveBackground();
              })
          ],
        ),
        extendBodyBehindAppBar: true,
        body: FutureBuilder(
          future: futureVnScenario, 
          builder: (context, snapshot){
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const Center(child: CircularProgressIndicator());
            }
            if (snapshot.hasError) {
              return ErrorPage(errorException: snapshot.error);
            }
            final vnScenario = snapshot.data!;
            if(!isBackgroundLoaded){
              _loadBackground(vnScenario.backgroundImgPath);
            }
            return Stack(
              children: [
                // BACKGROUND
                if (_backgroundPreview != null)
                  Positioned.fill(
                      child: Image.file(
                        _backgroundPreview!, // Usa o arquivo temporário da memória
                        fit: BoxFit.cover,
                      ),
                    ),

                // 2. CONTEÚDO DA TELA (Formulário, botões, etc.)
                SafeArea(
                  child: Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        if(_backgroundPreview != null)...[
                          Container(
                            height: 187,
                            width: 104,
                            decoration: BoxDecoration(
                              image: DecorationImage(image: FileImage(_backgroundPreview!))
                            )
                          ),
                          const SizedBox(
                            width: 300,
                            child: Text(
                              "Image uploaded!\nThis will be the background from your visual novel.", 
                              textAlign: TextAlign.center, 
                              style: TextStyle(
                                backgroundColor: Color.fromARGB(120, 0, 0, 0),
                                color: Colors.white),
                              ),
                          )
                        ],
                        FutureButton(
                          onPressed: () async => _pickImage(),
                          leadingIcon: const Icon(Icons.image, size: 20),
                          buttonStyle: ElevatedButton.styleFrom(),
                          child: const Text('Upload background', style: TextStyle(fontSize: 15)),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            );
          })
      ),
    );
  }
  


  Future<String> savePhotoFile(File newPhotoFile) async {
    final directory = await getApplicationDocumentsDirectory();
    final String fileName = "${DateTime.now().millisecondsSinceEpoch.toString()}.jpg";
    final pathFinal = p.join(directory.path, fileName);
    //1. Salva a nova imagem
    await newPhotoFile.copy(pathFinal);
    return pathFinal;
  }

  Future<void> deleteOldPhotoFile(String oldPhotoPath) async {
    final oldFile = File(oldPhotoPath);
    if (await oldFile.exists()) {
      //deleta a antiga imagem
      await oldFile.delete();
    }
  }

  // Função para abrir a galeria e selecionar a imagem
  Future<void> _pickImage() async {
    final XFile? pickedFile = await _backgroundPicker.pickImage(source: ImageSource.gallery);
    
    if (pickedFile != null) {
      setState(() {
        // Atualiza o estado da tela com a nova imagem temporária
        _backgroundPreview = File(pickedFile.path);
      });
    }
  }

  Future _saveBackground() async{
    if (_backgroundPreview == null) return SnackbarService.showSnackbar("Please upload a background for your visual novel.");
    final vnScenario = await locator<AlternateGreetingsRepository>().getGroupVisualNovelGreeting(widget.vnScenarioId);

    //pega a foto do banner
    String? bannerPathFinal;
    if (_backgroundPreview?.path != null) {
      try {
        bannerPathFinal = await savePhotoFile(_backgroundPreview!);
        final oldImagePath = vnScenario!.backgroundImgPath;
        if (oldImagePath != null &&
            oldImagePath.isNotEmpty) {
          await deleteOldPhotoFile(oldImagePath);
        }
      } catch (e) {
        debugPrint("Erro ao salvar a foto: $e");
        SnackbarService.showSnackbar(
          "An error occurred while managing the photo\n$e",
          duration: 7,
          showCloseIcon: true,
        );
      }
    }

    //pega todos os campos
    final  newVnScenario = GroupVisualNovelScenarioModel(
      id: vnScenario!.id,
      groupId: vnScenario.groupId,
      content: vnScenario.content,
      scenarioSummary: vnScenario.scenarioSummary,
      backgroundImgPath: bannerPathFinal,
      initialExpressionSheet: vnScenario.initialExpressionSheet,
    );

    await locator<AlternateGreetingsRepository>().updateGroupVisualNovel(newVnScenario);
    SnackbarService.showSnackbar("Background updated.");
    return locator<GoRouter>().pop();
  }
}