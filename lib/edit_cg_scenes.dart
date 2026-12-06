import 'dart:io';

import 'package:chatia_proj/core/cg_scenes.dart';
import 'package:chatia_proj/core/locator.dart';
import 'package:chatia_proj/core/snackbar_service.dart';
import 'package:chatia_proj/materials/error_page.dart';
import 'package:chatia_proj/models/cg_scene.dart';
import 'package:chatia_proj/repository/alternate_greetings_repository.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

class EditCgScenesPage extends StatefulWidget {
  final int vnScenarioId;

  const EditCgScenesPage({super.key, required this.vnScenarioId});

  @override
  State<EditCgScenesPage> createState() => _EditCgScenesPageState();
}

class _EditCgScenesPageState extends State<EditCgScenesPage> {
  late Future<List<CgSceneModel>> _cgScenesFuture;

  @override
  void initState() {
    super.initState();
    _reloadCgScenes();
  }

  void _reloadCgScenes() {
    _cgScenesFuture = locator<AlternateGreetingsRepository>().getCgScenes(
      widget.vnScenarioId,
    );
  }

  void _refresh() {
    setState(() {
      _reloadCgScenes();
    });
  }

  Future<void> _addCgScene(List<CgSceneModel> cgScenes) async {
    final _CgSceneFormResult? result = await showDialog<_CgSceneFormResult>(
      context: context,
      builder: (BuildContext context) {
        return _CgSceneDialog(
          existingNames: cgScenes.map((CgSceneModel cg) => cg.name).toList(),
        );
      },
    );
    if (result == null) {
      return;
    }

    final String? validationError = validateCgSceneName(
      result.name,
      existingNames: cgScenes.map((CgSceneModel cg) => cg.name),
    );
    if (validationError != null) {
      SnackbarService.showSnackbar(validationError);
      return;
    }
    if (result.image == null) {
      SnackbarService.showSnackbar('Please choose an image for the CG scene.');
      return;
    }

    String? savedImagePath;
    try {
      savedImagePath = await _saveCgSceneImage(result.image!);
      await locator<AlternateGreetingsRepository>().saveCgScene(
        CgSceneModel(
          vnScenarioId: widget.vnScenarioId,
          name: result.name.trim(),
          imagePath: savedImagePath,
        ),
      );
      if (!mounted) return;
      _refresh();
      SnackbarService.showSnackbar('CG scene added.');
    } catch (e) {
      if (savedImagePath != null) {
        await _deleteFileIfExists(savedImagePath);
      }
      SnackbarService.showSnackbar('Could not add the CG scene: $e');
    }
  }

  Future<void> _editCgScene(
    CgSceneModel cgScene,
    List<CgSceneModel> cgScenes,
  ) async {
    final _CgSceneFormResult? result = await showDialog<_CgSceneFormResult>(
      context: context,
      builder: (BuildContext context) {
        return _CgSceneDialog(
          existing: cgScene,
          existingNames: cgScenes.map((CgSceneModel cg) => cg.name).toList(),
        );
      },
    );
    if (result == null) {
      return;
    }

    final String? validationError = validateCgSceneName(
      result.name,
      existingNames: cgScenes.map((CgSceneModel cg) => cg.name),
      currentName: cgScene.name,
    );
    if (validationError != null) {
      SnackbarService.showSnackbar(validationError);
      return;
    }

    String? newImagePath;
    try {
      String imagePath = cgScene.imagePath;
      if (result.image != null) {
        newImagePath = await _saveCgSceneImage(result.image!);
        imagePath = newImagePath;
      }
      await locator<AlternateGreetingsRepository>().updateCgScene(
        CgSceneModel(
          id: cgScene.id,
          vnScenarioId: cgScene.vnScenarioId,
          name: result.name.trim(),
          imagePath: imagePath,
        ),
      );
      if (!mounted) return;
      _refresh();
      SnackbarService.showSnackbar('CG scene updated.');
    } catch (e) {
      if (newImagePath != null) {
        await _deleteFileIfExists(newImagePath);
      }
      SnackbarService.showSnackbar('Could not update the CG scene: $e');
    }
  }

  Future<void> _confirmDeleteCgScene(CgSceneModel cgScene) async {
    final bool? confirmed = await showDialog<bool>(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Delete CG Scene'),
          content: Text(
            'Are you sure you want to delete "${cgScene.name}"? '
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

    if (confirmed != true || cgScene.id == null) {
      return;
    }

    try {
      await locator<AlternateGreetingsRepository>().deleteCgScene(cgScene.id!);
      if (!mounted) return;
      _refresh();
      SnackbarService.showSnackbar('CG scene deleted.');
    } catch (e) {
      SnackbarService.showSnackbar('Could not delete the CG scene: $e');
    }
  }

  Future<String> _saveCgSceneImage(File image) async {
    final Directory directory = await getApplicationDocumentsDirectory();
    final String extension = p.extension(image.path);
    final String safeExtension = extension.isEmpty ? '.png' : extension;
    final String fileName =
        'cg_${DateTime.now().microsecondsSinceEpoch}_${p.basenameWithoutExtension(image.path)}$safeExtension';
    final String finalPath = p.join(directory.path, fileName);
    await image.copy(finalPath);
    return finalPath;
  }

  Future<void> _deleteFileIfExists(String path) async {
    try {
      final File file = File(path);
      if (await file.exists()) {
        await file.delete();
      }
    } catch (e) {
      debugPrint('Could not delete CG image $path: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<List<CgSceneModel>>(
      future: _cgScenesFuture,
      builder: (context, snapshot) {
        final List<CgSceneModel> cgScenes = snapshot.data ?? const [];
        return Scaffold(
          appBar: AppBar(title: const Text('CG Scenes')),
          body: _buildBody(snapshot, cgScenes),
          floatingActionButton:
              snapshot.connectionState == ConnectionState.waiting
              ? null
              : FloatingActionButton.extended(
                  onPressed: () => _addCgScene(cgScenes),
                  icon: const Icon(Icons.add_photo_alternate_outlined),
                  label: const Text('Add CG'),
                ),
        );
      },
    );
  }

  Widget _buildBody(
    AsyncSnapshot<List<CgSceneModel>> snapshot,
    List<CgSceneModel> cgScenes,
  ) {
    if (snapshot.connectionState == ConnectionState.waiting) {
      return const Center(child: CircularProgressIndicator());
    }
    if (snapshot.hasError) {
      return ErrorPage(errorException: snapshot.error);
    }
    if (cgScenes.isEmpty) {
      return const Center(
        child: Padding(
          padding: EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.photo_library_outlined, size: 64),
              SizedBox(height: 12),
              Text(
                'No CG scenes created for this visual novel yet.\n'
                'Tap "Add CG" to upload one.',
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.fromLTRB(12, 8, 12, 88),
      itemCount: cgScenes.length,
      itemBuilder: (context, index) {
        final CgSceneModel cgScene = cgScenes[index];
        return Card(
          margin: const EdgeInsets.only(bottom: 12),
          child: ListTile(
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 12,
              vertical: 8,
            ),
            leading: SizedBox(
              width: 72,
              height: 72,
              child: ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: Image.file(
                  File(cgScene.imagePath),
                  fit: BoxFit.cover,
                  cacheWidth: 200,
                  errorBuilder: (context, error, stackTrace) {
                    return const ColoredBox(
                      color: Colors.black12,
                      child: Icon(Icons.broken_image_outlined),
                    );
                  },
                ),
              ),
            ),
            title: Text(
              cgScene.name,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
            subtitle: const Text('Tap to edit'),
            onTap: () => _editCgScene(cgScene, cgScenes),
            trailing: IconButton(
              tooltip: 'Delete CG scene',
              icon: const Icon(Icons.delete_outline),
              onPressed: () => _confirmDeleteCgScene(cgScene),
            ),
          ),
        );
      },
    );
  }
}

class _CgSceneFormResult {
  final String name;
  final File? image;

  const _CgSceneFormResult({required this.name, this.image});
}

class _CgSceneDialog extends StatefulWidget {
  final CgSceneModel? existing;
  final List<String> existingNames;

  const _CgSceneDialog({this.existing, required this.existingNames});

  @override
  State<_CgSceneDialog> createState() => _CgSceneDialogState();
}

class _CgSceneDialogState extends State<_CgSceneDialog> {
  late final TextEditingController _nameController;
  final ImagePicker _imagePicker = ImagePicker();
  File? _pickedImage;
  String? _errorText;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(text: widget.existing?.name ?? '');
  }

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  File? get _previewFile {
    if (_pickedImage != null) {
      return _pickedImage;
    }
    if (widget.existing != null) {
      return File(widget.existing!.imagePath);
    }
    return null;
  }

  Future<void> _pickImage() async {
    final XFile? picked = await _imagePicker.pickImage(
      source: ImageSource.gallery,
    );
    if (picked == null || !mounted) {
      return;
    }
    setState(() {
      _pickedImage = File(picked.path);
      _errorText = null;
    });
  }

  void _submit() {
    final String? validationError = validateCgSceneName(
      _nameController.text,
      existingNames: widget.existingNames,
      currentName: widget.existing?.name,
    );
    if (validationError != null) {
      setState(() {
        _errorText = validationError;
      });
      return;
    }
    if (widget.existing == null && _pickedImage == null) {
      setState(() {
        _errorText = 'Please choose an image for the CG scene.';
      });
      return;
    }

    Navigator.of(context).pop(
      _CgSceneFormResult(
        name: _nameController.text.trim(),
        image: _pickedImage,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final File? previewFile = _previewFile;
    final bool isEditing = widget.existing != null;
    return AlertDialog(
      title: Text(isEditing ? 'Edit CG Scene' : 'New CG Scene'),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TextField(
              controller: _nameController,
              autofocus: true,
              textInputAction: TextInputAction.done,
              decoration: InputDecoration(
                border: const OutlineInputBorder(),
                labelText: 'Name',
                hintText: 'E.g. Beach sunset',
                errorText: _errorText,
              ),
              onChanged: (_) {
                if (_errorText != null) {
                  setState(() {
                    _errorText = null;
                  });
                }
              },
              onSubmitted: (_) => _submit(),
            ),
            const SizedBox(height: 16),
            Container(
              height: 180,
              width: double.infinity,
              clipBehavior: Clip.antiAlias,
              decoration: BoxDecoration(
                border: Border.all(
                  color: Theme.of(context).colorScheme.outline,
                ),
                borderRadius: BorderRadius.circular(8),
              ),
              child: previewFile == null
                  ? const Center(child: Icon(Icons.image_outlined, size: 48))
                  : Image.file(
                      previewFile,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) {
                        return const Center(
                          child: Icon(Icons.broken_image_outlined, size: 48),
                        );
                      },
                    ),
            ),
            const SizedBox(height: 8),
            OutlinedButton.icon(
              onPressed: _pickImage,
              icon: const Icon(Icons.photo_library_outlined),
              label: Text(isEditing ? 'Replace image' : 'Choose image'),
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('Cancel'),
        ),
        TextButton(onPressed: _submit, child: const Text('Save')),
      ],
    );
  }
}
