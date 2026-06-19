import 'package:cake_home/Features/Cart/Domain/Entity/cart_record_entity.dart';
import 'package:flutter/material.dart';

class ProductList extends StatelessWidget {
  final CartRecordResponseEntity products;
  const ProductList({super.key, required this.products});
  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final small = width <= 360;
    final mid = width > 360 && width <= 600;
    final double clampW = (width * 0.125).clamp(40, 150);
    return Padding(
      padding: EdgeInsetsGeometry.all(4),
      child: Container(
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
          padding: EdgeInsetsGeometry.all(2),
          child: Padding(
            padding: EdgeInsetsGeometry.all(5),
            child: Column(
              children: [
                // Header
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Flexible(
                      child: Text(
                        "Items",
                        style: small
                            ? Theme.of(context).textTheme.titleSmall
                            : mid
                            ? Theme.of(context).textTheme.titleMedium
                            : Theme.of(context).textTheme.titleLarge,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),

                    Flexible(
                      child: Text(
                        "ProductName",
                        style: small
                            ? Theme.of(context).textTheme.titleSmall
                            : mid
                            ? Theme.of(context).textTheme.titleMedium
                            : Theme.of(context).textTheme.titleLarge,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),

                    Flexible(
                      child: Text(
                        "Price",
                        style: small
                            ? Theme.of(context).textTheme.titleSmall
                            : mid
                            ? Theme.of(context).textTheme.titleMedium
                            : Theme.of(context).textTheme.titleLarge,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 4),

                // Dynamic List
                ListView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: products.items.length,
                  itemBuilder: (context, index) {
                    final items = products.items[index];
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 2),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Flexible(
                            child: Container(
                              width: clampW,
                              height: clampW,
                              decoration: BoxDecoration(shape: BoxShape.circle),
                              child: ClipOval(
                                child: Image.network(
                                  items.image,
                                  fit: BoxFit.cover,
                                ),
                              ),
                            ),
                          ),
                          Flexible(
                            child: Text(
                              items.productName,
                              style: small
                                  ? Theme.of(context).textTheme.bodySmall
                                  : mid
                                  ? Theme.of(context).textTheme.bodyMedium
                                  : Theme.of(context).textTheme.bodyLarge,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                          Flexible(
                            child: Text(
                              items.price.toString(),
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
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
