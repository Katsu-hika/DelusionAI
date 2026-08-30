import 'dart:io';

import 'package:chatia_proj/models/vn_group_sentence.dart';
import 'package:flutter/material.dart';

class VnGroupCharacterSpriteController extends ChangeNotifier {
  final List<String> characterNames;
  final List<VnGroupSentence> _vnSentences = [];
  int _currentIndex = 0;

  // Per-character persistent state.
  // A character's sprite can never leave the screen once it first appears,
  // so these are only ever updated (never reset back to null/false).
  File? _expression0;
  File? _expression1;
  bool _appeared0 = false;
  bool _appeared1 = false;
  int _speakingIndex = -1; // -1 = nobody from the group is speaking

  VnGroupCharacterSpriteController({
    required this.characterNames
  }) : assert(characterNames.length == 2, 'A group chat expects exactly 2 characters.');

  List<VnGroupSentence> get vnSentences => _vnSentences;
  int get currentIndex => _currentIndex;

  List<String> get names => characterNames;

  /// Last loaded sprite of each character. Never cleared once set.
  File? get expression0 => _expression0;
  File? get expression1 => _expression1;

  /// Whether each character already made their first speech. Once true, it
  /// never goes back to false.
  bool get appeared0 => _appeared0;
  bool get appeared1 => _appeared1;

  /// 0 = character 0 is speaking, 1 = character 1 is speaking,
  /// -1 = nobody (narration / NPC / the user).
  int get speakingIndex => _speakingIndex;

  /// Restores the "last loaded sprite" and "has appeared" state from a full
  /// chat log, ignoring the last [excludeLast] sentences (the message that is
  /// currently on screen).
  ///
  /// Used when the page is (re)opened so characters that already spoke keep
  /// their sprite on screen, and when toggling nude so both characters reload
  /// the new sprite variant even when the current message doesn't contain them.
  /// For a brand new chat the current message is the only one, so nothing is
  /// seeded and sprites only appear when each character makes their first
  /// speech.
  void seedState(List<VnGroupSentence> fullLog, {int excludeLast = 0}) {
    final end = fullLog.length - excludeLast;
    for (int i = 0; i < end && i < fullLog.length; i++) {
      final sentence = fullLog[i];
      if (sentence.name == characterNames[0]) {
        _appeared0 = true;
        if (sentence.expression != null) _expression0 = sentence.expression;
      } else if (sentence.name == characterNames[1]) {
        _appeared1 = true;
        if (sentence.expression != null) _expression1 = sentence.expression;
      }
    }
    notifyListeners();
  }

  /// Método para inicializar com uma lista padrão (opcional)
  void setVnExpressions(List<VnGroupSentence> newVnSentences) {
    _vnSentences.clear();
    _vnSentences.addAll(newVnSentences);
    _currentIndex = 0;
    _updateState();
  }

  /// Chama o próximo sprite
  void next(){
    if(_vnSentences.isEmpty) return;
    if(_currentIndex + 1 < _vnSentences.length){
      _currentIndex = _currentIndex + 1;
      _updateState();
    }
  }

  // Método que a página pai poderá chamar
  void changeImageIndex(int index) {
    final maxIndex = _vnSentences.isEmpty ? 0 : _vnSentences.length - 1;
    _currentIndex = index.clamp(0, maxIndex).toInt();
    _updateState();
  }

  /// Recalculates who is speaking and the last loaded sprite of each character
  /// based on the sentence currently at [_currentIndex].
  void _updateState() {
    if(_vnSentences.isEmpty){
      _speakingIndex = -1;
      notifyListeners();
      return;
    }

    final String currentName = _vnSentences[_currentIndex].name;

    if(currentName == characterNames[0]){
      _speakingIndex = 0;
      _appeared0 = true;
    }
    else if(currentName == characterNames[1]){
      _speakingIndex = 1;
      _appeared1 = true;
    }
    else{
      // Narration (empty name), NPC or the user: nobody from the group speaks.
      _speakingIndex = -1;
    }

    // Keep each character's sprite as the last one they loaded in this message.
    for(int i = 0; i <= _currentIndex && i < _vnSentences.length; i++){
      final sentence = _vnSentences[i];
      if(sentence.name == characterNames[0] && sentence.expression != null){
        _expression0 = sentence.expression;
      }
      else if(sentence.name == characterNames[1] && sentence.expression != null){
        _expression1 = sentence.expression;
      }
    }

    notifyListeners();
  }
}

class VnGroupCharacterSprite extends StatefulWidget {
  final VnGroupCharacterSpriteController controller;
  
  const VnGroupCharacterSprite({super.key, required this.controller});

  @override
  State<VnGroupCharacterSprite> createState() => _VnGroupCharacterSpriteState();

}

class _VnGroupCharacterSpriteState extends State<VnGroupCharacterSprite> {
  // Height of the sprites relative to the screen height. Slightly smaller than
  // the individual chat (0.85) so the heads stay below the app bar in landscape.
  static const double _spriteHeightFactor = 0.80;

  @override
  void initState() {
    super.initState();
    widget.controller.addListener(_onControllerUpdate);
  }

  void _onControllerUpdate(){
    if(mounted){
      setState((){});
    }
  }

  @override
  void dispose(){
    widget.controller.removeListener(_onControllerUpdate);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final controller = widget.controller;
    final screenSize = MediaQuery.of(context).size;
    final double spriteHeight = screenSize.height * _spriteHeightFactor;
    final double halfWidth = screenSize.width * 0.5;

    return Stack(
      children: [
        // Left half: character 0
        Positioned(
          left: 0,
          bottom: 0,
          width: halfWidth,
          height: spriteHeight,
          child: Align(
            alignment: Alignment.bottomCenter,
            child: AnimatedOpacity(
              duration: const Duration(milliseconds: 300),
              curve: Curves.easeInOut,
              opacity: controller.appeared0 ? 1.0 : 0.0,
              child: _buildSprite(
                expression: controller.expression0,
                active: controller.speakingIndex == 0,
                height: spriteHeight,
                maxWidth: halfWidth,
              ),
            ),
          ),
        ),
        // Right half: character 1
        Positioned(
          right: 0,
          bottom: 0,
          width: halfWidth,
          height: spriteHeight,
          child: Align(
            alignment: Alignment.bottomCenter,
            child: AnimatedOpacity(
              duration: const Duration(milliseconds: 300),
              curve: Curves.easeInOut,
              opacity: controller.appeared1 ? 1.0 : 0.0,
              child: _buildSprite(
                expression: controller.expression1,
                active: controller.speakingIndex == 1,
                height: spriteHeight,
                maxWidth: halfWidth,
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildSprite({
    required File? expression,
    required bool active,
    required double height,
    required double maxWidth,
  }) {
    if(expression == null){
      // The character has appeared but has no sprite for this beat
      // (e.g.: narration attributed to the character). Keep the slot empty.
      return const SizedBox.shrink();
    }

    final Widget image = ConstrainedBox(
      constraints: BoxConstraints(maxWidth: maxWidth),
      child: Image.file(
        expression,
        height: height,
        fit: BoxFit.contain,
        alignment: Alignment.bottomCenter,
        gaplessPlayback: true,
      ),
    );

    return AnimatedSwitcher(
      duration: const Duration(milliseconds: 200),
      switchInCurve: Curves.easeIn,
      switchOutCurve: Curves.easeOut,
      child: active
        ? KeyedSubtree(
            key: ValueKey('${expression.path}#active'),
            child: image,
          )
        : KeyedSubtree(
            key: ValueKey('${expression.path}#inactive'),
            child: ColorFiltered(
              colorFilter: const ColorFilter.mode(
                Color(0xFF808080),
                BlendMode.modulate,
              ),
              child: image,
            ),
          ),
    );
  }
}