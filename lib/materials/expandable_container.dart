import 'package:flutter/material.dart';

class ExpandableTextContainer extends StatefulWidget {
  final String title;
  final String content;
  final int? minLines;
  final int? maxLines;
  final Widget? extraAction;

  const ExpandableTextContainer({
    super.key,
    required this.title,
    required this.content,
    this.minLines,
    required this.maxLines,
    this.extraAction
  });

  @override
  State<ExpandableTextContainer> createState() => _ExpandableTextContainerState();
}

class _ExpandableTextContainerState extends State<ExpandableTextContainer> {
  final ValueNotifier<bool> _isExpanded = ValueNotifier(false);

  @override
  void dispose(){
    super.dispose();
    _isExpanded.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if(widget.maxLines != null){
      return SizedBox(
        width: double.infinity,
        child: ValueListenableBuilder(
          valueListenable: _isExpanded, 
          builder: (context, isExpanded, child){
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                //titulo
                GestureDetector(
                  onTap:() {
                    _isExpanded.value = !_isExpanded.value;
                  },
                  child: Container(
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: Theme.of(context).colorScheme.primary,
                      borderRadius: const BorderRadius.only(topLeft: Radius.circular(5), topRight: Radius.circular(5)),
                      border: const Border(bottom: BorderSide(color: Colors.grey, width: 0.5)),
                      boxShadow: [
                        BoxShadow(
                          color: Theme.of(context).colorScheme.onSurfaceVariant.withValues(alpha: 0.1), // Cor da sombra com opacidade
                          spreadRadius: 2, // O quanto a sombra vai se espalhar além do tamanho do container
                          blurRadius: 8,   // O quão "esfumada" (suave) a sombra vai ser
                          offset: const Offset(0, 4), // Deslocamento da sombra (X = horizontal, Y = vertical)
                        ),
                      ],
                    ),
                    child:Padding(
                      padding: const EdgeInsetsGeometry.symmetric(vertical: 5, horizontal: 10),
                      child: Row(
                        children: [
                          Text(
                            widget.title,
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w500,
                              color: Color.fromARGB(255, 255, 255, 255)
                            ),
                          ),
                          Icon(isExpanded ? Icons.arrow_drop_up : Icons.arrow_drop_down, color: const Color.fromARGB(255, 255, 255, 255)),
                        ],
                      ),
                    ),
                  ),
                ),
                //conteudo
                Container(
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: Theme.of(context).cardColor,
                    borderRadius: const BorderRadius.only(bottomLeft: Radius.circular(10), bottomRight: Radius.circular(10)),
                    boxShadow: [
                      BoxShadow(
                        color: Theme.of(context).colorScheme.onSurfaceVariant.withValues(alpha: 0.1), // Cor da sombra com opacidade
                        spreadRadius: 2, // O quanto a sombra vai se espalhar além do tamanho do container
                        blurRadius: 8,   // O quão "esfumada" (suave) a sombra vai ser
                        offset: const Offset(0, 4), // Deslocamento da sombra (X = horizontal, Y = vertical)
                      ),
                    ],
                  ),
                  child:Padding(
                    padding: const EdgeInsetsGeometry.symmetric(vertical: 5, horizontal: 10),
                    child:AnimatedSize(
                      duration: const Duration(milliseconds: 300),
                      curve: Curves.easeInOut,
                      child: Text(
                        widget.content,
                        maxLines: isExpanded ? null : widget.maxLines,
                        overflow: isExpanded ? TextOverflow.visible : TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.normal,
                        ),
                      ),
                    ),
                  ),
                ),
              ]
            );
          }
        ),
      );
    }
    else{
      return SizedBox(
        width: double.infinity,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            //titulo
            Container(
              width: double.infinity,
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.primary,
                borderRadius: const BorderRadius.only(topLeft: Radius.circular(5), topRight: Radius.circular(5)),
                border: const Border(bottom: BorderSide(color: Colors.grey, width: 0.5)),
                boxShadow: [
                  BoxShadow(
                    color: Theme.of(context).colorScheme.onSurfaceVariant.withValues(alpha: 0.1), // Cor da sombra com opacidade
                    spreadRadius: 2, // O quanto a sombra vai se espalhar além do tamanho do container
                    blurRadius: 8,   // O quão "esfumada" (suave) a sombra vai ser
                    offset: const Offset(0, 4), // Deslocamento da sombra (X = horizontal, Y = vertical)
                  ),
                ],
              ),
              child:Padding(
                padding: const EdgeInsetsGeometry.symmetric(vertical: 5, horizontal: 10),
                child: Row(
                  children: [
                    Text(
                      widget.title,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                        color: Color.fromARGB(255, 255, 255, 255)
                      ),
                    ),
                  ],
                ),
              ),
            ),
            //conteudo
            Container(
              width: double.infinity,
              decoration: BoxDecoration(
                color: Theme.of(context).cardColor,
                borderRadius: const BorderRadius.only(bottomLeft: Radius.circular(10), bottomRight: Radius.circular(10)),
                boxShadow: [
                  BoxShadow(
                    color: Theme.of(context).colorScheme.onSurfaceVariant.withValues(alpha: 0.1), // Cor da sombra com opacidade
                    spreadRadius: 2, // O quanto a sombra vai se espalhar além do tamanho do container
                    blurRadius: 8,   // O quão "esfumada" (suave) a sombra vai ser
                    offset: const Offset(0, 4), // Deslocamento da sombra (X = horizontal, Y = vertical)
                  ),
                ],
              ),
              child:Padding(
                padding: const EdgeInsetsGeometry.symmetric(vertical: 5, horizontal: 10),
                child:AnimatedSize(
                  duration: const Duration(milliseconds: 300),
                  curve: Curves.easeInOut,
                  child: Text(
                    widget.content,
                    maxLines: null,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.normal,
                    ),
                  ),
                ),
              ),
            ),
          ]
        ),
      );
    }
  }
}