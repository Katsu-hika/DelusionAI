import 'package:chatia_proj/core/locator.dart';
import 'package:chatia_proj/materials/error_page.dart';
import 'package:chatia_proj/models/character.dart';
import 'package:chatia_proj/repository/character_repository.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

/*
TODO: This old screen used to reuse expressions from other scenarios. It is
kept compiling after expressions moved to characters. It is not linked from the
current UI and can be repurposed or removed later.
*/
class DuplicateExpression extends StatelessWidget {
  final int vnScenarioId;
  const DuplicateExpression({super.key, required this.vnScenarioId});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Pick Expressions from Character")),
      body: SafeArea(
        child: FutureBuilder<List<Character>>(
          future: locator<CharacterRepository>().getCharactersWithExpressions(),
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const Center(child: CircularProgressIndicator());
            }
            if (snapshot.hasError) {
              return ErrorPage(errorException: snapshot.error);
            }
            final List<Character> data = snapshot.data ?? [];
            if (data.isEmpty) {
              return const Center(
                child: Text("There are no expressions to copy."),
              );
            }
            return ListView.builder(
              itemCount: data.length,
              itemBuilder: (context, index) {
                final Character character = data[index];
                return ListTile(
                  title: Text(character.name),
                  subtitle: Text(
                    '${character.expressions?.length ?? 0} expression images',
                  ),
                  onTap: () => context.pop(character.expressions),
                );
              },
            );
          },
        ),
      ),
    );
  }
}
