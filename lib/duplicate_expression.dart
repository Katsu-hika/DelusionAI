import 'package:chatia_proj/core/locator.dart';
import 'package:chatia_proj/materials/error_page.dart';
import 'package:chatia_proj/repository/character_repository.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

/*TODO página para reutilizar as expressões de outros cenários sem precisar reupá-las. Isso ajuda a consumir menos espaço de armazenamento.
Entretanto isso advém com um problema. Se você deletar as expressões no cenário que está copiando, ele deletará também no cenário original e todos os outros que estiverem utilizando.
Para evitar esse problema, é necessário ter uma flag indicando que as expressões estão sendo utilizadas em outros lugares, assim podemos dar um tratamento diferente nesse caso.
Exemplo(Cenario B e Cenario C copia expressões do Cenario A -> Cenario B e Cenario C ao copiar as expressoes recebem a flag de que suas expressoes sao copiadas do Cenario A)
O problema(Cenario A teria que ser notificado de que suas expressoes foram copiadas e teria que receber uma flag tbm. Isso seria uma bagunça).

TODO Pense em soluções melhores, por enquanto isso ficará desativado.
*/

class DuplicateExpression extends StatelessWidget {
  final int vnScenarioId;
  const DuplicateExpression({super.key, required this.vnScenarioId});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Pick Expressions from Character"),
      ),
      body: SafeArea(
        child: FutureBuilder(
          future: locator<CharacterRepository>().getCharactersWithExpressions(), 
          builder: (context, snapshot) {
            if(snapshot.connectionState == ConnectionState.waiting){
              return const Center(
                child: CircularProgressIndicator(),
              );
            }
            if(snapshot.hasError){
              return ErrorPage(
                errorException: snapshot.error,
              );
            }
            final data = snapshot.data ?? [];
            if (data.isEmpty){
              return const Center(
                child: Text("There are no expressions to copy.")
              );
            }
            return ListView.builder(
              itemCount: data.length,
              itemBuilder: (context, index) {
                for(var visualNovelScenario in data[index].visualNovelScenarios!){
                  return ListTile(
                    title: Text("${data[index].name} -> scenario: ${visualNovelScenario.scenarioSummary ?? "[Empty]"}"),
                    onTap: () {
                      context.pop(visualNovelScenario.expressions);
                    }
                  );
                }
                return null;
              },
            );
          }
        )
      ),
    );
  }
}