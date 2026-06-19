import 'package:cake_home/Features/ProductDetails/Presentation/View/productDetails.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

import 'cart_size_config.dart';
import 'product_image.dart';
import 'product_info.dart';

class ProductCardData extends StatelessWidget {
  final dynamic product;
  const ProductCardData({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    final w = MediaQuery.of(context).size.width;
    final size = CardSizeConfig(w);
    return Animate(
      effects: const [
        FadeEffect(duration: Duration(milliseconds: 400)),
        SlideEffect(begin: Offset(0, 0.2)),
      ],
      child: InkWell(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => ProductDetails(productData: product),
            ),
          );
        },
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(size.radius),
            color: Colors.white,
            boxShadow: [
              BoxShadow(
                blurRadius: 12,
                color: Colors.black.withOpacity(0.08),
                offset: const Offset(0, 5),
              ),
            ],
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(size.radius),
            child: Column(
              children: [
                ProductImage(image: product.image),

                ProductInfo(product: product, size: size),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
