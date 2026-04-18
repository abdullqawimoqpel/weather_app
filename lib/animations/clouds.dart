import 'package:flutter/material.dart';

class MovingClouds extends StatefulWidget {
  const MovingClouds({super.key});

  @override
  State<MovingClouds> createState() => _MovingCloudsState();
}

class _MovingCloudsState extends State<MovingClouds>
    with SingleTickerProviderStateMixin {
  late AnimationController controller;
  late Animation<double> animation;

  @override
  void initState() {
    super.initState();

    controller =
        AnimationController(vsync: this, duration: const Duration(seconds: 10))
          ..repeat();

    animation = Tween<double>(begin: -200, end: 500).animate(controller);
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: animation,
      builder: (_, __) {
        return Positioned(
          left: animation.value,
          top: 80,
          child: const Icon(Icons.cloud, size: 80, color: Colors.white30),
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
