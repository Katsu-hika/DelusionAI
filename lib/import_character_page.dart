import 'dart:io';

import 'package:chatia_proj/core/card_converter.dart';
import 'package:chatia_proj/core/constants.dart';
import 'package:chatia_proj/core/locator.dart';
import 'package:chatia_proj/core/snackbar_service.dart';
import 'package:chatia_proj/materials/custom_text_button.dart';
import 'package:chatia_proj/materials/future_icon_button.dart';
import 'package:chatia_proj/models/character.dart';
import 'package:chatia_proj/repository/character_repository.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:path_provider/path_provider.dart';
import 'package:path/path.dart' as p;

class ImportCharacter extends StatefulWidget {
  const ImportCharacter({super.key});
  @override
  State<ImportCharacter> createState() => _ImportCharacterState();
}

class _ImportCharacterState extends State<ImportCharacter> {
  Character? character;
  String? photoPath;
  bool validFormat = false;
  String? _status;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Import Character"),
        centerTitle: true,
        actions: [
          FutureTextButton(
            onPressed: validFormat == false 
              ? null
              : () async {
                await _saveCharacter(character!);
                SnackbarService.showSnackbar("Character saved");
                locator<GoRouter>().pop();
              }, child: const Text("Save"))
        ],
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsetsGeometry.all(15),
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.max,
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: !validFormat ? CrossAxisAlignment.center : CrossAxisAlignment.start,
              spacing: 15,
              children: [
                if(!validFormat)...[
                  FutureIconButton(
                    onPressed: _pickAndRead,
                    icon: const Icon(Icons.upload, size: 100,)
                  ),
                  const Text(
                    'Upload your Character Card.\nThe file must be a V2 Card\n(PNG file with embedded JSON data).\n\nYou can find it on sites like CHub, JanitorAI or exporting your favorite characters from Silly Tavern.',
                    textAlign: TextAlign.center,
                    style: TextStyle(height: 1.5, fontSize: 16),
                  ),
                  if(!validFormat && _status != null)...[
                    Text(
                      _status!,
                      textAlign: TextAlign.center,
                      style: const TextStyle(fontSize: 16, color: Colors.red),
                    )
                  ]
                ]
                else...[
                  Row(
                    spacing: 15,
                    children: [
                      Text(_status!, style: const TextStyle(fontWeight: FontWeight.bold)),
                      TextButton(
                        onPressed: () {
                          setState(() {
                            character = null;
                            photoPath = null;
                            validFormat = false;
                            _status = null;
                          });
                        }, child: const Text("Cancel", style: TextStyle(color: Colors.red),)
                      )
                    ]
                  ),
                  Container(
                    height: gcPhotoHeight,
                    width: gcPhotoWidth,
                    decoration: BoxDecoration(
                      borderRadius: const BorderRadius.only(topLeft: Radius.circular(5), topRight: Radius.circular(5)),
                      border: Border.all(color: Colors.white, width: 2),
                      image: DecorationImage(image: FileImage(File(character!.photoPath!)), fit: BoxFit.cover),
                      boxShadow: [
                        const BoxShadow(
                          color: Color.fromARGB(180, 0, 0, 0),
                          spreadRadius: 0,
                          blurRadius: 4,
                          offset: Offset(1, 0),
                        ),
                      ]
                    ),
                  ),
                  Text(character!.name, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600),),
                  const Text('Description:', style: TextStyle(fontSize: 16),),
                  Text(character!.description ?? "[Empty]"),
                  const Text('Example Dialogues:', style: TextStyle(fontSize: 16),),
                  Text(character!.exampleDialogue ?? "[Empty]"),
                ],
              ],
            )
          )
        ),
      )
    );
  }

  Future<void> _pickAndRead() async {
    final result = await FilePicker.platform.pickFiles(
      type: FileType.any,
      withData: true, // loads bytes directly (works on all platforms)
    );

    if (result == null || result.files.isEmpty) return;

    final fileBytes = result.files.first.bytes;
    if (fileBytes == null) {
      // Fallback for desktop where bytes may not be loaded
      final path = result.files.first.path;
      if (path == null) return;
      final bytes = await File(path).readAsBytes();
      _process(bytes, result.files.first.path);
      return;
    }

    _process(fileBytes, result.files.first.path);
  }

  void _process(dynamic bytes, String? path) {
    try {
      final card = CharacterCardReader.readFromPngBytes(bytes);
      setState(() {
        validFormat = true;
        _status = '✅ Valid character card found!';
        character = Character(
          name: card.name,
          description: card.description,
          isPersona: card.isPersona,
          exampleDialogue: card.exampleDialogue,
          photoPath: path,
        );
      });
    } on FormatException {
      setState(() {
        validFormat = false;
        _status = '❌ Invalid format: Not a valid V2 Card.';
      });
    }
  }

  Future<void> _saveCharacter(Character character) async{

    //pega a foto de perfil
    String? fotoPathFinal;
    //a photopath que está no character atualmente é do cache e será deletado em breve, iremos salvar ele na data do aplicativo
    if (character.photoPath != null) {
      try {
        fotoPathFinal = await savePhotoFile(File(character.photoPath!));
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
      name: character.name,
      description: character.description!.isEmpty ? null : character.description,
      exampleDialogue: character.exampleDialogue!.isEmpty ? null : character.exampleDialogue,
      isPersona: false,
      photoPath: fotoPathFinal,
    );

    try{
      await createCharacter(newCharacter);
      return SnackbarService.showSnackbar("Character created");
    }
    catch (e){
      return SnackbarService.showSnackbar(e.toString());
    }
  }

  Future<int> createCharacter(Character newCharacter) async {
    //tenta salvar o personagem
    return await locator<CharacterRepository>().saveCharacter(newCharacter);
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