import 'package:cake_home/Features/Checkout/Presentation/View/Widgets/Main_header.dart';
import 'package:flutter/material.dart';

class ReviewCardItem extends StatelessWidget {
  final double layoutW;
  final bool? smallLayout;
  final bool? midLayout;
  final String mainHeadertxt;
  final List<Map<String, dynamic>>? data;

  const ReviewCardItem({
    this.midLayout,
    required this.layoutW,
    required this.mainHeadertxt,
    this.smallLayout,
    required this.data,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final small = smallLayout ?? false;
    final mid = midLayout ?? false;
    return Container(
      width: layoutW,
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: const [
          BoxShadow(
            color: Colors.grey,
            offset: Offset(0, 2),
            blurRadius: 1.0,
            spreadRadius: 1.0,
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            MainHeader(txt: mainHeadertxt),

            const SizedBox(height: 12),

            ...?data?.map((item) {
              final key = item.keys.first;
              final value = item.values.first;

              return Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(
                      width: 100,
                      child: Text(
                        key,
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                    ),

                    Expanded(
                      child: Text(
                        value.toString(),
                        style: small
                            ? Theme.of(context).textTheme.bodySmall
                            : mid
                            ? Theme.of(context).textTheme.bodyMedium
                            : Theme.of(context).textTheme.bodyLarge,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
              );
            }),
          ],
        ),
      ),
    );
  }
}
