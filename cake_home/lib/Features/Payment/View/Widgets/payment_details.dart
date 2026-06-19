import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

import 'payment_info_tile.dart';

class PaymentDetailsCard extends StatelessWidget {
  const PaymentDetailsCard({super.key});

  @override
  Widget build(BuildContext context) {
    final w = MediaQuery.of(context).size.width;
    final pad = (w * 0.05).clamp(12.0, 28.0).toDouble();

    return Padding(
      padding: EdgeInsetsGeometry.all(10),
      child: Container(
        padding: EdgeInsets.all(pad),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(15),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(.04),
              blurRadius: 18,
              offset: const Offset(0, 10),
            ),
          ],
        ),
        child: Column(
          children: const [
            PaymentInfoTile(
              icon: Icons.wallet_outlined,
              title: "Amount Paid",
              value: "Rs 2,100",
            ),

            Divider(height: 34),

            PaymentInfoTile(
              icon: Icons.email_outlined,
              title: "Confirmation Email",
              value: "bishal@gmail.com",
            ),

            Divider(height: 34),

            PaymentInfoTile(
              icon: Icons.receipt_long_outlined,
              title: "Order ID",
              value: "#DD20251234",
            ),
          ],
        ),
      ),
    ).animate().fade(delay: 450.ms).slideY(begin: .2);
  }
}
