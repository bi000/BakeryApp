import 'package:cake_home/Features/Cart/Domain/Entity/cartModelEntity.dart';
import 'package:cake_home/Features/Cart/Presentation/Controller/cart_controller.dart';
import 'package:cake_home/Features/Cart/Presentation/View/Widgets/cart_image.dart';
import 'package:cake_home/Features/Cart/Presentation/View/Widgets/cart_info.dart';
import 'package:cake_home/Features/Cart/Presentation/View/Widgets/delele_button.dart';
import 'package:cake_home/Features/Cart/Presentation/View/Widgets/increment_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class ListViewContainer extends ConsumerWidget {
  final CartModelEntity dataItems;
  const ListViewContainer({super.key, required this.dataItems});
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    print(dataItems.stock);
    return LayoutBuilder(
      builder: (context, constraints) {
        final width = constraints.maxWidth;
        return Container(
          width: width,
          decoration: BoxDecoration(
            color: Colors.white,
            boxShadow: [
              BoxShadow(
                color: Colors.grey,
                offset: Offset(0, 2),
                blurRadius: 1.0,
                blurStyle: BlurStyle.normal,
                spreadRadius: 0.5,
              ),
            ],
            borderRadius: BorderRadius.all(Radius.circular(10)),
          ),
          child: Padding(
            padding: EdgeInsetsGeometry.only(top: 7, left: 7, bottom: 7),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Flexible(
                  child: Row(
                    children: [
                      Stack(
                        children: [
                          CartImage(width: width, imgData: dataItems),
                          Positioned(
                            top: 0,
                            child: Checkbox(
                              side: const BorderSide(
                                color: Colors.grey,
                                width: 2,
                              ),
                              value: dataItems.isSelected,
                              onChanged: (value) {
                                ref
                                    .read(cartNotifierProvider.notifier)
                                    .getSelected(
                                      dataItems.productId,
                                      value ?? false,
                                    );
                              },
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: CartInfo(width: width, cartInfoData: dataItems),
                ),
                Flexible(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      DelButton(cardData: dataItems),
                      IncrementButton(itemsInfo: dataItems),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
