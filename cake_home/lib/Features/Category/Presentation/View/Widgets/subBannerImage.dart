import 'package:flutter/material.dart';

class BannerImage extends StatelessWidget {
  final String imagePath;
  final double height;
  const BannerImage({super.key, required this.imagePath, required this.height});
  @override
  Widget build(BuildContext context) {
    // Replace with your Django base URL
    return Container(
      height: height,
      width: double.infinity,
      decoration: BoxDecoration(borderRadius: BorderRadius.circular(20)),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(20),
        child: Image.network(
          imagePath,
          fit: BoxFit.cover,
          errorBuilder: (context, error, stackTrace) {
            return const Center(child: Icon(Icons.broken_image));
          },
          loadingBuilder: (context, child, progress) {
            if (progress == null) return child;
            return const Center(child: CircularProgressIndicator());
          },
        ),
      ),
    );
  }
}
