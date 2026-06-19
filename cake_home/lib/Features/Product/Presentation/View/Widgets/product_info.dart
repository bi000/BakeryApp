import 'package:flutter/material.dart';
import 'add_button.dart';
import 'cart_size_config.dart';

class ProductInfo extends StatelessWidget {
  final dynamic product;
  final CardSizeConfig size;

  const ProductInfo({super.key, required this.product, required this.size});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      flex: 4,
      child: Padding(
        padding: EdgeInsets.all(size.padding),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              product.title,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontSize: size.title,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 4),

            Text(
              "Rs. ${product.price}",
              style: TextStyle(
                fontSize: size.price,
                fontWeight: FontWeight.w600,
                color: Colors.green,
              ),
            ),

            const SizedBox(height: 6),
            Text(
              product.desc,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(fontSize: size.desc, color: Colors.grey),
            ),

            const Spacer(),

            const Align(alignment: Alignment.bottomRight, child: AddButton()),
          ],
        ),
      ),
    );
  }
}
