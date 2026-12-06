import 'package:flutter/material.dart';

/// A small circular translucent backdrop that keeps a white icon readable on
/// any background (including light/white ones). Used by the visual novel chat
/// app bars (back, rewind and the options menu).
class VnIconBackdrop extends StatelessWidget {
  final IconData icon;
  final double size;
  final double iconSize;
  final Color iconColor;

  const VnIconBackdrop({
    super.key,
    required this.icon,
    this.size = 36,
    this.iconSize = 22,
    this.iconColor = Colors.white,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: Colors.black.withValues(alpha: 0.45),
        border: Border.all(
          color: Colors.white.withValues(alpha: 0.35),
          width: 1,
        ),
        boxShadow: const [
          BoxShadow(
            color: Color.fromARGB(90, 0, 0, 0),
            blurRadius: 4,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Icon(icon, size: iconSize, color: iconColor),
    );
  }
}

/// A [Text] rendered with a dark outline behind it so it stays readable on
/// light backgrounds (same technique used by the chat "Reply" button).
class VnOutlinedText extends StatelessWidget {
  final String text;
  final double fontSize;
  final Color color;

  const VnOutlinedText({
    super.key,
    required this.text,
    this.fontSize = 16,
    this.color = Colors.white,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Text(
          text,
          style: TextStyle(
            fontSize: fontSize,
            fontWeight: FontWeight.w600,
            foreground: Paint()
              ..style = PaintingStyle.stroke
              ..strokeWidth = 4
              ..color = Colors.black,
          ),
        ),
        Text(
          text,
          style: TextStyle(
            fontSize: fontSize,
            fontWeight: FontWeight.w600,
            color: color,
          ),
        ),
      ],
    );
  }
}
