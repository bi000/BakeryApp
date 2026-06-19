import 'package:flutter/material.dart';

class PaymentMethod extends StatelessWidget {
  final String? text;
  final bool value;
  final void Function(bool?)? onChanged;
  const PaymentMethod({
    required this.text,
    required this.value,
    required this.onChanged,
    super.key,
  });
  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final isSmall = width <= 360;
    final mid = width > 360 && width <= 600;
    return Padding(
      padding: const EdgeInsets.all(5),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(7),
          boxShadow: const [
            BoxShadow(
              color: Colors.grey,
              offset: Offset(0, 2),
              spreadRadius: 1.0,
              blurRadius: 1.0,
            ),
          ],
        ),
        child: Row(
          children: [
            Checkbox(value: value, onChanged: onChanged),
            Flexible(
              child: Text(
                text ?? 'no item',
                style: isSmall
                    ? Theme.of(context).textTheme.titleSmall
                    : mid
                    ? Theme.of(context).textTheme.titleMedium
                    : Theme.of(context).textTheme.titleLarge,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
