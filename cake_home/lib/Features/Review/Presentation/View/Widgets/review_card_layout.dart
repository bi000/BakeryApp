import 'package:cake_home/Features/Checkout/Domain/Entity/checkoutResponse.dart';
import 'package:cake_home/Features/Checkout/Presentation/View/Widgets/Main_header.dart';
import 'package:cake_home/Features/Review/Presentation/View/Widgets/payment_card_container.dart';
import 'package:cake_home/Features/Review/Presentation/View/Widgets/review_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class ReviewCardsLayout extends ConsumerWidget {
  final CheckoutResponse? reviewInfo;
  const ReviewCardsLayout({required this.reviewInfo, super.key});
  List<Map<String, dynamic>> get dataitems => [
    {'Name': reviewInfo?.name},
    {'Email': reviewInfo?.email},
    {'Phone': reviewInfo?.phone},
  ];

  List<Map<String, dynamic>> get shipping => [
    {'Country': reviewInfo?.country},
    {'City': reviewInfo?.city},
    {'Street': reviewInfo?.street},
  ];
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final width = MediaQuery.of(context).size.width;
    final small = width <= 360;
    final isMid = width > 360 && width <= 600;
    final midWidth = width / 2;
    return Padding(
      padding: EdgeInsetsGeometry.all(5),
      // >>>>>>>>>>>>>> small layout <<<<<<<<<<<<<<<
      child: small
          ? Column(
              children: [
                ReviewCardItem(
                  layoutW: width,
                  smallLayout: small,
                  data: dataitems,
                  mainHeadertxt: 'Personal Details',
                ),
                const SizedBox(height: 8),
                ReviewCardItem(
                  layoutW: width,
                  data: shipping,
                  mainHeadertxt: 'Shipping Address',
                ),
                const SizedBox(height: 8),
                MainHeader(txt: 'Payment Method'),

                PaymentCardContainer(
                  paymentMethod: reviewInfo?.payment,
                  containerW: width,
                  smallW: small,
                  midW: isMid,
                ),
              ],
            )
          //>>>>>>>>>>>>>>>>mid screen layout <<<<<<<<<<<<<<<<<<
          : isMid
          ? Column(
              children: [
                ReviewCardItem(
                  layoutW: width,
                  smallLayout: small,
                  data: dataitems,
                  mainHeadertxt: 'Personal Details',
                ),
                const SizedBox(height: 8),
                ReviewCardItem(
                  layoutW: width,
                  data: shipping,
                  mainHeadertxt: 'Shipping Address',
                ),
                const SizedBox(height: 8),
                MainHeader(txt: 'Payment Method'),
                PaymentCardContainer(
                  paymentMethod: reviewInfo?.payment,
                  containerW: width,
                  smallW: small,
                  midW: isMid,
                ),
              ],
            )
          // >>>>>>>>>>>>>>>>>Large layout <<<<<<<<<<<<<<<<<<<<
          : Column(
              children: [
                Row(
                  children: [
                    Flexible(
                      child: ReviewCardItem(
                        layoutW: midWidth,
                        data: dataitems,
                        midLayout: isMid,
                        mainHeadertxt: 'Personal Details',
                      ),
                    ),
                    const SizedBox(width: 8),

                    Flexible(
                      child: ReviewCardItem(
                        layoutW: width,
                        data: shipping,
                        mainHeadertxt: 'Shipping Address',
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 8),
                MainHeader(txt: reviewInfo?.payment),
                PaymentCardContainer(
                  paymentMethod: reviewInfo?.payment,
                  containerW: width,
                  smallW: small,
                  midW: isMid,
                ),
              ],
            ),
    );
  }
}
