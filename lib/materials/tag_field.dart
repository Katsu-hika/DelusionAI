import 'package:chatia_proj/core/locator.dart';
import 'package:chatia_proj/materials/future_button.dart';
import 'package:chatia_proj/materials/future_icon_button.dart';
import 'package:chatia_proj/models/character_tag.dart';
import 'package:chatia_proj/models/tag.dart';
import 'package:chatia_proj/models/tagstate.dart';
import 'package:chatia_proj/repository/characters_tag_repository.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class TagField extends StatefulWidget {
  final int characterId;
  const TagField({super.key, required this.characterId});

  @override
  State<TagField> createState() => _TagFieldState();
}

class _TagFieldState extends State<TagField> {
  final tagRepository = locator<CharacterTagsRepository>();

  @override
  Widget build(BuildContext context) {
    return Row(
      //tags vem pra cá
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Expanded(
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: StreamBuilder<List<Tag>>(
              stream: tagRepository.watchAllTagsFromCharacter(widget.characterId),
              builder: (context, snapshot){
                if(snapshot.connectionState == ConnectionState.waiting){
                  return const Center(child: CircularProgressIndicator(),);
                }
                if(snapshot.hasError){
                  return const Center(child: Text("Error mounting the character tags"));
                }
                final characterTags = snapshot.data ?? [];
                if(characterTags.isEmpty){
                  return const Text("");
                }
                return Wrap(
                  spacing: 1.0, //espaço horizontal entre o texto e a virgula/próximo texto
                  runSpacing: 4.0, //espaço se o wrap precisar quebrar a linha
                  crossAxisAlignment: WrapCrossAlignment.start,
                  children: [
                    for(int i = 0; i < characterTags.length; i++)
                      Text(
                        // Adiciona a virgula se não for o último elemento
                        i == characterTags.length - 1
                          ? characterTags[i].name
                          : '${characterTags[i].name}, ', 
                        style: TextStyle(
                          color: Theme.of(context).listTileTheme.subtitleTextStyle?.color,
                          fontSize: 14,
                        ),
                      ),
                  ],
                );
              }
            ),
          ),
        ),
        FutureIconButton(
          onPressed: () async => await _abrirJanelaDeTags(context, tagRepository, widget.characterId),
          icon: const Icon(Icons.add_circle, size: 20),
        ),
      ],
    );
  }
}

Future<void> _abrirJanelaDeTags(BuildContext context, CharacterTagsRepository tagRepository, int characterId) async{
  ValueNotifier<String?> search = ValueNotifier(null);

  showModalBottomSheet(
    context: context,
    isScrollControlled: true, // Permite que a janela suba quando o teclado abrir
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
    ),
    builder: (context) {
      // O StatefulBuilder é o segredo para atualizar a lista dentro do modal
      return StatefulBuilder(
        builder: (BuildContext context, StateSetter setStateModal) {
          final alturaFixaModal = MediaQuery.of(context).size.height * 0.5;
          return Padding(
            padding: EdgeInsets.only(
              top: 20,
              left: 10,
              right: 10,
              // Ajusta o espaçamento inferior para o teclado não cobrir o conteúdo
              bottom: MediaQuery.of(context).viewInsets.bottom + 20,
            ),
            child: SizedBox(
              height: alturaFixaModal,
              child: StreamBuilder<List<TagState>>(
                stream: tagRepository.watchCharacterTagsState(characterId), 
                builder: (context, snapshot){
                  if(snapshot.connectionState == ConnectionState.waiting){
                    return const Center(child: CircularProgressIndicator(),);
                  }
                  if(snapshot.hasError){
                    return Center(child: Text("An error occurred:\n${snapshot.error}"),);
                  }
                  final tags = snapshot.data ?? [];
                  // Lista que será filtrada na pesquisa
                  List<TagState> tagsFiltradas = List.from(tags);

                  return Column(
                    children: [
                      // Barra superior de arrastar (estética)
                      Container(
                        width: 40,
                        height: 5,
                        margin: const EdgeInsets.only(bottom: 20),
                        decoration: BoxDecoration(
                          color: Colors.grey[300],
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      Text(
                        'Select Tags',
                        style: Theme.of(context).textTheme.titleLarge,
                      ),
                      const SizedBox(height: 15),
                      Row(
                        spacing: 5,
                        children: [
                          // Campo de Pesquisa
                          Expanded(
                            child: TextField(
                              decoration: InputDecoration(
                                hintText: 'Search tag...',
                                prefixIcon: const Icon(Icons.search),
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                contentPadding: const EdgeInsets.symmetric(horizontal: 10),
                              ),
                              onChanged: (busca) {
                                search.value = busca;
                              },
                            ),
                          ),
                          FutureButton(
                            onPressed: () async => locator<GoRouter>().go("/config/tags"),
                            buttonStyle: ElevatedButton.styleFrom(
                              backgroundColor: Theme.of(context).colorScheme.primary,
                              foregroundColor: Theme.of(context).colorScheme.onPrimary,
                              shape: const RoundedRectangleBorder(
                                borderRadius: BorderRadius.all(Radius.zero)
                              ),
                            ),
                            leadingIcon: const Icon(Icons.add),
                            child: const Text("New"),
                          )
                        ],
                      ),
                      const SizedBox(height: 20),

                      // Lista de Tags ou Mensagem de "Vazio"
                      Expanded(
                        child: tags.isEmpty
                          ? const Padding(
                              padding: EdgeInsets.symmetric(vertical: 30),
                              child: Text(
                                'There are no tags available for the character.',
                                style: TextStyle(color: Colors.grey, fontSize: 16),
                              ),
                            )
                          : ValueListenableBuilder<String?>(
                              valueListenable: search, 
                              builder: (context, searchValue, _){
                                if(searchValue == null || searchValue.isEmpty){
                                  tagsFiltradas = tags;
                                }
                                else{
                                  tagsFiltradas = tags
                                    .where(
                                      (tag) => tag.name.toLowerCase().contains(searchValue.toLowerCase()),
                                    ).toList();
                                }

                                if(tagsFiltradas.isEmpty){
                                  return const Padding(
                                    padding: EdgeInsets.symmetric(vertical: 30),
                                    child: Text(
                                      'No tags found.',
                                      style: TextStyle(color: Colors.grey),
                                    ),
                                  );
                                }
                                return ListView.builder(
                                  itemCount: tagsFiltradas.length,
                                  itemBuilder: (context, index) {
                                    final tag = tagsFiltradas[index];
                                    return ListTile(
                                      title: Text(tag.name),
                                      leading: tag.characterTagId != null
                                        ? Icon(Icons.tag, color: Theme.of(context).colorScheme.primary)
                                        : const Icon(Icons.tag),
                                      onTap: () async {
                                        if(tag.characterTagId == null){
                                          await _addTagToCharacter(tag.tagId, characterId);
                                        }
                                        else{
                                          await _removeTagFromCharacter(tag.characterTagId!);
                                        }
                                      },
                                    );
                                  },
                                );
                              }
                            ),
                      )
                    ]
                  );
                }
              )
            ),
          );
        },
      );
    },
  );
}

Future<void> _removeTagFromCharacter(int characterTagId) async {
  await locator<CharacterTagsRepository>().removeCharacterTag(characterTagId);
}

Future<int> _addTagToCharacter(int tagId, int characterId) async {
  final characterTag = CharacterTag(characterId: characterId, tagId: tagId);
  final characterTagId = await locator<CharacterTagsRepository>().addTagToCharacter(characterTag);
  return characterTagId;
}
