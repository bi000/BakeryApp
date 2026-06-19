import 'package:cake_home/Core/Utils/checkout_validate.dart';
import 'package:cake_home/Features/Checkout/Domain/Entity/checkoutEntity.dart';
import 'package:cake_home/Features/Checkout/Presentation/Controller/addUserRecord.dart';
import 'package:cake_home/Features/Checkout/Presentation/Controller/controller.dart';
import 'package:cake_home/Features/Checkout/Presentation/View/Widgets/Main_header.dart';
import 'package:cake_home/Features/Checkout/Presentation/View/Widgets/payment_method.dart';
import 'package:cake_home/Features/Checkout/Presentation/View/Widgets/text_field.dart';
import 'package:cake_home/Features/Review/Presentation/Controller/review_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

class CheckoutPage extends ConsumerStatefulWidget {
  const CheckoutPage({super.key});
  @override
  ConsumerState<CheckoutPage> createState() => checkoutPage();
}

class checkoutPage extends ConsumerState<CheckoutPage> {
  final formKey = GlobalKey<FormState>();
  final TextEditingController nameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();
  final TextEditingController countryController = TextEditingController();
  final TextEditingController cityController = TextEditingController();
  final TextEditingController streetController = TextEditingController();
  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    phoneController.dispose();
    countryController.dispose();
    cityController.dispose();
    streetController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final payment = ref.watch(checkoutProvider).paymentMethod;
    final width = MediaQuery.of(context).size.width;
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Checkout',
          style: Theme.of(
            context,
          ).textTheme.titleLarge!.copyWith(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: SafeArea(
        child: Form(
          key: formKey,
          child: Padding(
            padding: EdgeInsetsGeometry.all(4),
            child: CustomScrollView(
              slivers: [
                SliverToBoxAdapter(
                  child: MainHeader(txt: 'personal Information'),
                ),
                SliverToBoxAdapter(
                  child: CheckoutTextField(
                    title: 'Name',
                    txtController: nameController,
                    validator: (value) =>
                        CheckoutValidate.validateUserName(value),
                  ),
                ),
                SliverToBoxAdapter(
                  child: CheckoutTextField(
                    title: 'Email',
                    txtController: emailController,
                    validator: (value) => CheckoutValidate.validateEmail(value),
                  ),
                ),
                SliverToBoxAdapter(
                  child: CheckoutTextField(
                    title: 'Phone',
                    txtController: phoneController,
                    validator: (value) => CheckoutValidate.validatePhone(value),
                  ),
                ),
                SliverToBoxAdapter(child: MainHeader(txt: 'Shipping Address')),
                SliverToBoxAdapter(
                  child: CheckoutTextField(
                    title: 'Country',
                    txtController: countryController,
                    validator: (value) =>
                        CheckoutValidate.validateCountry(value),
                  ),
                ),
                SliverToBoxAdapter(
                  child: CheckoutTextField(
                    title: 'City',
                    txtController: cityController,
                    validator: (value) => CheckoutValidate.validateCity(value),
                  ),
                ),
                SliverToBoxAdapter(
                  child: CheckoutTextField(
                    title: 'Street',
                    txtController: streetController,
                    validator: (value) =>
                        CheckoutValidate.validateStreet(value),
                  ),
                ),
                SliverToBoxAdapter(child: MainHeader(txt: 'Payment method')),
                SliverToBoxAdapter(
                  child: PaymentMethod(
                    text: 'E-SEWA',
                    onChanged: (value) {
                      ref.read(checkoutProvider.notifier).setPayment("esewa");
                    },
                    value: payment == "esewa",
                  ),
                ),
                SliverToBoxAdapter(
                  child: PaymentMethod(
                    text: 'Khalti',
                    onChanged: (value) {
                      ref.read(checkoutProvider.notifier).setPayment("khalti");
                    },
                    value: payment == "khalti",
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: EdgeInsetsGeometry.all(8),
          child: Container(
            decoration: BoxDecoration(
              color: Colors.white,
              boxShadow: [
                BoxShadow(
                  color: Colors.grey,
                  offset: Offset(0, -2),
                  spreadRadius: 1.0,
                  blurRadius: 1.0,
                ),
              ],
            ),
            child: Padding(
              padding: EdgeInsetsGeometry.all(7),
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF4A3A3A),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadiusGeometry.circular(7),
                  ),
                ),
                onPressed: () async {
                  final itemsModel = CheckoutEntity(
                    name: nameController.text.trim(),
                    email: emailController.text.trim(),
                    phone: phoneController.text.trim(),
                    country: countryController.text.trim(),
                    street: streetController.text.trim(),
                    city: cityController.text.trim(),
                    payment: payment,
                  );
                  // add record
                  await ref
                      .read(userRecordProvider.notifier)
                      .addRecord(itemsModel);
                  final recordResponse = ref.read(userRecordProvider);
                  if (formKey.currentState!.validate() &&
                      recordResponse.value!.success == true) {
                    ref
                        .read(reviewNotifierProvider.notifier)
                        .getCheckoutInfo(itemsModel);
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text("proceed to review...")),
                    );
                    context.push('/review');
                  } else {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text("Fill all fields")),
                    );
                  }
                },
                child: Text(
                  'Review',
                  style: width <= 360
                      ? Theme.of(context).textTheme.labelSmall!.copyWith(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        )
                      : width > 360 && width <= 600
                      ? Theme.of(context).textTheme.labelMedium!.copyWith(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        )
                      : Theme.of(context).textTheme.labelLarge!.copyWith(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
