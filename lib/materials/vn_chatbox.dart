import 'dart:async';

import 'package:chatia_proj/materials/chat_style_editor.dart';
import 'package:chatia_proj/materials/streaming_markup_parser.dart';
import 'package:chatia_proj/vn_chat.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class VnChatBoxController extends ChangeNotifier {
  final List<VnSentence> _vnSentences = [];
  int _currentIndex = 0;
  String _charName = '';

  List<VnSentence> get vnSentences => _vnSentences;
  int get currentIndex => _currentIndex;
  String get charName => _charName;

  // --- NOVOS ESTADOS: Controle do Typewriter ---
  // O ValueNotifier que sua Widget Filha (ValueListenableBuilder) vai escutar
  final ValueNotifier<String> typewriterNotifier = ValueNotifier<String>('');

  bool _isStreaming = false;
  bool get isStreaming =>
      _isStreaming; // Getter público para o Pai/Filho consultarem

  ScrollController scrollController = ScrollController();

  Timer? _typewriterTimer;
  String _currentFullText = '';

  /// Método para iniciar o efeito Typewriter
  void startTypewriter({Duration speed = const Duration(milliseconds: 30)}) {
    // Se já estiver rodando, cancela a anterior antes de começar
    stopTypewriterAndShowFull();

    _currentFullText = _vnSentences[_currentIndex].sentence;
    _isStreaming = true;
    typewriterNotifier.value = ''; // Limpa o texto anterior
    notifyListeners(); // Avisa que o status de '_isStreaming' mudou

    int charIndex = 0;

    _typewriterTimer = Timer.periodic(speed, (timer) {
      if (charIndex < _vnSentences[_currentIndex].sentence.length) {
        // Adiciona a próxima letra
        typewriterNotifier.value +=
            _vnSentences[_currentIndex].sentence[charIndex];
        _scrollToBottom();
        charIndex++;
      } else {
        // Chegou ao fim do texto naturalmente
        _cleanUpTimer();
        _scrollToBottom();
      }
    });
  }

  void _scrollToBottom() {
    // O segredo está aqui: esperar o frame ser renderizado para pegar a nova altura máxima
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (scrollController.hasClients) {
        print("scrollando");
        scrollController.animateTo(
          scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 100),
          curve: Curves.easeOut,
        );
      }
    });
  }

  /// MÉTODO SOLICITADO: Interrompe o efeito e mostra o texto completo imediatamente
  void stopTypewriterAndShowFull() {
    if (!_isStreaming) return; // Se não estava streamando, não faz nada

    _typewriterTimer?.cancel();
    typewriterNotifier.value = _currentFullText; // Força o texto completo
    _cleanUpTimer();
  }

  void _cleanUpTimer() {
    _typewriterTimer?.cancel();
    _isStreaming = false;
    _typewriterTimer = null;
    notifyListeners(); // Avisa que parou de streamar
  }

  /// Método para inicializar com uma lista padrão (opcional)
  void setVnSentences(List<VnSentence> newVnSentences) {
    _vnSentences.clear();
    _vnSentences.addAll(newVnSentences);
    _currentIndex = 0;
    _charName = newVnSentences.first.name;
    typewriterNotifier.value = '';
    notifyListeners();
  }

  /// Chama o próximo sentence
  void next() {
    _currentIndex = _currentIndex + 1;
    if (_vnSentences.isNotEmpty && (_currentIndex < _vnSentences.length)) {
      _charName = _vnSentences[_currentIndex].name;
      startTypewriter();
    } else {
      _currentIndex = _currentIndex - 1;
    }
  }

  // Método que a página pai poderá chamar
  void changeSentenceIndex(int index) {
    _currentIndex = index;
    notifyListeners(); // Avisa a widget filha para se reconstruir
  }

  @override
  void dispose() {
    _typewriterTimer?.cancel();
    typewriterNotifier.dispose();
    scrollController.dispose();
    super.dispose();
  }
}

class VnChatBox extends StatefulWidget {
  final VnChatBoxController controller;
  final Widget? Function()? onStreaming;
  final Widget? Function()? onFinishStreaming;
  final CustomTextStyle? customStyle;

  /// Optional inline reply composer rendered below the dialogue text.
  final Widget? replyInput;

  const VnChatBox({
    super.key,
    required this.controller,
    this.onStreaming,
    this.onFinishStreaming,
    this.customStyle,
    this.replyInput,
  });

  @override
  State<VnChatBox> createState() => _VnChatBoxState();
}

class _VnChatBoxState extends State<VnChatBox> {
  bool _wasStreaming = false;
  Widget? _callbackWidget;

  @override
  void initState() {
    super.initState();
    _wasStreaming = widget.controller.isStreaming;
    if (_wasStreaming) {
      _callbackWidget = widget.onStreaming?.call();
    }
    widget.controller.addListener(_onControllerUpdate);
    SystemChrome.setPreferredOrientations([
      DeviceOrientation.portraitUp,
      DeviceOrientation.portraitDown,
    ]);
  }

  void _syncStreamingCallback(bool isStreaming) {
    if (isStreaming && !_wasStreaming) {
      _callbackWidget = widget.onStreaming?.call();
      _wasStreaming = true;
    } else if (!isStreaming && _wasStreaming) {
      _callbackWidget = widget.onFinishStreaming?.call();
      _wasStreaming = false;
    }
  }

  void _onControllerUpdate() {
    if (mounted) {
      setState(() {
        _syncStreamingCallback(widget.controller.isStreaming);
      });
    }
  }

  @override
  void dispose() {
    widget.controller.removeListener(_onControllerUpdate);
    SystemChrome.setPreferredOrientations([
      DeviceOrientation.portraitUp,
      DeviceOrientation.portraitDown,
      DeviceOrientation.landscapeLeft,
      DeviceOrientation.landscapeRight,
    ]);
    super.dispose();
  }

  String? sentence;

  int _calculateLines(String text, TextStyle style, double maxWidth) {
    final textPainter = TextPainter(
      text: TextSpan(text: text, style: style),
      textDirection: TextDirection.ltr,
      maxLines: null,
    )..layout(maxWidth: maxWidth);

    return textPainter.computeLineMetrics().length;
  }

  /// Retorna a porcentagem da tela com base no número de linhas
  double _getContainerHeightFactor(int lineCount) {
    //if (lineCount <= 1) return 0.11;
    //if (lineCount == 2) return 0.11;
    //if (lineCount == 3) return 0.14;
    //if (lineCount == 4) return 0.17;
    return 0.21; // 4 linhas ou mais
  }

  @override
  Widget build(BuildContext context) {
    print("chamou");
    final controller = widget.controller;
    final screenSize = MediaQuery.of(context).size;
    final charName = controller.vnSentences[controller.currentIndex].name;

    //considera os paddings internos do container (ex: 10 de cada lado)
    const horizontalPadding = 20;
    final double availableWidth = screenSize.width * 0.95 - horizontalPadding;

    //Resolve o estilo do texto do chat: valores vindos do banco (podem ser
    //null) caem para as cores/tamanho padrão da caixa de diálogo.
    final CustomTextStyle? providedStyle = widget.customStyle;
    final Color baseTextColor =
        providedStyle?.baseTextColor ?? kDefaultChatBaseTextColor;
    final Color quoteTextColor =
        providedStyle?.quotedTextColor ?? kDefaultChatQuoteTextColor;
    final Color asteriskTextColor =
        providedStyle?.asteriskTextColor ?? kDefaultChatAsteriskTextColor;
    final double fontSize = providedStyle?.fontSize ?? kDefaultChatFontSize;
    final TextStyle textStyle = TextStyle(height: 1.4, fontSize: fontSize);

    //1. Calcula o total de linhas com a string COMPLETA
    final int totalLines = _calculateLines(
      controller._currentFullText,
      textStyle,
      availableWidth,
    );

    // 2. Determina a altura final do container em pixels. When the inline
    // reply field is visible, grow the dialogue box so the field floats below
    // the text instead of covering it.
    final double replyInputExtraHeight = widget.replyInput == null
        ? 0
        : (screenSize.height * 0.01); //changed to 1% because 18% is too much //(screenSize.height * 0.18 < 140 ? 140 : screenSize.height * 0.18);
    final double targetHeight =
        screenSize.height * _getContainerHeightFactor(totalLines) +
        replyInputExtraHeight;
    print("[VN GROUP CHATBOX] sentence : $sentence");
    print("[VN GROUP CHATBOX] full text: ${controller._currentFullText}");

    return Stack(
      children: [
        Container(
          height: targetHeight,
          width: double.infinity,
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                Color.fromARGB(40, 0, 0, 0),
                Color.fromARGB(200, 0, 0, 0),
              ],
              tileMode: TileMode.clamp,
              stops: [0.0, 0.2],
            ),
          ),
          // While the reply composer is hidden, keep a small right margin for
          // the floating status icons (continue arrow/loading spinner). With
          // the composer shown, text and input use the full width.
          child: FractionallySizedBox(
            widthFactor: widget.replyInput == null ? 0.90 : 1.0,
            alignment: Alignment.centerLeft,
            child: Padding(
              padding: const EdgeInsetsGeometry.all(10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    charName,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 5),
                  //caixa com texto
                  Expanded(
                    child: SizedBox(
                      child: ShaderMask(
                        shaderCallback: (Rect bounds) {
                          return const LinearGradient(
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                            // Define as cores do degradê baseado na opacidade.
                            // O texto completo aparece onde está 'white' (opaco) e some onde está 'transparent'.
                            colors: [
                              Colors.transparent,
                              Colors.white,
                              Colors.white,
                              Colors.white,
                            ],
                            // Controla onde o fade começa e termina (valores entre 0.0 e 1.0)
                            stops: [0.0, 0.10, 0.85, 1.0],
                          ).createShader(bounds);
                        },
                        // O BlendMode.dstIn faz com que a opacidade do Shader mascare o filho
                        blendMode: BlendMode.dstIn,
                        child: SingleChildScrollView(
                          controller: controller.scrollController,
                          padding: const EdgeInsets.only(top: 4),
                          physics: const BouncingScrollPhysics(),
                          child: ValueListenableBuilder<String>(
                            valueListenable: controller.typewriterNotifier,
                            builder: (context, sentence, _) {
                              if (!controller.isStreaming && sentence.isEmpty) {
                                WidgetsBinding.instance.addPostFrameCallback((
                                  _,
                                ) {
                                  controller.startTypewriter();
                                });
                              }
                              //inicia a sentença na primeira vez
                              return StreamingMarkdownText(
                                text: sentence,
                                customStyle: CustomTextStyle(
                                  baseTextColor: baseTextColor,
                                  quotedTextColor: quoteTextColor,
                                  asteriskTextColor: asteriskTextColor,
                                ),
                                style: textStyle,
                              );
                            },
                          ),
                        ),
                      ),
                    ),
                  ),
                  if (widget.replyInput != null) ...[
                    const SizedBox(height: 6),
                    widget.replyInput!,
                  ],
                ],
              ),
            ),
          ),
        ),
        // Indicator (tap-to-continue arrow or loading spinner) floating at the
        // bottom end of the chatbox.
        if (_callbackWidget != null)
          Positioned(right: 12, bottom: 8, child: _callbackWidget!),
      ],
    );
  }
}
