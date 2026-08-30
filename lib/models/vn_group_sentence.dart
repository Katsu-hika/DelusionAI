import 'dart:io';

/// Each sentence of a message on the chat.
class VnGroupSentence{
  final String name;
  final bool isPersona;
  final String sentence;
  File? expression;

  VnGroupSentence({
    required this.name,
    required this.isPersona, 
    required this.sentence, 
    this.expression,
  });
}
