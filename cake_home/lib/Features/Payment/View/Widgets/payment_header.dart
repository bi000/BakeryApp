import 'package:cake_home/Features/Payment/View/Utils/payment_color.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

class PaymentHeader extends StatelessWidget {
  const PaymentHeader({super.key});

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final isSmall = width <= 360;
    final titleSize = (width * 0.085).clamp(20.0, 40.0).toDouble();
    final subSize = (width * 0.04).clamp(12.0, 18.0).toDouble();

    return Column(
      children: [
        Text(
          "Payment Successful!",
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: isSmall ? 28 : titleSize,
            fontWeight: FontWeight.w700,
            color: PaymentColors.textDark,
          ),
        ).animate().fade(delay: 200.ms).slideY(begin: .3),

        SizedBox(height: (width * 0.035).clamp(10.0, 18.0)),

        Text(
          "Your payment has been completed successfully.",
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: isSmall ? 14 : subSize,
            color: Colors.black54,
            height: 1.5,
          ),
        ).animate().fade(delay: 350.ms),
      ],
    );
  }
}
