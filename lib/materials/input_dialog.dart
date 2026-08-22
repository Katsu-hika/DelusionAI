import 'package:chatia_proj/materials/future_button.dart';
import 'package:flutter/material.dart';

class CustomInputDialog extends StatefulWidget {
  final String title;
  final String labelText;
  final String? initialValue;
  final ValueChanged<String> onConfirm; // Obrigatório, passa o valor do campo
  final VoidCallback? onCancel;        // Opcional

  const CustomInputDialog({
    super.key,
    required this.title,
    required this.labelText,
    required this.onConfirm,
    this.initialValue,
    this.onCancel,
  });

  @override
  State<CustomInputDialog> createState() => _CustomInputDialogState();
}

class _CustomInputDialogState extends State<CustomInputDialog> {
  late final TextEditingController _controller;

  @override
  void initState() {
    super.initState();
    // Inicializa o controller com o valor inicial (se houver)
    _controller = TextEditingController(text: widget.initialValue);
  }

  @override
  void dispose() {
    super.dispose();
    // Sempre limpe o controller para evitar memory leak
    _controller.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      child: AlertDialog(
        title: Text(widget.title),
        content: TextField(
          controller: _controller,
          decoration: InputDecoration(
            labelText: widget.labelText,
            border: const OutlineInputBorder(),
          ),
        ),
        actions: [
          // Botão Cancelar
          TextButton(
            onPressed: () {
              Navigator.of(context).pop(); // Fecha a dialog primeiro
              if (widget.onCancel != null) {
                widget.onCancel!(); // Executa a função callback opcional
              }
            },
            child: const Text('Cancelar'),
          ),
          // Botão OK
          FutureButton(
            onPressed: () async{
              widget.onConfirm(_controller.text); // Executa a função obrigatória com o valor
            },
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }
}