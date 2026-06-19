import 'package:flutter/material.dart';

Widget LargeLayout({required double w, required final cardData}) {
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
                child: Image.asset(cardData.image, fit: BoxFit.contain),
              ),
            ),
            const SizedBox(height: 6),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Flexible(
                  child: Text(
                    cardData.title,
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
                  ),
                ),
                Column(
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
                    Text(
                      'Rs. $cardData.price',
                      style: TextStyle(fontWeight: FontWeight.w600),
                    ),
                  ],
                ),
              ],
            ),

            const SizedBox(height: 4),
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Flexible(
                  child: Text(
                    cardData.desc,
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
