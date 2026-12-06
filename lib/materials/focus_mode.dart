import 'package:flutter/material.dart';

class FullscreenInputPage extends StatelessWidget {
  final TextEditingController? controller;
  final Widget? title;

  const FullscreenInputPage({super.key, this.controller, this.title});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      child: Scaffold(
        resizeToAvoidBottomInset: false,
        appBar: AppBar(
          title: title,
          actions: [
            IconButton(
              icon: const Icon(Icons.check, color: Colors.blue),
              onPressed: () => Navigator.pop(context, controller?.text), // Retorna o texto
            ),
          ],
        ),
        body: SafeArea(
          child: TextField(
            controller: controller,
            autofocus: true, // Abre o teclado automaticamente
            maxLines: null,  // Necessário para expands: true
            expands: true,   // Faz o campo preencher todo o espaço do Scaffold
            textAlignVertical: TextAlignVertical.top,
            decoration: const InputDecoration(  
              hintText: "Write here...",
            ),
          ),
        ),
      ),
    );
  }
}

