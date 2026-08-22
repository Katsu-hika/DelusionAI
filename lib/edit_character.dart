import 'dart:io';
import 'package:chatia_proj/core/locator.dart';
import 'package:chatia_proj/core/snackbar_service.dart';
import 'package:chatia_proj/materials/error_page.dart';
import 'package:chatia_proj/materials/future_button.dart';
import 'package:chatia_proj/materials/profile_photo_select.dart';
import 'package:chatia_proj/materials/textformfield.dart';
import 'package:chatia_proj/models/character.dart';
import 'package:chatia_proj/repository/character_repository.dart';
import 'package:expandable_page_view/expandable_page_view.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path_provider/path_provider.dart';
import 'package:path/path.dart' as p;

class EditPerfilPage extends StatefulWidget {
  final int characterId;
  const EditPerfilPage({required this.characterId, super.key});

  @override
  State<EditPerfilPage> createState() => _EditPerfilPageState();
}

class _EditPerfilPageState extends State<EditPerfilPage> {
  // Guarda o arquivo da imagem temporária na memória da tela
  static const initialPage = 0;
  static const endPage = 1;
  File? _backgroundPreview; 
  final ImagePicker _backgroundPicker = ImagePicker();
  File? _image;

  //avisa se a foto mudou
  bool _isProfilePicChanged = false;

  //avisa se o banner mudou
  bool _isBannerPicChanged = false;

  final PageController _pageController = PageController(initialPage: 0);
  int _pageIndex = 0;

  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _descriptionController = TextEditingController();

  final TextEditingController _exampleDialogueController = TextEditingController();

  //recebe os dados do personagem
  late Future<Character> futureCharacter;

  // avisa se os dados do personagem já foram carregados
  bool isCharacterDataLoaded = false;


  @override
  void initState() {
    super.initState();
    futureCharacter = locator<CharacterRepository>().getCharacter(
      widget.characterId,
    );
  }

  @override
  void dispose(){
    super.dispose();
    _pageController.dispose();
    _nameController.dispose();
    _descriptionController.dispose();
    _exampleDialogueController.dispose();
  }

  void _loadCharacterData(Character character) {
    if (character.photoPath != null) {
      _image = File(character.photoPath!);
    }

    if (character.bannerPath != null) {
      _backgroundPreview = File(character.bannerPath!);
    }

    _nameController.text = character.name;
    _descriptionController.text = character.description ?? "";
    _exampleDialogueController.text = character.exampleDialogue ?? "";
    
    isCharacterDataLoaded = true;
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      child: Scaffold(
        // Botão para voltar do appbar cancela automaticamente a imagem não salva, pois destrói o estado. Sem preocupação.
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          title: const Text("Edit Character"),
          centerTitle: true,
          elevation: 0,
        ),
        extendBodyBehindAppBar: true,
        body: FutureBuilder(
          future: futureCharacter, 
          builder: (context, snapshot){
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const Center(child: CircularProgressIndicator());
            }
          if (snapshot.hasError) {
            return ErrorPage(errorException: snapshot.error);
          }
          final character = snapshot.data!;
          if (!isCharacterDataLoaded) {
            _loadCharacterData(character);
          }
          return Stack(
            children: [
              //BACKGROUND
              if (_backgroundPreview != null)
                Positioned.fill(
                  child: ShaderMask(
                    // O BlendMode.dstIn faz com que a opacidade do gradiente 
                    // seja aplicada diretamente na imagem
                    blendMode: BlendMode.dstIn,
                    shaderCallback: (bounds){
                      return const LinearGradient(
                        begin: Alignment.topLeft, //começa de cima
                        end: Alignment.bottomRight, //termina embaixo
                        colors: [
                          Colors.white,
                          Colors.transparent
                        ],
                        // Opcional: você pode ajustar onde o fade começa/termina com stops
                        stops: [0.0, 0.5],
                      ).createShader(bounds);
                    },
                    child: Image.file(
                      _backgroundPreview!, // Usa o arquivo temporário da memória
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
              // 2. CONTEÚDO DA TELA (Formulário, botões, etc.)
              SafeArea(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    const SizedBox(height: 20),
                    Expanded(
                      child: SingleChildScrollView(
                        child: Padding(
                          padding: const EdgeInsetsGeometry.symmetric(horizontal: 20),
                          child: ExpandablePageView(
                            physics: const NeverScrollableScrollPhysics(),
                            controller: _pageController,
                            clipBehavior: Clip.none,
                            children: [
                              firstPage(),
                              secondPage(),
                            ],
                            onPageChanged: (pageIndex) {
                              if(mounted){
                                setState(() {
                                  _pageIndex = pageIndex;
                                });
                              }
                            },
                          ),
                        ),
                      ),
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        //back button
                        Expanded(
                          child:
                            ElevatedButton(
                              onPressed: _pageIndex == initialPage ? null : _backPage,
                              style: ElevatedButton.styleFrom(
                                padding: const EdgeInsets.symmetric(vertical:10),
                                elevation: 1,
                                backgroundColor: const Color.fromARGB(255, 230, 235, 239),
                                foregroundColor: const Color.fromARGB(255, 66, 66, 66),
                                shape: const RoundedRectangleBorder(
                                  borderRadius: BorderRadius.all(Radius.zero)
                                ),
                              ),
                              child: const Text('Back', style: TextStyle(fontSize: 18)),
                            ),
                        ),
                        //next button
                        Expanded(
                          child:
                          ValueListenableBuilder<TextEditingValue>(
                            valueListenable: _nameController, 
                            builder: (context, value, child){
                              final bool isEmpty = value.text.isEmpty;
                              return FutureButton(
                                onPressed: isEmpty
                                  ? null
                                  : () async{
                                    if(_pageIndex == endPage){
                                      await _saveProfile(character);
                                    }
                                    else{
                                      return _nextPage();
                                    }
                                  },
                                buttonStyle: ElevatedButton.styleFrom(
                                  padding: const EdgeInsets.symmetric(vertical:10),
                                  elevation: 1,
                                  backgroundColor: const Color.fromARGB(255, 25, 186, 247),
                                  foregroundColor: Colors.white,
                                  shape: const RoundedRectangleBorder(
                                    borderRadius: BorderRadius.all(Radius.zero)
                                  ),
                                ),
                                child: Text(_pageIndex == endPage ? "Save" : 'Next', style: const TextStyle(fontSize: 18)),
                              );
                            }
                          ),
                        ),
                      ],
                    )
                  ],
                ),
              ),
            ],
          );
        }),
      ),
    );
  }
  
  Widget firstPage() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      spacing: 15,
      mainAxisSize: MainAxisSize.max,
      children: [

        ProfilePhotoSelector(
          characterImg: _image,
          onImageSelected: (photoSelected) {
            setState(() {
              _image = photoSelected;
              _isProfilePicChanged = true;
            });
          }
        ),

        //Name field
        const SizedBox(height: 15),
        CustomTextFormField(
          controller: _nameController,
          keyboardType: TextInputType.name,
          label: const Row(spacing: 5, children: [ Text("Character name"), Text("*", style: TextStyle(fontSize:20, color:Colors.red),)]),
        ),

        //Upload background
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
            child: Text("Image uploaded!\nThis will be the background from your chat with the character.", textAlign: TextAlign.center,),
          )
        ],
        FutureButton(
          onPressed: () async => _pickImage(),
          leadingIcon: const Icon(Icons.image, size: 20),
          buttonStyle: ElevatedButton.styleFrom(),
          child: const Text('Upload background', style: TextStyle(fontSize: 15),),
        ),
      ]
    );
  }

  Widget secondPage() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      spacing: 30,
      children: [
        const SizedBox(height:10),
        //description
        CustomTextFormField(
          controller: _descriptionController,
          label: const Text("Description"),
          hint: const Text("Give life to your character! Describe your character physical and mental traits, and background here."),
          floatingLabelBehavior: FloatingLabelBehavior.always,
          minLines: 4,
          maxLines: 8,
          keyboardType: TextInputType.multiline,
          hasFocusMode: true,
        ),
        //example dialogue
        CustomTextFormField(
          controller: _exampleDialogueController,
          label: const Text("Examples of dialogue"),
          minLines: 4,
          maxLines: null,
          hint: const Text("Give examples of the chat dialogue from the character. It will help the AI to understand their mannerisms and speech style."),
          floatingLabelBehavior: FloatingLabelBehavior.always,
          keyboardType: TextInputType.multiline,
          hasFocusMode: true,
        ),
      ],
    );
  }

  void _nextPage(){
    setState(() {
      _pageIndex = _pageIndex + 1;
    });
    if(mounted){
      _pageController.nextPage(duration: const Duration(milliseconds: 300), curve: Curves.easeOutCubic);
    }
  }

  void _backPage(){
    setState(() {
      _pageIndex = _pageIndex - 1;
    });
    if(mounted){
      _pageController.previousPage(duration: const Duration(milliseconds: 300), curve: Curves.easeOutCubic);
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
        _isBannerPicChanged = true;
      });
    }
  }

  Future _saveProfile(Character character) async{
    if (_nameController.text.isEmpty) return SnackbarService.showSnackbar("Please provide a name for your character.");

    //pega a foto de perfil
    String? fotoPathFinal;
    if (_image?.path != null && _isProfilePicChanged) {
      try {
        fotoPathFinal = await savePhotoFile(_image!);
        final oldImagePath = character.photoPath;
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

    //pega a foto do banner
    String? bannerPathFinal;
    if (_backgroundPreview?.path != null && _isBannerPicChanged) {
      try {
        bannerPathFinal = await savePhotoFile(_backgroundPreview!);
        final oldBannerPath = character.bannerPath;
        if (oldBannerPath != null &&
            oldBannerPath.isNotEmpty) {
          await deleteOldPhotoFile(oldBannerPath);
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
    final Character updatedCharacter = Character(
      id: widget.characterId,
      name: _nameController.text,
      description: _descriptionController.text.isEmpty ? null : _descriptionController.text,
      exampleDialogue: _exampleDialogueController.text.isEmpty ? null : _exampleDialogueController.text,
      isPersona: false,
      photoPath: fotoPathFinal ?? _image?.path,
      bannerPath:bannerPathFinal ?? _backgroundPreview?.path,
    );

    try{
      await updateCharacter(updatedCharacter);
      SnackbarService.showSnackbar("Character updated");
      return locator<GoRouter>().pop();
    }
    catch (e){
      return SnackbarService.showSnackbar(e.toString());
    }
  }

  Future<void> updateCharacter(Character editedCharacter) async {
    return await locator<CharacterRepository>().updateCharacter(editedCharacter);
  }

  
}