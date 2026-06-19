import 'package:flutter/material.dart';

class FlexTextButton extends StatelessWidget {
  final VoidCallback onPressed;
  final List<String> text;
  const FlexTextButton({
    super.key,
    required this.onPressed,
    required this.text,
  });
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 7, vertical: 5),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Flexible(
            child: ElevatedButton(
              onPressed: () {},
              child: Text(
                text[0],
                style: TextStyle(
                  color: const Color(0xFF4A3A3A),
                  fontFamily: 'Poppins',
                ),
              ),
            ),
          ),
          Flexible(
            child: OutlinedButton(
              onPressed: () {},
              style: OutlinedButton.styleFrom(
                side: BorderSide(color: const Color(0xFF4A3A3A), width: 0.5),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                padding: EdgeInsets.symmetric(horizontal: 5, vertical: 2),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min, // shrink button to fit content
                children: [
                  Text(
                    text[1],
                    style: TextStyle(color: const Color(0xFF4A3A3A)),
                  ),
                  SizedBox(width: 8), // spacing
                  Icon(
                    Icons.arrow_forward,
                    color: const Color(0xFF4A3A3A),
                    size: 20,
                  ), // suffix icon
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
