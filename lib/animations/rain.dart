import 'package:flutter/material.dart';

class RainEffect extends StatelessWidget {
  const RainEffect({super.key});

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      child: CustomPaint(
        painter: _RainPainter(),
        child: Container(),
      ),
    );
  }
}

class _RainPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.white24
      ..strokeWidth = 1;

    for (int i = 0; i < 100; i++) {
      final x = (i * 15) % size.width;
      final y = (i * 30) % size.height;

      canvas.drawLine(
        Offset(x.toDouble(), y.toDouble()),
        Offset(x.toDouble(), y + 10),
        paint,
      );
    }
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => false;
}
