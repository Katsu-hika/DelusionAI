import 'package:chatia_proj/models/character.dart';

class PersonaList {
  final int? defaultPersonaId;
  final List<Character> personas;

  const PersonaList({
    required this.defaultPersonaId, 
    required this.personas
  });
}