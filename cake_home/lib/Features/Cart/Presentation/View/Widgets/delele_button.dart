import 'package:cake_home/Features/Cart/Domain/Entity/cartModelEntity.dart';
import 'package:cake_home/Features/Cart/Presentation/Controller/delete_cart_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class DelButton extends StatelessWidget {
  final dynamic cardData;
  const DelButton({super.key, required this.cardData});
  @override
  Widget build(BuildContext context) {
    return Consumer(
      builder: (context, ref, child) {
        final response = ref.watch(
          getDeleteCartItemNotifier(
            RemoveItemEntity(
              productId: cardData.productId,
              size: cardData.size,
            ),
          ),
        );
        return IconButton(
          onPressed: () async {
            ref
                .read(
                  getDeleteCartItemNotifier(
                    RemoveItemEntity(
                      productId: cardData.productId,
                      size: cardData.size,
                    ),
                  ).notifier,
                )
                .deleteItm();
            response.when(
              data: (value) {
                if (value!.success) {
                  ScaffoldMessenger.of(
                    context,
                  ).showSnackBar(SnackBar(content: Text('success')));
                } else {
                  ScaffoldMessenger.of(
                    context,
                  ).showSnackBar(SnackBar(content: Text('failed')));
                }
              },
              error: (_, _) {},
              loading: () {},
            );
          },
          icon: Icon(Icons.delete),
        );
      },
    );
  }
}
