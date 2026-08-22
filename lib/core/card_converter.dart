import 'dart:convert';
import 'dart:typed_data';

import 'package:chatia_proj/models/character.dart';

class CharacterCard {
  final String name;
  final String description;

  CharacterCard({required this.name, required this.description});
}

class CharacterCardReader {
  /// Reads a PNG file's bytes and looks for a tEXt chunk with keyword "chara".
  /// Returns a [CharacterCard] if found and valid, or throws an exception.
  static Character readFromPngBytes(Uint8List bytes) {
    final charaBase64 = _extractPngTextChunk(bytes, 'chara');

    if (charaBase64 == null) {
      throw const FormatException('Invalid: No "chara" field found in image metadata.');
    }

    // Decode base64 → JSON string
    final jsonString = utf8.decode(base64.decode(charaBase64));
    final Map<String, dynamic> json = jsonDecode(jsonString);

    // SillyTavern V2 cards nest data inside a "data" object
    final data = json['data'] ?? json;

    final name = data['name']?.toString() ?? '';
    final description = data['description']?.toString() ?? '';
    final exampleDialogues = data['mes_example']?.toString() ?? '';

    return Character(
      name: name, 
      description: description,
      exampleDialogue: exampleDialogues,
      isPersona: false,
    );
  }

  /// Parses PNG binary and extracts the value of a tEXt chunk by keyword.
  static String? _extractPngTextChunk(Uint8List bytes, String keyword) {
    // PNG signature: 8 bytes
    const pngSignature = [137, 80, 78, 71, 13, 10, 26, 10];
    for (int i = 0; i < 8; i++) {
      if (bytes[i] != pngSignature[i]) {
        throw const FormatException('Not a valid PNG file.');
      }
    }

    int offset = 8;

    while (offset < bytes.length) {
      // Each chunk: 4 bytes length + 4 bytes type + data + 4 bytes CRC
      if (offset + 8 > bytes.length) break;

      final length = _readUint32(bytes, offset);
      final type = String.fromCharCodes(bytes.sublist(offset + 4, offset + 8));
      final dataStart = offset + 8;
      final dataEnd = dataStart + length;

      if (dataEnd + 4 > bytes.length) break;

      if (type == 'tEXt') {
        final chunkData = bytes.sublist(dataStart, dataEnd);
        // tEXt format: keyword \0 text (null-separated)
        final nullIndex = chunkData.indexOf(0);
        if (nullIndex != -1) {
          final chunkKeyword = utf8.decode(chunkData.sublist(0, nullIndex));
          if (chunkKeyword == keyword) {
            return utf8.decode(chunkData.sublist(nullIndex + 1));
          }
        }
      }

      // Move to next chunk (length + type + data + CRC)
      offset = dataEnd + 4;
    }

    return null; // keyword not found
  }

  static int _readUint32(Uint8List bytes, int offset) {
    return (bytes[offset] << 24) |
           (bytes[offset + 1] << 16) |
           (bytes[offset + 2] << 8) |
           bytes[offset + 3];
  }
}