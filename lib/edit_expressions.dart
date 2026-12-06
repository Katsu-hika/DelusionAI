import 'dart:io';

import 'package:chatia_proj/core/constants.dart';
import 'package:chatia_proj/core/expression_sheet_import.dart';
import 'package:chatia_proj/core/expression_sheets.dart';
import 'package:chatia_proj/core/locator.dart';
import 'package:chatia_proj/core/snackbar_service.dart';
import 'package:chatia_proj/materials/custom_text_button.dart';
import 'package:chatia_proj/materials/error_page.dart';
import 'package:chatia_proj/materials/future_button.dart';
import 'package:chatia_proj/materials/future_icon_button.dart';
import 'package:chatia_proj/models/expression.dart';
import 'package:chatia_proj/repository/alternate_greetings_repository.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:path_provider/path_provider.dart';

class EditExpressionsPage extends StatefulWidget {
  final int characterId;
  final int initialSheet;

  const EditExpressionsPage({
    required this.characterId,
    this.initialSheet = 1,
    super.key,
  });

  @override
  State<EditExpressionsPage> createState() => _EditExpressionsPageState();
}

class _EditExpressionsPageState extends State<EditExpressionsPage> {
  late Future<List<ExpressionModel>> futureExpressions;
  final Map<int, List<File?>> _sheetImages = <int, List<File?>>{};
  final Set<int> _savedSheets = <int>{};
  final Set<int> _dirtySheets = <int>{};
  int? _selectedSheet;
  bool _isLoaded = false;

  List<int> get _availableSheets {
    final List<int> sheets = _sheetImages.keys.toList()..sort();
    return sheets;
  }

  @override
  void initState() {
    super.initState();
    futureExpressions = locator<AlternateGreetingsRepository>()
        .getCharacterExpressions(widget.characterId);
  }

  void _loadExpressions(List<ExpressionModel> expressions) {
    for (final ExpressionModel expression in expressions) {
      if (expression.sheet < 1) {
        continue;
      }
      final int index = kExpressionNames.indexOf(expression.name);
      if (index < 0) {
        continue;
      }
      final List<File?> slot = _sheetImages.putIfAbsent(
        expression.sheet,
        () => List<File?>.filled(kExpressionNames.length, null),
      );
      if (slot[index] == null) {
        slot[index] = File(expression.expressionImgPath);
      }
    }
    _savedSheets.addAll(_sheetImages.keys);
    final List<int> available = _availableSheets;
    _selectedSheet = _sheetImages.containsKey(widget.initialSheet)
        ? widget.initialSheet
        : (available.isNotEmpty ? available.first : null);
    _isLoaded = true;
  }

  Future<void> _uploadNewSheet() async {
    final int sheet = _availableSheets.isEmpty ? 1 : _availableSheets.last + 1;
    await _uploadZipForSheet(sheet);
  }

  Future<void> _uploadZipForSelectedSheet() async {
    final int? sheet = _selectedSheet;
    if (sheet == null) return;
    await _uploadZipForSheet(sheet);
  }

  Future<void> _uploadZipForSheet(int sheet) async {
    final FilePickerResult? result = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['zip'],
      withData: true,
    );
    if (result == null ||
        result.files.isEmpty ||
        result.files.first.bytes == null) {
      return;
    }

    try {
      final Directory tempDir = await getTemporaryDirectory();
      final List<File?> files = await extractExpressionSheetFiles(
        zipBytes: result.files.first.bytes!,
        tempDir: tempDir,
        sheet: sheet,
      );
      if (!files.any((File? file) => file != null)) {
        SnackbarService.showSnackbar(
          'No valid expression PNGs were found in the zip file.',
        );
        return;
      }
      if (!mounted) return;
      setState(() {
        _sheetImages[sheet] = files;
        _dirtySheets.add(sheet);
        _selectedSheet = sheet;
      });
    } catch (e) {
      SnackbarService.showSnackbar('Could not read the expression zip: $e');
    }
  }

  Future<void> _saveDirtySheets() async {
    if (_dirtySheets.isEmpty) {
      SnackbarService.showSnackbar('There are no changes to save.');
      return;
    }

    final List<int> sheets = _dirtySheets.toList()..sort();
    try {
      for (final int sheet in sheets) {
        final List<File?> files = _sheetImages[sheet]!;
        if (!files.any((File? file) => file != null)) {
          continue;
        }
        final List<ExpressionModel> expressions = await buildExpressionModels(
          files: files,
          characterId: widget.characterId,
          sheet: sheet,
        );
        await locator<AlternateGreetingsRepository>()
            .updateCharacterExpressionSheet(
              widget.characterId,
              expressions,
              sheet,
            );

        final Map<int, File> savedFiles = <int, File>{
          for (final ExpressionModel expression in expressions)
            kExpressionNames.indexOf(expression.name): File(
              expression.expressionImgPath,
            ),
        };
        _sheetImages[sheet] = List<File?>.generate(
          kExpressionNames.length,
          (int index) => savedFiles[index],
        );
        _savedSheets.add(sheet);
      }

      if (!mounted) return;
      setState(() {
        _dirtySheets.clear();
      });
      SnackbarService.showSnackbar('Expressions have been saved.');
    } catch (e) {
      SnackbarService.showSnackbar(e.toString());
    }
  }

  Future<void> _confirmDeleteSelectedSheet() async {
    final int? sheet = _selectedSheet;
    if (sheet == null) return;

    final bool? deleted = await showDialog<bool>(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text('Delete ${expressionSheetLabel(sheet)}'),
          content: Text(
            'Are you sure you want to delete ${expressionSheetLabel(sheet)}? '
            'This action cannot be undone.',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(false),
              child: const Text('Cancel'),
            ),
            TextButton(
              onPressed: () => Navigator.of(context).pop(true),
              style: TextButton.styleFrom(
                foregroundColor: Theme.of(context).colorScheme.error,
              ),
              child: const Text('Delete'),
            ),
          ],
        );
      },
    );

    if (deleted != true) return;

    try {
      if (_savedSheets.contains(sheet)) {
        await locator<AlternateGreetingsRepository>()
            .deleteCharacterExpressionSheet(widget.characterId, sheet);
      }
      if (!mounted) return;
      setState(() {
        _sheetImages.remove(sheet);
        _savedSheets.remove(sheet);
        _dirtySheets.remove(sheet);
        final List<int> available = _availableSheets;
        _selectedSheet = available.isEmpty ? null : available.first;
      });
      SnackbarService.showSnackbar('${expressionSheetLabel(sheet)} deleted.');
    } catch (e) {
      SnackbarService.showSnackbar(
        'An error occurred while deleting the expression sheet: $e',
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<List<ExpressionModel>>(
      future: futureExpressions,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        }
        if (snapshot.hasError) {
          return ErrorPage(errorException: snapshot.error);
        }

        final List<ExpressionModel> expressions = snapshot.data ?? [];
        if (!_isLoaded) {
          _loadExpressions(expressions);
        }

        return GestureDetector(
          onTap: () => FocusScope.of(context).unfocus(),
          child: Scaffold(
            appBar: AppBar(
              backgroundColor: Colors.transparent,
              elevation: 0,
              title: const Text('Edit Expressions'),
              centerTitle: true,
              actions: [
                IconButton(
                  tooltip: 'Add expression sheet',
                  onPressed: _isLoaded ? _uploadNewSheet : null,
                  icon: const Icon(Icons.add),
                ),
                FutureTextButton(
                  onPressed: _isLoaded && _dirtySheets.isNotEmpty
                      ? _saveDirtySheets
                      : null,
                  child: const Text('Save', style: TextStyle(fontSize: 18)),
                ),
              ],
            ),
            extendBodyBehindAppBar: true,
            body: SafeArea(
              child: _sheetImages.isEmpty
                  ? _buildEmptyState()
                  : Column(
                      children: [
                        Padding(
                          padding: const EdgeInsets.fromLTRB(20, 12, 20, 8),
                          child: InputDecorator(
                            decoration: const InputDecoration(
                              border: OutlineInputBorder(),
                              labelText: 'Expression Sheet',
                            ),
                            child: DropdownButtonHideUnderline(
                              child: DropdownButton<int>(
                                value: _selectedSheet,
                                isExpanded: true,
                                items: _availableSheets.map((int sheet) {
                                  final bool isDirty = _dirtySheets.contains(
                                    sheet,
                                  );
                                  return DropdownMenuItem<int>(
                                    value: sheet,
                                    child: Text(
                                      '${expressionSheetLabel(sheet)}'
                                      '${isDirty ? ' *' : ''}',
                                    ),
                                  );
                                }).toList(),
                                onChanged: (int? sheet) {
                                  if (sheet == null) return;
                                  setState(() {
                                    _selectedSheet = sheet;
                                  });
                                },
                              ),
                            ),
                          ),
                        ),
                        Expanded(child: _buildSelectedSheet()),
                      ],
                    ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildEmptyState() {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        FutureIconButton(
          onPressed: _uploadNewSheet,
          icon: const Icon(Icons.upload, size: 100),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Text(
            '''Upload a zip file containing an expression sheet.
Valid expressions are:

${kExpressionNames.join(', ')}

Keep the expressions in PNG format; the filenames must match the listed expressions exactly. You can add as many sheets as you want.''',
            textAlign: TextAlign.center,
            style: const TextStyle(height: 1.5, fontSize: 15),
          ),
        ),
      ],
    );
  }

  Widget _buildSelectedSheet() {
    final int? sheet = _selectedSheet;
    if (sheet == null) return _buildEmptyState();
    final List<File?> images = _sheetImages[sheet]!;

    return Column(
      children: [
        Expanded(
          child: GridView.count(
            crossAxisCount: 2,
            childAspectRatio: 1.0,
            mainAxisSpacing: 10,
            padding: const EdgeInsets.symmetric(horizontal: 20),
            children: List<Widget>.generate(kExpressionNames.length, (
              int index,
            ) {
              final File? file = images[index];
              return Column(
                children: [
                  Container(
                    width: gcPhotoWidth,
                    height: gcPhotoHeight,
                    decoration: BoxDecoration(
                      border: Border.all(
                        width: 1.5,
                        color: Theme.of(context).colorScheme.outline,
                      ),
                      image: file != null
                          ? DecorationImage(
                              image: FileImage(file),
                              fit: BoxFit.cover,
                            )
                          : null,
                    ),
                    child: file == null
                        ? const Center(
                            child: Icon(Icons.image_not_supported_outlined),
                          )
                        : null,
                  ),
                  const SizedBox(height: 10),
                  Text(kExpressionNames[index]),
                ],
              );
            }),
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 16),
          child: Column(
            children: [
              FutureButton(
                width: double.infinity,
                leadingIcon: const Icon(Icons.upload),
                onPressed: _uploadZipForSelectedSheet,
                child: Text('Replace ${expressionSheetLabel(sheet)}'),
              ),
              const SizedBox(height: 8),
              FutureButton(
                width: double.infinity,
                onPressed: _confirmDeleteSelectedSheet,
                child: Text('Delete ${expressionSheetLabel(sheet)}'),
              ),
              const SizedBox(height: 8),
              FutureButton(
                width: double.infinity,
                leadingIcon: const Icon(Icons.add),
                onPressed: _uploadNewSheet,
                child: const Text('Add another expression sheet'),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
