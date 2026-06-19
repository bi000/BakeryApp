import 'package:cake_home/Features/Payment/View/Utils/payment_color.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

class PaymentButton extends StatelessWidget {
  final String title;
  final VoidCallback onTap;

  const PaymentButton({super.key, required this.title, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final w = MediaQuery.of(context).size.width;
    final btnHeight = (w * 0.14).clamp(48.0, 72.0).toDouble();
    final fontSize = (w * 0.045).clamp(14.0, 20.0).toDouble();

    return SizedBox(
      width: double.infinity,
      height: btnHeight,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          elevation: 0,
          backgroundColor: PaymentColors.primary,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(18),
          ),
        ),
        onPressed: onTap,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              title,
              style: TextStyle(
                fontSize: fontSize,
                fontWeight: FontWeight.w600,
                color: Colors.white,
              ),
            ),

            const SizedBox(width: 10),

            const Icon(Icons.arrow_forward_rounded, color: Colors.white),
          ],
        ),
      ),
    ).animate().fade(delay: 900.ms).slideY(begin: .3);
  }
}
