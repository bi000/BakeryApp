import 'package:cake_home/Features/Payment/View/Utils/payment_color.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

class ThankYouSection extends StatelessWidget {
  const ThankYouSection({super.key});

  @override
  Widget build(BuildContext context) {
    final w = MediaQuery.of(context).size.width;
    final iconSize = (w * 0.085).clamp(24.0, 40.0).toDouble();
    final headline = (w * 0.07).clamp(20.0, 32.0).toDouble();
    final bodySize = (w * 0.04).clamp(13.0, 18.0).toDouble();

    return Column(
      children: [
        Icon(
          Icons.favorite_border_rounded,
          color: Color(0xFF4A3A3A),
          size: iconSize,
        ).animate().scale(delay: 600.ms),

        SizedBox(height: (w * 0.035).clamp(8.0, 18.0)),

        Text(
          "Thank You for Your Order!",
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: headline,
            fontWeight: FontWeight.w700,
            color: PaymentColors.textDark,
          ),
        ).animate().fade(delay: 650.ms),

        SizedBox(height: (w * 0.03).clamp(8.0, 16.0)),

        Text(
          "We appreciate your trust and hope\nto see you again.",
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: bodySize,
            color: Colors.black54,
            height: 1.6,
          ),
        ).animate().fade(delay: 750.ms),
      ],
    );
  }
}
