import 'package:cake_home/Features/Payment/View/Utils/payment_color.dart';
import 'package:cake_home/Features/Payment/View/Widgets/background_design.dart';
import 'package:cake_home/Features/Payment/View/Widgets/payment_button.dart';
import 'package:cake_home/Features/Payment/View/Widgets/payment_details.dart';
import 'package:cake_home/Features/Payment/View/Widgets/payment_header.dart';
import 'package:cake_home/Features/Payment/View/Widgets/success_icon.dart';
import 'package:cake_home/Features/Payment/View/Widgets/thankyou_section.dart';
import 'package:flutter/material.dart';

class PaymentSuccessPage extends StatelessWidget {
  const PaymentSuccessPage({super.key});

  @override
  Widget build(BuildContext context) {
    final mq = MediaQuery.of(context).size;
    final h = mq.height;
    // keep same visual spacing but scale with screen height
    final gapSmall = (h * 0.043).clamp(12.0, 40.0);
    final gapMedium = (h * 0.0525).clamp(14.0, 56.0);

    return Scaffold(
      backgroundColor: PaymentColors.background,
      body: Stack(
        children: [
          const BackgroundDesign(),

          SafeArea(
            child: CustomScrollView(
              slivers: [
                SliverToBoxAdapter(child: SuccessIcon()),

                SliverToBoxAdapter(child: SizedBox(height: gapSmall)),

                SliverToBoxAdapter(child: PaymentHeader()),

                SliverToBoxAdapter(child: SizedBox(height: gapSmall)),

                SliverToBoxAdapter(child: PaymentDetailsCard()),
                SliverToBoxAdapter(child: SizedBox(height: gapMedium)),

                SliverToBoxAdapter(child: ThankYouSection()),

                // add proportional spacer so button stays near bottom across sizes
                SliverToBoxAdapter(child: SizedBox(height: mq.height * 0.08)),

                SliverToBoxAdapter(
                  child: Padding(
                    padding: EdgeInsets.symmetric(horizontal: mq.width * 0.06),
                    child: PaymentButton(
                      title: "Continue Shopping",
                      onTap: () {},
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
