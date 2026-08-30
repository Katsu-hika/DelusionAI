import 'package:flutter/material.dart';

/// TextButton com função onPressed assicrono. 
/// O botão se mantém em circular loading enquanto processa a função. 
class FutureTextButton extends StatefulWidget {
  final Widget child;
  final Widget? icon;
  final IconAlignment? iconAlignment;
  final Future<void> Function()? onPressed;
  final Widget? loadingWidget;

  const FutureTextButton({
    super.key,
    required this.child,
    this.icon,
    this.iconAlignment,
    required this.onPressed,
    this.loadingWidget
  });

  @override
  State<FutureTextButton> createState() => _FutureTextButtonState();
}

class _FutureTextButtonState extends State<FutureTextButton> {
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
  Widget build(BuildContext context) {
    // Se o onPressed original for nulo, o botão deve parecer desativado
    final bool isDisabled = widget.onPressed == null;

    if(widget.icon != null){
      return TextButton.icon(
        onPressed: (_isLoading || isDisabled) ? null : _handlePressed,
        label: _isLoading
          ? widget.loadingWidget ?? _buildDefaultLoading()
          : widget.child,
        icon: _isLoading ? null : widget.icon,
        iconAlignment: widget.iconAlignment
      );
    }
    return TextButton(
      onPressed: (_isLoading || isDisabled) ? null : _handlePressed,
      child: _isLoading
        ? widget.loadingWidget ?? _buildDefaultLoading()
        : widget.child,
    );
  }

  // Indicador de progresso padrão se nenhum for customizado
  Widget _buildDefaultLoading() {
    return SizedBox(
      width: 20,
      height: 20,
      child: CircularProgressIndicator(
        strokeWidth: 2,
        // Usamos a cor do tema para se adaptar automaticamente (ex: branco sobre o botão)
        valueColor: AlwaysStoppedAnimation<Color>(Theme.of(context).colorScheme.primary),
      ),
    );
  }
}