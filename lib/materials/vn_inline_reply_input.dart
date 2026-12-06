import 'package:flutter/material.dart';

/// Inline reply composer shown when it is the user's turn in a VN chat.
///
/// The field grows from one to four lines and the send button is placed next to
/// it. It is rendered inside the visual novel dialogue box, below the current
/// sentence, and only focuses when the user taps it.
class VnInlineReplyInput extends StatefulWidget {
  final TextEditingController controller;
  final Future<void> Function(String text) onSend;
  final String hintText;

  const VnInlineReplyInput({
    super.key,
    required this.controller,
    required this.onSend,
    this.hintText = 'Write your reply...',
  });

  @override
  State<VnInlineReplyInput> createState() => _VnInlineReplyInputState();
}

class _VnInlineReplyInputState extends State<VnInlineReplyInput> {
  /// Keeps the composer usable when the keyboard leaves little vertical room
  /// (for example, in a landscape group chat). With the keyboard closed the
  /// field keeps its normal 1–4 line behavior.
  int _maxLinesFor(BuildContext context) {
    final MediaQueryData mediaQuery = MediaQuery.of(context);
    if (mediaQuery.viewInsets.bottom == 0) return 4;

    final double visibleHeight =
        mediaQuery.size.height - mediaQuery.viewInsets.bottom;
    if (visibleHeight < 220) return 1;
    if (visibleHeight < 320) return 2;
    if (visibleHeight < 420) return 3;
    return 4;
  }

  void _send() {
    final String text = widget.controller.text.trim();
    if (text.isEmpty) return;
    widget.onSend(text);
  }

  @override
  Widget build(BuildContext context) {
    final border = OutlineInputBorder(
      borderRadius: BorderRadius.circular(12),
      borderSide: BorderSide.none,
    );
    final int maxLines = _maxLinesFor(context);

    return Container(
      margin: const EdgeInsets.only(top: 8),
      padding: const EdgeInsets.fromLTRB(8, 4, 4, 4),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Expanded(
            child: TextField(
              controller: widget.controller,
              minLines: 1,
              maxLines: maxLines,
              keyboardType: TextInputType.multiline,
              textCapitalization: TextCapitalization.sentences,
              style: const TextStyle(
                color: Color(0xFFE8E8E8),
                fontSize: 16,
                height: 1.35,
              ),
              cursorColor: Colors.white70,
              decoration: InputDecoration(
                hintText: widget.hintText,
                hintStyle: const TextStyle(color: Colors.white54),
                filled: true,
                fillColor: const Color.fromARGB(171, 0, 0, 0),
                border: border,
                enabledBorder: border,
                focusedBorder: border,
                isDense: true,
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 8,
                  vertical: 10,
                ),
              ),
            ),
          ),
          ValueListenableBuilder<TextEditingValue>(
            valueListenable: widget.controller,
            builder: (context, value, _) {
              final bool canSend = value.text.trim().isNotEmpty;
              return IconButton.filled(
                onPressed: canSend ? _send : null,
                icon: Icon(
                  Icons.send_rounded,
                  color: canSend ? Colors.white : Colors.white30,
                ),
              );
              /*return IconButton(
                tooltip: 'Send reply',
                onPressed: canSend ? _send : null,
                color: Colors.blue,
                splashColor: Colors.blue,
                icon: Icon(
                  Icons.send_rounded,
                  color: canSend ? Colors.white : Colors.white30,
                ),
              );*/
            },
          ),
        ],
      ),
    );
  }
}
