import 'package:flutter/material.dart';

/// Versão resumida do Elevated Button com loading no onPressed.
/// Caso leadingIcon não seja nulo, o botão será um ElevatedButton.icon
class FutureIconButton extends StatefulWidget {
  final Widget icon;
  final ButtonStyle? buttonStyle;
  final Future<void> Function()? onPressed;
  final Widget? loadingWidget;

  const FutureIconButton({
    super.key,
    required this.icon,
    this.buttonStyle,
    required this.onPressed,
    this.loadingWidget,
  });

  @override
  State<FutureIconButton> createState() => _FutureIconButtonState();
}

class _FutureIconButtonState extends State<FutureIconButton> {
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

    return IconButton(
      onPressed: (_isLoading || isDisabled) ? null : _handlePressed,
      style: widget.buttonStyle,
      icon: _isLoading 
        ? widget.loadingWidget ?? _buildDefaultLoading() 
        : widget.icon,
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