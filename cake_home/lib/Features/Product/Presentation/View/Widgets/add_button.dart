import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

class AddButton extends StatelessWidget {
  const AddButton({super.key});

  @override
  Widget build(BuildContext context) {
    return Animate(
      effects: const [ScaleEffect(duration: Duration(milliseconds: 200))],
      child: Container(
        padding: const EdgeInsets.all(6),
        decoration: const BoxDecoration(
          shape: BoxShape.circle,
          color: Color(0xFF4A3A3A),
        ),
        child: const Icon(Icons.add, color: Colors.white, size: 18),
      ),
    );
  }
}
