import 'dart:io';

import 'package:archive/archive.dart';
import 'package:chatia_proj/core/expression_sheets.dart';
import 'package:chatia_proj/models/expression.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

/// Extracts the PNG files of one expression sheet zip into [tempDir].
///
/// The generated file names include the sheet number so that the `neutral.png`
/// of one sheet can never overwrite the `neutral.png` of another sheet.
Future<List<File?>> extractExpressionSheetFiles({
  required List<int> zipBytes,
  required Directory tempDir,
  required int sheet,
}) async {
  final Archive archive = ZipDecoder().decodeBytes(zipBytes);
  final List<File?> files = List<File?>.filled(kExpressionNames.length, null);

  for (final ArchiveFile file in archive) {
    if (!file.isFile || !file.name.toLowerCase().endsWith('.png')) {
      continue;
    }

    final int index = kExpressionNames.indexOf(
      p.basenameWithoutExtension(file.name).toLowerCase(),
    );
    if (index < 0) {
      continue;
    }

    final List<int> data = file.content as List<int>;
    final File output = File(
      p.join(tempDir.path, 'sheet_${sheet}_${p.basename(file.name)}'),
    );
    await output.writeAsBytes(data);
    files[index] = output;
  }

  return files;
}

/// Copies an expression image into the application documents directory using a
/// unique file name. This prevents images saved in the same millisecond from
/// overwriting each other.
Future<String> saveExpressionImageFile(
  File newPhotoFile, {
  String prefix = '',
}) async {
  final Directory directory = await getApplicationDocumentsDirectory();
  final String extension = p.extension(newPhotoFile.path);
  final String safeExtension = extension.isEmpty ? '.png' : extension;
  final String fileName =
      '${DateTime.now().microsecondsSinceEpoch}_$prefix${p.basenameWithoutExtension(newPhotoFile.path)}$safeExtension';
  final String pathFinal = p.join(directory.path, fileName);
  await newPhotoFile.copy(pathFinal);
  return pathFinal;
}

/// Converts the extracted files of one sheet into database models.
Future<List<ExpressionModel>> buildExpressionModels({
  required List<File?> files,
  required int vnScenarioId,
  required int sheet,
}) async {
  final List<ExpressionModel> expressions = <ExpressionModel>[];

  for (int i = 0; i < files.length && i < kExpressionNames.length; i++) {
    final File? file = files[i];
    if (file == null) {
      continue;
    }

    final String imagePath = await saveExpressionImageFile(
      file,
      prefix: 'sheet${sheet}_',
    );
    expressions.add(
      ExpressionModel(
        name: kExpressionNames[i],
        meaning: kExpressionMeanings[i],
        vnScenarioId: vnScenarioId,
        expressionImgPath: imagePath,
        sheet: sheet,
      ),
    );
  }

  return expressions;
}
