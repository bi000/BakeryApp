import 'package:cake_home/Features/Home/Domain/entities/product_variant.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'product_image_section.dart';
import 'product_info_section.dart';

class ProductDetailsView extends StatelessWidget {
  final dynamic product;
  final dynamic imageKey;
  final List<ProductVariantEntity>? variants;
  const ProductDetailsView({
    required this.product,
    required this.imageKey,
    this.variants,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final isWide = constraints.maxWidth > 700;
        return SingleChildScrollView(
              padding: EdgeInsets.symmetric(
                horizontal: isWide ? 40 : 16,
                vertical: 20,
              ),
              child: isWide
                  ? Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: ProductImageSection(
                            product: product,
                            imageK: imageKey,
                          ),
                        ),
                        const SizedBox(width: 32),
                        Expanded(
                          child: ProductInfoSection(
                            product: product,
                            variantsD: variants ?? 'no data available',
                          ),
                        ),
                      ],
                    )
                  : Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        ProductImageSection(product: product, imageK: imageKey),
                        const SizedBox(height: 20),
                        ProductInfoSection(
                          product: product,
                          variantsD: variants ?? 'no data available',
                        ),
                      ],
                    ),
            )
            // Stagger animation for entire page
            .animate()
            .fade(duration: 400.ms)
            .slideY(begin: 0.05);
      },
    );
  }
}
