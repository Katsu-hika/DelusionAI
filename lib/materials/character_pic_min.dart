import 'dart:io';

import 'package:chatia_proj/core/constants.dart';
import 'package:flutter/material.dart';

class CharacterAvatarMin extends StatelessWidget {
  final String? characterPhotoPath;
  const CharacterAvatarMin({
    super.key,
    required this.characterPhotoPath
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: (gcPhotoHeight/2),
      width: (gcPhotoWidth/2),
      decoration: BoxDecoration(
        borderRadius: const BorderRadius.only(topLeft: Radius.circular(5), topRight: Radius.circular(5)),
        border: Border.all(color: Colors.white, width: 2),
        image: characterPhotoPath != null ? DecorationImage(image: FileImage(File(characterPhotoPath!)), fit: BoxFit.cover) : null,
        boxShadow: [
          const BoxShadow(
            color: Color.fromARGB(180, 0, 0, 0),
            spreadRadius: 0,
            blurRadius: 4,
            offset: Offset(1, 0),
          ),
        ]
      ),
    );
  }
}