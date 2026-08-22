import 'package:chatia_proj/core/locator.dart';
import 'package:chatia_proj/core/snackbar_service.dart';
import 'package:chatia_proj/materials/custom_text_button.dart';
import 'package:chatia_proj/materials/error_page.dart';
import 'package:chatia_proj/materials/input_dialog.dart';
import 'package:chatia_proj/models/tag.dart';
import 'package:chatia_proj/repository/characters_tag_repository.dart';
import 'package:flutter/material.dart';

class TagListPage extends StatefulWidget {
  const TagListPage({super.key});

  @override
  State<TagListPage> createState() => _TagListPageState();
}

class _TagListPageState extends State<TagListPage> {
  late Stream<List<Tag>> tagsStream;
  final TextEditingController _tagController = TextEditingController();

  @override
  void initState(){
    super.initState();
    tagsStream = locator<CharacterTagsRepository>().watchAllTags();
  }

  @override
  void dispose(){
    super.dispose();
    _tagController.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Tags List"),
      ),
      body: SafeArea(
        child: StreamBuilder(
          stream: tagsStream, 
          builder: (context, snapshot){
            if(snapshot.connectionState == ConnectionState.waiting){
              return const Center(child: CircularProgressIndicator());
            }
            if(snapshot.hasError){
              return ErrorPage(errorException: snapshot.error,);
            }

            final tags = snapshot.data ?? [];
            if(tags.isEmpty){
              return const Center(child: Text("You don't have any saved tags."));
            }
            return tagList(tags);
          }
        )
      ),
      floatingActionButton: FloatingActionButton(
        child: const Icon(Icons.add),
        onPressed: () => _showCreateTagDialog(),
      ),
    );
  }

  Widget tagList(List<Tag> tags){
    return ListView.builder(
      itemCount: tags.length,
      itemBuilder: (context, index){
        return ListTile(
          title: Text(tags[index].name),
          trailing: Row(
            mainAxisSize: MainAxisSize.min,
            spacing: 5,
            children: [
              IconButton(
                onPressed: () async => _showEditTagDialog(tags[index]),
                icon: const Icon(Icons.edit),
              ),
              IconButton(
                onPressed: () async => _showDeleteTagDialog(tags[index]),
                icon: const Icon(Icons.delete, color: Colors.red),
              )
            ],
          ),
        );
      }
    );
  }

  void _showCreateTagDialog(){
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return CustomInputDialog(
          title: "Create Tag", 
          labelText: "Tag Name", 
          onConfirm: (value) async {
            if(value.isEmpty) return SnackbarService.showSnackbar('Please enter a tag name');
            await _saveTag(value);
            if(context.mounted){
              Navigator.of(context).pop();
              SnackbarService.showSnackbar("Tag created");
            }
          }
        );
      }
    );
  }

  void _showEditTagDialog(Tag tag){
    showDialog(
      context: context, 
      builder: (BuildContext context){
        return CustomInputDialog(
          title: "Edit Tag",
          labelText: "Tag Name",
          initialValue: tag.name,
          onConfirm: (value) async{
            if(value.isEmpty) return SnackbarService.showSnackbar("Please enter a tag name");
            await _updateTagName(tag, value);
            if(context.mounted){
              Navigator.of(context).pop();
              SnackbarService.showSnackbar("Tag updated");
            }
          },
        );
      }
    );
  }

  void _showDeleteTagDialog(Tag tag){
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Delete Tag'),
          content: Text(
            'Are you sure you want to delete "${tag.name}"?',
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
              },
              child: const Text('Cancel'),
            ),
            FutureTextButton(
              onPressed: () async{
                await _deleteTag(tag.id!);
                if(context.mounted){
                  Navigator.of(context).pop();
                  SnackbarService.showSnackbar("Tag removed");
                }
              },
              child: const Text('Delete', style: TextStyle(color: Colors.red),),
            ),
          ],
        );
      },
    );
  }

  Future<int> _saveTag(String tagName) async{
    final newTag = Tag(name: tagName);
    final tagId = await locator<CharacterTagsRepository>().saveTag(newTag);
    return tagId;
  }

  Future<void> _updateTagName(Tag tag, String newTagName) async{
    final updatedTag = Tag(id: tag.id!, name: newTagName);
    await locator<CharacterTagsRepository>().updateTag(updatedTag);
  }

  Future<void> _deleteTag(int tagId) async{
    await locator<CharacterTagsRepository>().deleteTag(tagId);
  }
}