import 'package:flutter/material.dart';

class PaymentCardContainer extends StatelessWidget {
  final String? paymentMethod;
  final double containerW;
  final bool smallW;
  final bool midW;
  const PaymentCardContainer({
    super.key,
    required this.paymentMethod,
    required this.containerW,
    required this.smallW,
    required this.midW,
  });
  @override
  Widget build(BuildContext context) {
    return Container(
      width: containerW,
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: const [
          BoxShadow(
            color: Colors.grey,
            offset: Offset(0, 2),
            blurRadius: 1.0,
            spreadRadius: 1.0,
          ),
        ],
      ),
      child: Padding(
        padding: EdgeInsetsGeometry.all(8),
        child: Row(
          children: [
            Flexible(
              child: Text(
                paymentMethod ?? 'no payment',
                style: smallW
                    ? Theme.of(context).textTheme.bodySmall
                    : midW
                    ? Theme.of(context).textTheme.bodyMedium
                    : Theme.of(context).textTheme.bodyLarge,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
