import 'package:flutter/material.dart';

class BouncingArrowIcon extends StatefulWidget {
  const BouncingArrowIcon({super.key});

  @override
  State<BouncingArrowIcon> createState() => _BouncingArrowIconState();
}

class _BouncingArrowIconState extends State<BouncingArrowIcon>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 600),
    )..repeat(reverse: true); // Goes up then down, forever

    _animation = Tween<double>(
      begin: 0.0,
      end: 5.0, // Max pixels to move up/down
    ).animate(CurvedAnimation(
      parent: _controller,
      curve: Curves.easeInOut, // Smooth deceleration at extremes
    ));
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _animation,
      builder: (context, child) {
        return Transform.translate(
          offset: Offset(0, _animation.value), // Move only vertically
          child: child,
        );
      },
      child: const Icon(
        Icons.arrow_drop_down,
        size: 32,
        color: Colors.white,
      ),
    );
  }
}