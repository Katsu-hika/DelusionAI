import 'package:flutter/material.dart';

/// Versão resumida do Elevated Button com loading no onPressed.
/// Caso leadingIcon não seja nulo, o botão será um ElevatedButton.icon
class FutureButton extends StatefulWidget {
  final Widget child;
  final ButtonStyle? buttonStyle;
  final Icon? leadingIcon;
  final Future<void> Function()? onPressed;
  final Widget? loadingWidget;
  final double? width;
  final double? height;

  const FutureButton({
    super.key,
    required this.child,
    this.buttonStyle,
    this.leadingIcon,
    required this.onPressed,
    this.loadingWidget,
    this.width,
    this.height,
  });

  @override
  State<FutureButton> createState() => _FutureButtonState();
}

class _FutureButtonState extends State<FutureButton> {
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

    if(widget.leadingIcon != null){
      return SizedBox(
        width: widget.width,
        height: widget.height,
        child: ElevatedButton.icon(
          onPressed: (_isLoading || isDisabled) ? null : _handlePressed,
          style: widget.buttonStyle ?? ElevatedButton.styleFrom(
            backgroundColor: Theme.of(context).colorScheme.primary,
            foregroundColor: Theme.of(context).colorScheme.onPrimary,
          ),
          icon: _isLoading ? null : widget.leadingIcon,
          label: _isLoading
            ? widget.loadingWidget ?? _buildDefaultLoading()
            : widget.child,
        )
      );
    }
    return SizedBox(
      width: widget.width,
      height: widget.height,
      child: ElevatedButton(
        onPressed: (_isLoading || isDisabled) ? null : _handlePressed,
        style: widget.buttonStyle ?? ElevatedButton.styleFrom(
          backgroundColor: Theme.of(context).colorScheme.primary,
          foregroundColor: Theme.of(context).colorScheme.onPrimary,
        ),
        child: _isLoading 
          ? widget.loadingWidget ?? _buildDefaultLoading() 
          : widget.child,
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