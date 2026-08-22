import 'dart:io';

import 'package:chatia_proj/vn_chat.dart';
import 'package:flutter/material.dart';

class VnCharacterSpriteController extends ChangeNotifier {
  final List<VnSentence> _vnSentences = [];
  int _currentIndex = 0;

  List<VnSentence> get vnSentences => _vnSentences;
  int get currentIndex => _currentIndex;

  /// Método para inicializar com uma lista padrão (opcional)
  void setVnExpressions(List<VnSentence> newVnSentences) {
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

class VnCharacterSprite extends StatefulWidget {
  final VnCharacterSpriteController controller;
  
  const VnCharacterSprite({super.key, required this.controller});

  @override
  State<VnCharacterSprite> createState() => _VnCharacterSpriteState();

}

class _VnCharacterSpriteState extends State<VnCharacterSprite> {
  File? expression;
  Size? screenSize;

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