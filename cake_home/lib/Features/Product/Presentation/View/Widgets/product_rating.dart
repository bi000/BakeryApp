import 'package:flutter/material.dart';
import 'cart_size_config.dart';

class ProductRating extends StatelessWidget {
  final double rating;
  final CardSizeConfig size;

  const ProductRating({super.key, required this.rating, required this.size});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        ...List.generate(
          5,
          (i) => Icon(
            Icons.star,
            size: size.desc,
            color: i < rating.round() ? Colors.orange : Colors.grey,
          ),
        ),
        const SizedBox(width: 4),
        Text(rating.toString(), style: TextStyle(fontSize: size.desc)),
      ],
    );
  }
}
