import 'package:flutter/material.dart';

class CartImage extends StatelessWidget {
  final double width;
  final dynamic imgData;
  const CartImage({super.key, required this.width, required this.imgData});

  @override
  Widget build(BuildContext context) {
    final double clampedWidth = (width * 0.1875).clamp(40, 100);
    return SizedBox(
      width: clampedWidth,
      height: clampedWidth,
      child: AspectRatio(
        aspectRatio: 1,
        child: ClipRRect(
          borderRadius: BorderRadius.circular(10),
          child: Image.network(imgData.image, fit: BoxFit.cover),
        ),
      ),
    );
  }
}
