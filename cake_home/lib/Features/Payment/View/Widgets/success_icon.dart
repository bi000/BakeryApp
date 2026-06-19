import 'package:cake_home/Features/Payment/View/Utils/payment_color.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

class SuccessIcon extends StatelessWidget {
  const SuccessIcon({super.key});

  @override
  Widget build(BuildContext context) {
    final w = MediaQuery.of(context).size.width;
    final outer = (w * 0.32).clamp(80.0, 160.0).toDouble();
    final inner = (outer * 0.68).toDouble();
    final iconSize = (inner * 0.56).toDouble();

    return Container(
      height: outer,
      width: outer,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: Color.fromARGB(255, 201, 189, 189),
      ),
      child: Center(
        child: Container(
          height: inner,
          width: inner,
          decoration: const BoxDecoration(
            shape: BoxShape.circle,
            gradient: LinearGradient(
              colors: [PaymentColors.primary, PaymentColors.secondary],
            ),
          ),
          child: Icon(Icons.check_rounded, size: iconSize, color: Colors.white),
        ),
      ),
    ).animate().scale(duration: 700.ms, curve: Curves.easeOutBack).fade();
  }
}
