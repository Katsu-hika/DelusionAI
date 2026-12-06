import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

/// Widget auxiliar que combina Label, Slider e TextField bidirecional,
/// garantindo atualizações corretas de digitação sem pular cursor.
class SliderWithInputRow extends StatefulWidget {
  final String label;
  final double min;
  final double max;
  final double value;
  final int decimalPlaces;
  final ValueChanged<double> onChanged;

  const SliderWithInputRow({super.key, 
    required this.label,
    required this.min,
    required this.max,
    required this.value,
    required this.decimalPlaces,
    required this.onChanged,
  });

  @override
  State<SliderWithInputRow> createState() => SliderWithInputRowState();
}

class SliderWithInputRowState extends State<SliderWithInputRow> {
  late TextEditingController _controller;
  late FocusNode _focusNode;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(
        text: widget.value.toStringAsFixed(widget.decimalPlaces));
    _focusNode = FocusNode();

    // Quando o usuário sai do campo de texto, tentamos validar e aplicar o valor digitado.
    _focusNode.addListener(() {
      if (!_focusNode.hasFocus) {
        _submitText(_controller.text);
      }
    });
  }

  @override
  void didUpdateWidget(covariant SliderWithInputRow oldWidget) {
    super.didUpdateWidget(oldWidget);
    // Atualiza o TextField pelo Slider, MAS apenas se o usuário não estiver focado
    // digitando na caixa de texto. Evita que o cursor pule ou resete a digitação.
    if (widget.value != oldWidget.value && !_focusNode.hasFocus) {
      _controller.text = widget.value.toStringAsFixed(widget.decimalPlaces);
    }
  }

  void _submitText(String text) {
    double? parsed = double.tryParse(text.replaceAll(',', '.'));
    if (parsed != null) {
      // Limita (clamp) aos min e max definidos
      double clamped = parsed.clamp(widget.min, widget.max);
      widget.onChanged(clamped);
      
      // Força a atualização do texto pro formato e limites corretos
      _controller.text = clamped.toStringAsFixed(widget.decimalPlaces);
    } else {
      // Se for inválido, reverte pro valor anterior válido
      _controller.text = widget.value.toStringAsFixed(widget.decimalPlaces);
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 24.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(widget.label, style: const TextStyle(fontWeight: FontWeight.w600)),
          Row(
            children: [
              Expanded(
                child: Slider(
                  min: widget.min,
                  max: widget.max,
                  value: widget.value,
                  // Divisions baseadas no range. Se for muito grande (ex: 2M), não usar divisions para não quebrar.
                  divisions: widget.max > 10000 ? null : ((widget.max - widget.min) * (widget.decimalPlaces == 0 ? 1 : 100)).toInt(),
                  onChanged: widget.onChanged,
                ),
              ),
              const SizedBox(width: 8),
              SizedBox(
                width: 90, // Espaço fixo para a caixa de texto
                child: TextField(
                  controller: _controller,
                  focusNode: _focusNode,
                  keyboardType: const TextInputType.numberWithOptions(
                    decimal: true,
                    signed: true,
                  ),
                  inputFormatters: [
                    // Permite digitar números, pontos e sinal de menos
                    FilteringTextInputFormatter.allow(RegExp(r'[0-9\.\-]')),
                  ],
                  textAlign: TextAlign.center,
                  decoration: const InputDecoration(
                    isDense: true,
                    contentPadding: EdgeInsets.symmetric(horizontal: 8, vertical: 12),
                    border: OutlineInputBorder(),
                  ),
                  onSubmitted: _submitText,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}