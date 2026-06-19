import 'package:cake_home/Features/Cart/Presentation/Controller/add_record_controller.dart';
import 'package:cake_home/Features/Checkout/Presentation/Controller/addUserRecord.dart';
import 'package:cake_home/Features/Checkout/Presentation/View/Widgets/Main_header.dart';
import 'package:cake_home/Features/Review/Presentation/View/Widgets/esewa_pay_button.dart';
import 'package:cake_home/Features/Review/Presentation/View/Widgets/product_list_view.dart';
import 'package:cake_home/Features/Review/Presentation/View/Widgets/review_card_layout.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class ReviewPage extends ConsumerWidget {
  const ReviewPage({super.key});
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final products = ref.watch(addRecordProvider);
    final reviewInfo = products.asData?.value;
    print(reviewInfo!.totalCost);
    final width = MediaQuery.of(context).size.width;
    final items = ref.watch(userRecordProvider).asData?.value;
    print('Item names are = ${items?.name}');
    final small = width <= 360;
    final mid = width > 360 && width <= 600;
    return Scaffold(
      appBar: AppBar(title: Text('Review'), centerTitle: true),
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            SliverToBoxAdapter(child: ReviewCardsLayout(reviewInfo: items)),
            SliverToBoxAdapter(child: MainHeader(txt: 'Product information')),
            SliverToBoxAdapter(child: ProductList(products: reviewInfo)),
          ],
        ),
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: EdgeInsetsGeometry.all(4),
          child: Container(
            decoration: BoxDecoration(
              color: Colors.white,
              boxShadow: const [
                BoxShadow(
                  color: Colors.grey,
                  offset: Offset(0, -2),
                  blurRadius: 1.0,
                  spreadRadius: 1.0,
                ),
              ],
            ),
            child: Padding(
              padding: EdgeInsetsGeometry.all(8),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Flexible(
                    child: Text(
                      'Rs: ${reviewInfo.totalCost}',
                      style: small
                          ? Theme.of(context).textTheme.titleSmall
                          : mid
                          ? Theme.of(context).textTheme.titleMedium
                          : Theme.of(context).textTheme.titleLarge,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  Expanded(
                    child: EsewaPaymentButton(
                      amount: double.parse(reviewInfo.totalCost),
                      uuid: reviewInfo.orderId,
                    ),
                    /*ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF4A3A3A),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadiusGeometry.circular(10),
                      ),
                    ),
                    onPressed: () {
                      EsewaPaymentButton(
                        amount: double.parse(reviewInfo.totalCost),
                        uuid: reviewInfo.orderId,
                      );
                    },
                    child: Text(
                      'Pay Now!',
                      style: small
                          ? Theme.of(context).textTheme.labelSmall!.copyWith(
                              color: Colors.white,
                            )
                          : mid
                          ? Theme.of(context).textTheme.labelMedium!.copyWith(
                              color: Colors.white,
                            )
                          : Theme.of(context).textTheme.labelLarge!.copyWith(
                              color: Colors.white,
                            ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),*/
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
