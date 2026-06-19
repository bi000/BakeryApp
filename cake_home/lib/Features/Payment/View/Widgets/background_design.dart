import 'package:flutter/material.dart';

class BackgroundDesign extends StatelessWidget {
  const BackgroundDesign({super.key});

  @override
  Widget build(BuildContext context) {
    final sz = MediaQuery.of(context).size;
    final w = sz.width;
    final h = sz.height;

    // positions and sizes scale with screen dimensions but keep the same visual feel
    final left = -(w * 0.28).clamp(80.0, 160.0);
    final leftTop = (h * 0.35).clamp(120.0, 380.0);
    final right = -(w * 0.32).clamp(100.0, 200.0);
    final rightTop = (h * 0.15).clamp(80.0, 240.0);
    final leftSize = (w * 0.8).clamp(220.0, 420.0).toDouble();
    final rightSize = (w * 0.95).clamp(260.0, 520.0).toDouble();

    return Stack(
      children: [
        Positioned(
          left: left.toDouble(),
          top: leftTop.toDouble(),
          child: _Circle(size: leftSize, color: Colors.teal.withOpacity(.05)),
        ),

        Positioned(
          right: right.toDouble(),
          top: rightTop.toDouble(),
          child: _Circle(size: rightSize, color: Colors.teal.withOpacity(.04)),
        ),
      ],
    );
  }
}

class _Circle extends StatelessWidget {
  final double size;
  final Color color;

  const _Circle({required this.size, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: size,
      width: size,
      decoration: BoxDecoration(shape: BoxShape.circle, color: color),
    );
  }
}
