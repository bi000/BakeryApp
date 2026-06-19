import 'package:cake_home/Features/Payment/View/Utils/payment_color.dart';
import 'package:flutter/material.dart';

class PaymentInfoTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final String value;

  const PaymentInfoTile({
    super.key,
    required this.icon,
    required this.title,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    final w = MediaQuery.of(context).size.width;
    final isSmall = w <= 360;
    final iconBox = (w * 0.13).clamp(40.0, 64.0).toDouble();
    final textSize = (w * 0.04).clamp(13.0, 16.0).toDouble();

    return Row(
      children: [
        Container(
          height: iconBox,
          width: iconBox,
          decoration: BoxDecoration(
            color: PaymentColors.iconBackground,
            borderRadius: BorderRadius.circular(16),
          ),
          child: Icon(
            icon,
            color: Color(0xFF4A3A3A),
            size: (iconBox * 0.5).toDouble(),
          ),
        ),

        const SizedBox(width: 16),

        Expanded(
          child: Text(
            title,
            style: TextStyle(
              fontSize: isSmall ? (textSize - 1) : textSize,
              color: Colors.black54,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),

        Flexible(
          child: Text(
            value,
            overflow: TextOverflow.ellipsis,
            textAlign: TextAlign.end,
            style: TextStyle(
              fontSize: isSmall ? (textSize - 1) : textSize,
              fontWeight: FontWeight.w700,
              color: PaymentColors.textDark,
            ),
          ),
        ),
      ],
    );
  }
}
