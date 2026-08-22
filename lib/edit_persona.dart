import 'dart:io';
import 'dart:ui';
import 'package:chatia_proj/core/locator.dart';
import 'package:chatia_proj/core/snackbar_service.dart';
import 'package:chatia_proj/materials/future_button.dart';
import 'package:chatia_proj/materials/error_page.dart';
import 'package:chatia_proj/materials/profile_photo_select.dart';
import 'package:chatia_proj/materials/textformfield.dart';
import 'package:chatia_proj/models/character.dart';
import 'package:chatia_proj/repository/character_repository.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:path_provider/path_provider.dart';
import 'package:path/path.dart' as p;

class EditPersonaPage extends StatefulWidget {
  final int characterId;
  const EditPersonaPage({required this.characterId, super.key});

  @override
  State<EditPersonaPage> createState() => _EditPersonaPageState();
}

class _EditPersonaPageState extends State<EditPersonaPage> {
  // Guarda o arquivo da imagem temporária na memória da tela
  File? _image;

  //avisa se a foto mudou
  bool _isProfilePicChanged = false;
  final _newPersonaFormKey = GlobalKey<FormState>();
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _descriptionController = TextEditingController();

  //recebe os dados do persona
  late Future<Character> futurePersona;

  // avisa se os dados do persona já foram carregados
  bool isPersonaDataLoaded = false;


  @override
  void initState() {
    super.initState();
    futurePersona = locator<CharacterRepository>().getCharacter(widget.characterId);
  }

  @override
  void dispose(){
    super.dispose();
    _nameController.dispose();
    _descriptionController.dispose();
  }

  void _loadCharacterData(Character persona) {
    if (persona.photoPath != null) {
      _image = File(persona.photoPath!);
    }

    _nameController.text = persona.name;
    _descriptionController.text = persona.description ?? "";    
    isPersonaDataLoaded = true;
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
          title: const Text("Edit Persona"),
          centerTitle: true,
          elevation: 0,
        ),
        extendBodyBehindAppBar: true,
        body: FutureBuilder(
          future: futurePersona, 
          builder: (context, snapshot){
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const Center(child: CircularProgressIndicator());
            }
          if (snapshot.hasError) {
            return ErrorPage(errorException: snapshot.error);
          }
          final persona = snapshot.data!;
          if (!isPersonaDataLoaded) {
            _loadCharacterData(persona);
          }
          return SafeArea(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const SizedBox(height: 20),
                Expanded(
                  child: SingleChildScrollView(
                    child: Padding(
                      padding: const EdgeInsetsGeometry.symmetric(horizontal: 20),
                      child: Form(
                        key: _newPersonaFormKey,
                        child: Column(
                          spacing: 30,
                          children: [
                            const SizedBox.shrink(),

                            ProfilePhotoSelector(
                              characterImg: _image,
                              onImageSelected: (photoSelected) {
                                setState(() {
                                  _image = photoSelected;
                                  _isProfilePicChanged = true;
                                });
                              }
                            ),
                            CustomTextFormField(
                              controller: _nameController,
                              keyboardType: TextInputType.name,
                              label: const Row(spacing: 5, children: [ Text("Persona Name"), Text("*", style: TextStyle(fontSize:20, color:Colors.red),)]),
                              validator: (name){
                                if(name == null || name.isEmpty){
                                  return "Please provide a persona name";
                                }
                                return null;
                              },
                            ),

                            //Description
                            CustomTextFormField(
                              controller: _descriptionController,
                              label: const Text("Description"),
                              hint: const Text("Describe your persona appearance here."),
                              floatingLabelBehavior: FloatingLabelBehavior.always,
                              minLines: 4,
                              maxLines: 8,
                              keyboardType: TextInputType.multiline,
                              hasFocusMode: true,
                            ),
                          ],
                        )
                      )
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 10),
                  child: FutureButton(
                    width: double.infinity,
                    child: const Text("Save"), 
                    onPressed: () async {
                      if(_newPersonaFormKey.currentState!.validate()){
                        await _saveProfile(persona);
                      }
                    }
                  ),
                ),
              ],
            ),
          );
        }),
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

  Future _saveProfile(Character persona) async{
    if (_nameController.text.isEmpty) return SnackbarService.showSnackbar("Please provide a name for your persona.");

    //pega a foto de perfil
    String? fotoPathFinal;
    if (_image?.path != null && _isProfilePicChanged) {
      try {
        fotoPathFinal = await savePhotoFile(_image!);
        final oldImagePath = persona.photoPath;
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
    final Character updatedCharacter = Character(
      id: widget.characterId,
      name: _nameController.text,
      description: _descriptionController.text.isEmpty ? null : _descriptionController.text,
      isPersona: true,
      photoPath: fotoPathFinal ?? _image?.path,
    );


    try{
      await updateCharacter(updatedCharacter);
      SnackbarService.showSnackbar("Persona updated");
      return locator<GoRouter>().pop();
    }
    catch (e){
      return SnackbarService.showSnackbar(e.toString());
    }
  }

  Future<void> updateCharacter(Character editedCharacter) async {
    await locator<CharacterRepository>().updateCharacter(editedCharacter);
  }
}