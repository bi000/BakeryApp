import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

class ProductImageSection extends StatelessWidget {
  final dynamic product;
  final dynamic imageK;
  const ProductImageSection({
    super.key,
    required this.product,
    required this.imageK,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      key: imageK,

      child: Hero(
        tag: product.image,
        child: ClipRRect(
          borderRadius: BorderRadius.circular(16),
          child: Image.network(
            product.image,
            height: 300,
            width: double.infinity,
            fit: BoxFit.cover,
            errorBuilder: (_, _, _) =>
                const Center(child: Icon(Icons.broken_image)),
          ),
        ),
      ),
    ).animate().fade(duration: 500.ms).slideY(begin: -0.1);
  }
}
