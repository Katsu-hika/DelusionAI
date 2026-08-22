import 'package:chatia_proj/core/constants.dart';
import 'package:flutter/material.dart';
import 'dart:io';
import 'package:image_picker/image_picker.dart';
import 'package:image_cropper/image_cropper.dart';

class ProfilePhotoSelector extends StatefulWidget {
  final File? characterImg;
  final Function(File) onImageSelected;
  final bool lockAspectRatio;
  final bool enableCrop;

  const ProfilePhotoSelector({
    super.key,
    this.characterImg,
    required this.onImageSelected,
    this.lockAspectRatio = true,
    this.enableCrop = true
  });

  @override
  _ProfilePhotoSelectorState createState() => _ProfilePhotoSelectorState();
}

class _ProfilePhotoSelectorState extends State<ProfilePhotoSelector> {
  late File? _image = widget.characterImg; // Armazena o ficheiro da imagem selecionada
  final ImagePicker _picker = ImagePicker();
  bool _isLoading = false;

  Future<void> _pickAndCropImage() async {
    // Abre a galeria do dispositivo
    final XFile? pickedFile = await _picker.pickImage(source: ImageSource.gallery);
    if (pickedFile != null) {
      if(widget.enableCrop){
        // 2. Abre a interface de recorte
        CroppedFile? croppedFile = await ImageCropper().cropImage(
          sourcePath: pickedFile.path,
          aspectRatio: const CropAspectRatio(ratioX: 5, ratioY: 7), // Força quadrado para perfil
          uiSettings: [
            AndroidUiSettings(
              toolbarTitle: 'Recortar Foto',
              toolbarColor: Colors.blue,
              toolbarWidgetColor: Colors.white,
              lockAspectRatio: widget.lockAspectRatio, // Impede o usuário de mudar a proporção
            ),
            IOSUiSettings(
              title: 'Recortar Foto',
              aspectRatioLockEnabled: widget.lockAspectRatio,
            ),
          ],
        );

        if (croppedFile != null) {
          setState(() {
            _image = File(croppedFile.path); // Define a imagem final recortada
            widget.onImageSelected(_image!);
          });
        }
      }
      else{
        setState(() {
          _image = File(pickedFile.path);
          widget.onImageSelected(_image!);
        });
      }
    }
  }

  void _handlePressed() async{
  // Se já estiver carregando ou o onPressed for nulo, não faz nada
  if (_isLoading) return;

  setState(() {
    _isLoading = true;
  });

  try {
    // Aguarda a execução da função passada pelo usuário
    await _pickAndCropImage();
  } finally {
    // O 'finally' garante que o estado volte ao normal 
    // mesmo se a função disparar um erro.
    if (mounted) {
      setState(() {
        _isLoading = false;
      });
    }
  }
}

 

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: _isLoading ? null : _handlePressed, // Abre a galeria ao clicar
      child: Container(
        width: gcPhotoWidth.toDouble(),
        height: gcPhotoHeight.toDouble(),
        decoration: BoxDecoration(
          //shape: BoxShape.circle,
          color: Theme.of(context).colorScheme.surfaceContainer,
          border: Border.all(width: 1.5, color: Theme.of(context).colorScheme.outline),
          image: _image != null
            ? DecorationImage(image: FileImage(_image!), fit: BoxFit.cover)
            : null,
        ),
        child: _isLoading //primeiro verifica se isLoading
          ? const Center(child: CircularProgressIndicator())
          : _image == null //depois verifica o restante
            ? const Column(
              spacing: 5,
              mainAxisAlignment: MainAxisAlignment.center, 
              children: [
                Icon(
                  Icons.camera_alt, 
                  size: 40, 
                ),
                Text(
                  "Tap to Upload\nPhoto",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 12,
                  ),
                ),
              ]
            )
            : null,
      ),
    );
  }
  
}