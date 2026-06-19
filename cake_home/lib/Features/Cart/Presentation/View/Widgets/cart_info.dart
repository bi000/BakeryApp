import 'package:cake_home/Shared/reusable_text.dart';
import 'package:flutter/material.dart';

class CartInfo extends StatelessWidget {
  final dynamic cartInfoData;
  final double width;
  const CartInfo({required this.width, required this.cartInfoData, super.key});
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        //Item title
        ReusableText(
          text: cartInfoData.title,
          style: Theme.of(
            context,
          ).textTheme.titleMedium!.copyWith(fontWeight: FontWeight.bold),
          overflow: TextOverflow.ellipsis,
          maxLine: 1,
        ),
        // button text
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Flexible(
              child: Container(
                decoration: BoxDecoration(
                  color: const Color(0xFF4A3A3A),
                  borderRadius: BorderRadius.all(Radius.circular(7)),
                ),
                child: Padding(
                  padding: EdgeInsetsGeometry.all(3),
                  child: ReusableText(
                    text: cartInfoData.size,
                    style: Theme.of(
                      context,
                    ).textTheme.bodySmall!.copyWith(color: Colors.white),
                  ),
                ),
              ),
            ),
            Flexible(
              child: Text(
                'Stock: ${cartInfoData.stock.toString()}',
                style: width < 360
                    ? Theme.of(context).textTheme.bodySmall
                    : width > 360 && width < 600
                    ? Theme.of(context).textTheme.bodyMedium
                    : Theme.of(context).textTheme.bodyLarge,
              ),
            ),
          ],
        ),
        Text(
          cartInfoData.price,
          style: Theme.of(
            context,
          ).textTheme.titleMedium!.copyWith(fontWeight: FontWeight.bold),
        ),
      ],
    );
  }
}
