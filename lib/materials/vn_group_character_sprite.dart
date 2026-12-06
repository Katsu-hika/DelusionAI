import 'dart:io';

import 'package:chatia_proj/vn_group_chat.dart';
import 'package:flutter/material.dart';

class VnGroupCharacterSpriteController extends ChangeNotifier {
  final List<String> characterNames;
  final List<VnGroupSentence> _vnSentences = [];
  int _currentIndex = 0;

  VnGroupCharacterSpriteController({
    required this.characterNames
  }) : assert(characterNames.isNotEmpty, 'characterNames cannot be empty');

  List<VnGroupSentence> get vnSentences => _vnSentences;
  int get currentIndex => _currentIndex;

  List<String> get names => characterNames;

  /// Método para inicializar com uma lista padrão (opcional)
  void setVnExpressions(List<VnGroupSentence> newVnSentences) {
    _vnSentences.clear();
    _vnSentences.addAll(newVnSentences);
    _currentIndex = 0;
    notifyListeners();
  }

  /// Chama o próximo sprite
  void next(){
    _currentIndex = _currentIndex+1;
    if(_vnSentences.isNotEmpty && (_currentIndex < _vnSentences.length)){
      //atualiza o sprite apenas se a expressão for diferente
      if(_vnSentences[_currentIndex].expression?.path != _vnSentences[_currentIndex-1].expression?.path){
        notifyListeners();
      }
    }
    else{
      _currentIndex = currentIndex-1;
    }
  }

  // Método que a página pai poderá chamar
  void changeImageIndex(int index) {
    _currentIndex = index;
    notifyListeners(); // Avisa a widget filha para se reconstruir
  }
}

class VnGroupCharacterSprite extends StatefulWidget {
  final VnGroupCharacterSpriteController controller;
  
  const VnGroupCharacterSprite({super.key, required this.controller});

  @override
  State<VnGroupCharacterSprite> createState() => _VnGroupCharacterSpriteState();

}

class _VnGroupCharacterSpriteState extends State<VnGroupCharacterSprite> {
  File? expression;
  Size? screenSize;
  int index = 0;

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
    try{
      screenSize = MediaQuery.of(context).size;
      expression = controller.vnSentences[controller.currentIndex].expression;
      index = controller.currentIndex;
      print("[VN GROUP CHARACTER SPRITE] expression to be see: ${expression?.path}");
    }
    catch(e){
      print("Ocorreu um erro $e");
    }
    try{
      return AnimatedSwitcher(
        duration: const Duration(milliseconds: 200),
        switchInCurve: Curves.easeIn,
        switchOutCurve: Curves.easeOut,
        // O layoutBuilder impede que o Flutter mude o tamanho do widget durante a transição
        layoutBuilder: (currentChild, previousChildren) {
          return Stack(
            alignment: Alignment.bottomCenter,
            children: <Widget>[
              ...previousChildren,
              ?currentChild,
            ],
          );
        },
        child: expression != null
          ? Image.file(
              expression!,
              key: UniqueKey(),
              height: screenSize!.height * 0.85,
              fit: BoxFit.cover,
              alignment: Alignment.bottomCenter,
            )
          : SizedBox(height: screenSize!.height * 0.85)
      );
    }
    catch(e){
      print("Ocorreu um erro $e\ncontroller current vn size = ${controller.vnSentences.length}, controller absolute vn size = ${controller._vnSentences.length}");
      return const SizedBox.shrink();
    }
  }
}