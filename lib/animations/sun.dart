import 'package:flutter/material.dart';

class SunPulse extends StatefulWidget {
  const SunPulse({super.key});

  @override
  State<SunPulse> createState() => _SunPulseState();
}

class _SunPulseState extends State<SunPulse>
    with SingleTickerProviderStateMixin {
  late AnimationController controller;

  @override
  void initState() {
    super.initState();
    controller =
        AnimationController(vsync: this, duration: const Duration(seconds: 2))
          ..repeat(reverse: true);
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: controller,
      builder: (_, __) {
        return Transform.scale(
          scale: 1 + controller.value * 0.2,
          child: const Icon(Icons.wb_sunny, size: 100, color: Colors.yellow),
        );
      },
    );
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }
}
