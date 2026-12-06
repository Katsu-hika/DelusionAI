import 'package:chatia_proj/core/locator.dart';
import 'package:chatia_proj/core/snackbar_service.dart';
import 'package:chatia_proj/materials/custom_text_button.dart';
import 'package:chatia_proj/materials/error_page.dart';
import 'package:chatia_proj/models/character.dart';
import 'package:chatia_proj/models/persona_list.dart';
import 'package:chatia_proj/repository/appsettings_repository.dart';
import 'package:chatia_proj/repository/character_repository.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class PersonaConfigPage extends StatefulWidget {
  const PersonaConfigPage({super.key});

  @override
  State<PersonaConfigPage> createState() => _PersonaConfigPageState();
}

class _PersonaConfigPageState extends State<PersonaConfigPage> {
  late Stream<PersonaList> personasStream;
  int? defaultPersonaId;


  @override
  void initState() {
    super.initState();
    personasStream = locator<CharacterRepository>().watchDefaultPersonaIdAndAllPersonas();
  }

  @override
  Widget build(BuildContext context){

    return Scaffold(
      appBar: AppBar(
        title: const Text("Personas Management"),
      ),
      body: StreamBuilder<PersonaList>(
        stream: personasStream,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError) {
            return ErrorPage(errorException: snapshot.error,);
          }

          final personas = snapshot.data!.personas;
          defaultPersonaId = snapshot.data!.defaultPersonaId;

          if (personas.isEmpty) {
            return const Center(
              child: Text("No personas found."),
            );
          }

          return ListView.builder(
            itemCount: personas.length,
            itemBuilder: (context, index) {
              final persona = personas[index];
              if(persona.id != defaultPersonaId){
                return _PersonaTile(
                  character: persona,
                  isDefault: false,
                  onDefault: _onDefault,
                  onEdit: () => locator<GoRouter>().go('/config/personas/edit/${persona.id}'),
                  onDelete: _onDelete,
                );
              } else {
                return _PersonaTile(
                  character: persona,
                  isDefault: true,
                  onEdit: () => locator<GoRouter>().go('/config/personas/edit/${persona.id}'),
                  onDelete: _onDelete,
                );
              }
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => locator<GoRouter>().go("/config/personas/newpersona"),
        child: const Icon(Icons.add),
      ),
    );
  }

  Future _onDefault(Character persona) async{
    if(persona.id == null) return;
    await locator<AppsettingsRepository>().setDefaultPersona(persona.id!);
    SnackbarService.showSnackbar("${persona.name} (ID ${persona.id!}) setted to default");
  }

  Future _onDelete(Character persona) async{
    if(persona.id == null) return;
    await locator<CharacterRepository>().deleteCharacter(persona.id!);
    SnackbarService.showSnackbar("${persona.name} (ID ${persona.id!}) deleted");
  }
}

class _PersonaTile extends StatefulWidget {
  final Character character;
  final bool isDefault;
  final void Function(Character)? onDefault;
  final void Function() onEdit;
  final void Function(Character) onDelete;

  const _PersonaTile({
    required this.character,
    required this.isDefault,
    this.onDefault,
    required this.onEdit,
    required this.onDelete,
  });

  @override
  State<_PersonaTile> createState() => _PersonaTileState();
}

class _PersonaTileState extends State<_PersonaTile> {
  bool _isExpanded = false;

  Future<void> _confirmDelete() async {
    final shouldRemove = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("Confirm delete"),
        content: Text(
          'Removing the persona ${widget.character.name} will automatically delete all conversations linked to it. Do you really want to remove ${widget.character.name}?',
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
            child: const Text('Remove'),
          ),
        ],
      ),
    );

    if (shouldRemove == true) {
      widget.onDelete(widget.character);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
      child: Column(
        children: [
          ListTile(
            title: Text(widget.isDefault ? "${widget.character.name} [Default]" : widget.character.name),
            trailing: Icon(
              _isExpanded ? Icons.expand_less : Icons.expand_more,
            ),
            onTap: () {
              setState(() {
                _isExpanded = !_isExpanded;
              });
            },
          ),
          AnimatedCrossFade(
            firstChild: const SizedBox.shrink(),
            secondChild: Padding(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                spacing: 12,
                children: [
                  const SizedBox(height:12),
                  Text(widget.character.description ?? "[Empty]"),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    spacing: 8,
                    children: [
                      FutureTextButton(
                        onPressed: widget.isDefault ? null : () async => widget.onDefault!(widget.character),
                        child: const Text("Make Default"),
                      ),
                      TextButton(
                        onPressed: () => widget.onEdit(),
                        child: const Text("Edit"),
                      ),
                      FutureTextButton(
                        onPressed: () async { 
                          widget.isDefault 
                            ? SnackbarService.showSnackbar("You can't remove this profile while it's default.") 
                            : _confirmDelete();
                        },
                        child: const Text("Delete", style: TextStyle(color: Colors.red)),
                      )
                    ],
                  ),
                ],
              ),
            ),
            crossFadeState: _isExpanded
                ? CrossFadeState.showSecond
                : CrossFadeState.showFirst,
            duration: const Duration(milliseconds: 200),
          ),
        ],
      ),
    );
  }
}
