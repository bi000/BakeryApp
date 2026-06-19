import 'package:cake_home/Features/Cart/Presentation/Controller/cart_controller.dart';
import 'package:cake_home/Features/Cart/Presentation/Controller/add_record_controller.dart';
import 'package:cake_home/Features/Cart/Presentation/Controller/validate.dart';
import 'package:cake_home/Features/Cart/Presentation/View/Widgets/list_view_container.dart';
import 'package:cake_home/Features/Review/Presentation/Controller/review_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

class Cart extends ConsumerStatefulWidget {
  const Cart({super.key});
  @override
  ConsumerState<Cart> createState() => cartItems();
}

class cartItems extends ConsumerState<Cart> {
  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(cartNotifierProvider.notifier).loadCart();
    });
  }

  @override
  Widget build(BuildContext context) {
    final items = ref.watch(cartNotifierProvider);
    final total = ref.watch(cartTotalProvider);
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => context.pop(context),
        ),
        automaticallyImplyLeading: true,
        title: const Text('Cart'),
        centerTitle: true,
      ),
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            SliverToBoxAdapter(child: const SizedBox(height: 5)),
            SliverList.separated(
              itemBuilder: (context, index) =>
                  ListViewContainer(dataItems: items[index]),
              separatorBuilder: (context, index) => SizedBox(height: 12),
              itemCount: items.length,
            ),
          ],
        ),
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: EdgeInsetsGeometry.only(top: 6, bottom: 6),
          child: Container(
            decoration: BoxDecoration(
              color: Colors.white,
              boxShadow: [
                BoxShadow(
                  color: Colors.grey,
                  offset: Offset(0, -2),
                  blurRadius: 1,
                  spreadRadius: 0,
                ),
              ],
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                Flexible(
                  child: Text(
                    'Rs: ${total.toString()}',
                    style: Theme.of(context).textTheme.titleMedium!.copyWith(
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                Expanded(
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF4A3A3A),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadiusGeometry.circular(7),
                      ),
                    ),
                    onPressed: () async {
                      //  hive data validation before checkout
                      final isValid = ref
                          .read(validateItemProvider.notifier)
                          .checkout(items);
                      final validateItem = ref.read(validateItemProvider);
                      // passing to review
                      ref
                          .read(reviewProductNotifier.notifier)
                          .getReviewData(items);
                      // addd cart record to backend
                      await ref
                          .read(addRecordProvider.notifier)
                          .addRecord(items);
                      // read the response of add record
                      final addRecordResponse = ref.read(addRecordProvider);
                      //  read async value
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(
                            validateItem.message,
                            style: const TextStyle(color: Colors.white),
                          ),
                        ),
                      );
                      if (addRecordResponse.value?.success == true && isValid) {
                        context.push('/checkout');
                      }
                    },
                    child: Text(
                      'Checkout',
                      style: Theme.of(context).textTheme.labelLarge!.copyWith(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
