import 'package:flutter/material.dart';

class CheckoutTextField extends StatelessWidget {
  final String? title;
  final TextEditingController txtController;
  final String? Function(String?)? validator;
  const CheckoutTextField({
    required this.title,
    required this.txtController,
    this.validator,
    super.key,
  });
  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final isSmall = width <= 360;
    final isMedium = width > 360 && width <= 600;
    return Padding(
      padding: EdgeInsetsGeometry.all(5),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title ?? 'no title',
            style: isSmall
                ? Theme.of(context).textTheme.titleSmall
                : isMedium
                ? Theme.of(context).textTheme.titleMedium
                : Theme.of(context).textTheme.titleLarge,
          ),
          const SizedBox(height: 8),
          TextFormField(
            validator: validator,
            controller: txtController,
            decoration: InputDecoration(
              errorBorder: OutlineInputBorder(
                borderSide: BorderSide(color: Colors.red),
                borderRadius: BorderRadius.circular(10),
              ),
              focusedBorder: UnderlineInputBorder(
                borderSide: BorderSide(color: const Color(0xFF4A3A3A)),
                borderRadius: BorderRadius.circular(10),
              ),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
                borderSide: BorderSide(color: const Color(0xFF4A3A3A)),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
