import 'package:cake_home/Features/Cart/Domain/Entity/cartModelEntity.dart';
import 'package:cake_home/Features/Cart/Presentation/Controller/cart_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class IncrementButton extends ConsumerWidget {
  final CartModelEntity itemsInfo;
  const IncrementButton({required this.itemsInfo, super.key});
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        Flexible(
          child: IconButton(
            onPressed: () {
              ref
                  .read(cartNotifierProvider.notifier)
                  .increment(itemsInfo.productId);
            },
            icon: Icon(Icons.add),
          ),
        ),
        Flexible(child: Text(itemsInfo.quantity.toString())),
        Flexible(
          child: IconButton(
            onPressed: () {
              ref
                  .read(cartNotifierProvider.notifier)
                  .decrement(itemsInfo.productId);
            },
            icon: Icon(Icons.remove),
          ),
        ),
      ],
    );
  }
}
