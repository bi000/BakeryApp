import 'package:flutter/material.dart';

class ReusableText extends StatelessWidget {
  final String text;
  final int? maxLine;
  final TextStyle? style;
  final TextAlign? textAlign;
  final TextOverflow? overflow;
  const ReusableText({
    super.key,
    required this.text,
    required this.style,
    this.textAlign,
    this.overflow,
    this.maxLine,
  });

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: style,
      textAlign: textAlign ?? TextAlign.start,
      overflow: overflow ?? TextOverflow.ellipsis,
      maxLines: maxLine ?? 1,
    );
  }
}
