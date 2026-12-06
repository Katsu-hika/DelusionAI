import 'package:chatia_proj/database/database.dart';
import 'package:chatia_proj/models/expression.dart';
import 'package:chatia_proj/models/visual_novel_greeting.dart';
import 'package:drift/drift.dart';

class Character {
  final int? id;
  final String name;
  final String? description;
  final String? exampleDialogue;
  final String? photoPath;
  final String? bannerPath;
  final bool isPersona;
  final List<VisualNovelScenarioModel>? visualNovelScenarios;
  final List<ExpressionModel>? expressions;

  Character({
    this.id,
    required this.name,
    this.description,
    this.exampleDialogue,
    this.photoPath,
    this.bannerPath,
    required this.isPersona,
    this.visualNovelScenarios,
    this.expressions,
  });
}

extension CharacterExtension on Character {
  CharactersCompanion toCompanion() {
    return CharactersCompanion(
      id: id == null ? const Value.absent() : Value(id!),
      name: Value(name),
      description: Value(description),
      exampleDialogue: Value(exampleDialogue),
      photoPath: Value(photoPath),
      bannerPath: Value(bannerPath),
      isPersona: Value(isPersona),
    );
  }
}
