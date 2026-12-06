import 'dart:io';

import 'package:chatia_proj/core/constants.dart';
import 'package:chatia_proj/models/character.dart';
import 'package:flutter/material.dart';

class CharacterTile extends StatelessWidget {
  final Character character;
  final double? height;
  final double? width;
  final CrossAxisAlignment? textCrossAxisAlignment;
  final Function()? onTap;
  final Widget? additionalChild;

  const CharacterTile({
    super.key,
    this.height,
    this.width,
    this.textCrossAxisAlignment,
    required this.character,
    this.onTap,
    this.additionalChild
  });

  @override
  build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Row(
        crossAxisAlignment: textCrossAxisAlignment ?? CrossAxisAlignment.center,
        children: [
          Container(
            height: height ?? (gcPhotoHeight/1.5),
            width: width ?? (gcPhotoWidth/1.5),
            decoration: BoxDecoration(
              borderRadius: const BorderRadius.only(topLeft: Radius.circular(5), topRight: Radius.circular(5)),
              border: Border.all(color: Colors.white, width: 2),
              image: character.photoPath != null ? DecorationImage(image: FileImage(File(character.photoPath!)), fit: BoxFit.cover) : null,
              boxShadow: [
                const BoxShadow(
                  color: Color.fromARGB(180, 0, 0, 0), // Cor da sombra com opacidade
                  spreadRadius: 0, // O quanto a sombra vai se espalhar além do tamanho do container
                  blurRadius: 4,   // O quão "esfumada" (suave) a sombra vai ser
                  offset: Offset(1, 0), // Deslocamento da sombra (X = horizontal, Y = vertical)
                ),
              ]
            ),
          ),
          const SizedBox(width: 15),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(character.name, style: TextStyle(fontSize: 18, color: Theme.of(context).listTileTheme.titleTextStyle?.color), maxLines: 1, overflow: TextOverflow.ellipsis,),
                const SizedBox(height:5),
                //tags vem pra cá Text('tags aqui, tags aqui', style: TextStyle(color: Theme.of(context).listTileTheme.subtitleTextStyle?.color), maxLines: 1, overflow: TextOverflow.ellipsis),
              ],
            ),
          ),
          if (additionalChild != null) ...[
            const SizedBox(width: 10),
            additionalChild!,
          ],
        ]
      ),
    );
  }
}