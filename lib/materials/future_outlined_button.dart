import 'package:flutter/material.dart';

/// Versão resumida do Elevated Button com loading no onPressed.
/// Caso leadingIcon não seja nulo, o botão será um ElevatedButton.icon
class FutureOutlinedButton extends StatefulWidget {
  final Widget label;
  final ButtonStyle? buttonStyle;
  final Icon? icon;
  final Future<void> Function()? onPressed;
  final Widget? loadingWidget;
  final double? width;
  final double? height;

  const FutureOutlinedButton({
    super.key,
    required this.label,
    this.buttonStyle,
    this.icon,
    required this.onPressed,
    this.loadingWidget,
    this.width,
    this.height,
  });

  @override
  State<FutureOutlinedButton> createState() => _FutureOutlinedButtonState();
}

class _FutureOutlinedButtonState extends State<FutureOutlinedButton> {
  bool _isLoading = false;

  void _handlePressed() async{
    // Se já estiver carregando ou o onPressed for nulo, não faz nada
    if (_isLoading || widget.onPressed == null) return;

    setState(() {
      _isLoading = true;
    });

    try {
      // Aguarda a execução da função passada pelo usuário
      await widget.onPressed!();
    } finally {
      // O 'finally' garante que o estado volte ao normal 
      // mesmo se a função disparar um erro.
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context){
    // Se o onPressed original for nulo, o botão deve parecer desativado
    final bool isDisabled = widget.onPressed == null;

    if(widget.icon != null){
      return SizedBox(
        width: widget.width,
        height: widget.height,
        child: OutlinedButton.icon(
          onPressed: (_isLoading || isDisabled) ? null : _handlePressed,
          style: widget.buttonStyle ?? OutlinedButton.styleFrom(),
          icon: _isLoading ? null : widget.icon,
          label: _isLoading
            ? widget.loadingWidget ?? _buildDefaultLoading()
            : widget.label,
        )
      );
    }
    return SizedBox(
      width: widget.width,
      height: widget.height,
      child: OutlinedButton(
        onPressed: (_isLoading || isDisabled) ? null : _handlePressed,
        style: widget.buttonStyle ?? ElevatedButton.styleFrom(),
        child: _isLoading 
          ? widget.loadingWidget ?? _buildDefaultLoading() 
          : widget.label,
      )
    );
  }


  // Indicador de progresso padrão se nenhum for customizado
  Widget _buildDefaultLoading() {
    return const SizedBox(
      width: 20,
      height: 20,
      child: CircularProgressIndicator(
        strokeWidth: 2,
        // Usamos a cor do tema para se adaptar automaticamente (ex: branco sobre o botão)
        valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
      ),
    );
  }
}