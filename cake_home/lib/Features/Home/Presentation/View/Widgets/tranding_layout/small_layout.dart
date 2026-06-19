import 'package:cake_home/Shared/reusable_text.dart';
import 'package:flutter/material.dart';

class SmallLayout extends StatelessWidget {
  final double w;
  const SmallLayout({required this.w, super.key});
  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Padding(
          padding: const EdgeInsets.all(10),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              /// Image
              Expanded(
                child: Center(
                  child: Image.asset(
                    'assets/Images/cardCakeImg.webp',
                    fit: BoxFit.contain,
                  ),
                ),
              ),
              const SizedBox(height: 6),
              Flexible(
                child: Text(
                  'Chocolate Cake',
                  style: Theme.of(context).textTheme.bodyLarge,
                ),
              ),
              Flexible(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Row(
                      children: const [
                        Icon(Icons.star, color: Colors.orange, size: 14),
                        Icon(Icons.star, color: Colors.orange, size: 14),
                        Icon(Icons.star, color: Colors.orange, size: 14),
                        SizedBox(width: 4),
                        Text(
                          "4.5",
                          style: TextStyle(color: Colors.orange, fontSize: 12),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              ReusableText(
                text: "Rs.500.00",
                style: Theme.of(context).textTheme.titleMedium,
              ),

              /// Rating + Price
              const SizedBox(height: 4),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Flexible(
                    child: const Text(
                      "Chocolate cake is widely eaten..",
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(fontSize: 11, color: Colors.grey),
                    ),
                  ),
                  Container(
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(color: Colors.green),
                    ),
                    child: const Padding(
                      padding: EdgeInsets.all(4),
                      child: Icon(Icons.add, color: Colors.green, size: 18),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),

        /// Favorite Icon
        const Positioned(
          top: 8,
          right: 8,
          child: Icon(Icons.favorite_border, color: Colors.orange),
        ),

        /// Add Button
      ],
    );
  }
}
