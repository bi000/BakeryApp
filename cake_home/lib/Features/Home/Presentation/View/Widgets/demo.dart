import 'package:flutter/material.dart';

class DemoContainer extends StatelessWidget {
  final Color color;
  final String text;
  const DemoContainer({super.key, required this.color, required this.text});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: MediaQuery.of(context).size.width * 1.0,
      height: 100,
      color: color,
      child: Center(child: Text(text)),
    );
  }
}
