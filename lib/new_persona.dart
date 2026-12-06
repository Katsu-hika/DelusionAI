import 'dart:io';
import 'dart:ui';
import 'package:chatia_proj/core/locator.dart';
import 'package:chatia_proj/core/snackbar_service.dart';
import 'package:chatia_proj/materials/future_button.dart';
import 'package:chatia_proj/materials/profile_photo_select.dart';
import 'package:chatia_proj/materials/textformfield.dart';
import 'package:chatia_proj/models/character.dart';
import 'package:chatia_proj/repository/character_repository.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:path_provider/path_provider.dart';
import 'package:path/path.dart' as p;

class NewPersonaPage extends StatefulWidget {
  const NewPersonaPage({super.key});

  @override
  State<NewPersonaPage> createState() => NewPersonaPageState();
}

class NewPersonaPageState extends State<NewPersonaPage> {
  File? _image;

  final _newPersonaFormKey = GlobalKey<FormState>();
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _descriptionController = TextEditingController();


  @override
  void dispose(){
    super.dispose();
    _nameController.dispose();
    _descriptionController.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: Theme.of(context).colorScheme.surface.withValues(alpha: 0.3),
          flexibleSpace: ClipRect(
            child: BackdropFilter(
              filter: ImageFilter.blur(sigmaX: 15, sigmaY: 15),
              child: Container(color: Colors.transparent),
            ),
          ),
          title: const Text("Create Persona"),
          centerTitle: true,
          elevation: 0,
        ),
        extendBodyBehindAppBar: true,
        body: SafeArea(
          child: Column(
            children: [
              Expanded(
                child: SingleChildScrollView(
                  child: Padding(
                    padding: const EdgeInsetsGeometry.symmetric(horizontal: 20),
                    child: Form(
                      key: _newPersonaFormKey,
                      child: Column(
                        spacing: 30,
                        children: [
                          const SizedBox(height:15),

                          ProfilePhotoSelector(
                            characterImg: _image,
                            onImageSelected: (photoSelected) {
                              setState(() {
                                _image = photoSelected;
                              });
                            }
                          ),
                          CustomTextFormField(
                            controller: _nameController,
                            keyboardType: TextInputType.name,
                            label: const Row(spacing: 5, children: [ Text("Persona name"), Text("*", style: TextStyle(fontSize:20, color:Colors.red),)]),
                            validator: (name){
                              if(name == null || name.isEmpty){
                                return "Please provide a persona name";
                              }
                              return null;
                            },
                          ),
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
                      ),
                    ),
                  )
                ),
              ),
              Padding(
                padding: const EdgeInsetsGeometry.symmetric(horizontal: 10),
                child: FutureButton(
                  width: double.infinity,
                  child: const Text("Save Persona"), 
                  onPressed: () async {
                    if(_newPersonaFormKey.currentState!.validate()){
                      await _saveProfile();
                    }
                  }
                ),
              ),
            ],
          ),
        ),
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

  Future _saveProfile() async{
    if (_nameController.text.isEmpty) return SnackbarService.showSnackbar("Please provide a name for your character.");

    //pega a foto de perfil
    String? fotoPathFinal;
    if (_image?.path != null) {
      try {
        fotoPathFinal = await savePhotoFile(_image!);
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
    final Character newCharacter = Character(
      name: _nameController.text,
      description: _descriptionController.text.isEmpty ? null : _descriptionController.text,
      isPersona: true,
      photoPath: fotoPathFinal ?? _image?.path,
    );

    try{
      await createCharacter(newCharacter);
      SnackbarService.showSnackbar("Persona created");
      return locator<GoRouter>().pop();
    }
    catch (e){
      return SnackbarService.showSnackbar("An error occurred while creating the persona");
    }
  }

  Future<bool> createCharacter(Character newCharacter) async {
    //tenta salvar o personagem
    try{
      await locator<CharacterRepository>().saveCharacter(newCharacter);
      return true;
    }
    catch (e){
      SnackbarService.showSnackbar("An error occurred while saving the persona on database.");
      return false;
    }
  }
}