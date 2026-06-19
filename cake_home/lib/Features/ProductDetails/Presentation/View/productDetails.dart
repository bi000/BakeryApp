import 'package:add_to_cart_animation/add_to_cart_animation.dart';
import 'package:cake_home/Features/Authentication/Login/Presentation/Controller/state_controller.dart';
import 'package:cake_home/Features/ProductDetails/Domain/Entity/cart_entity.dart';
import 'package:cake_home/Features/ProductDetails/Presentation/Controller/add_to_cart_controller.dart';
import 'package:cake_home/Features/ProductDetails/Presentation/Controller/variant_controller.dart';
import 'package:cake_home/Features/ProductDetails/Presentation/View/Widgets/product_details_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

class ProductDetails extends ConsumerStatefulWidget {
  final dynamic productData;
  const ProductDetails({required this.productData, super.key});

  @override
  ConsumerState<ProductDetails> createState() => _ProductDetailsState();
}

class _ProductDetailsState extends ConsumerState<ProductDetails> {
  final GlobalKey<CartIconKey> cartKey = GlobalKey<CartIconKey>();
  final GlobalKey imageKey = GlobalKey();

  Function(GlobalKey)? runAnimation;

  @override
  Widget build(BuildContext context) {
    final isuserLogged = ref.watch(AuthNotifierProvider);
    final cartCount = ref.watch(cartProvider);
    final state = ref.watch(
      varientControllerProvider(widget.productData.variants),
    );
    final isSelected = state.selectedVariant;
    return AddToCartAnimation(
      cartKey: cartKey,
      createAddToCartAnimation: (fn) {
        runAnimation = fn;
      },
      child: Scaffold(
        backgroundColor: Colors.grey[50],

        appBar: AppBar(
          elevation: 0,
          backgroundColor: Colors.white,

          leading: IconButton(
            icon: const Icon(Icons.arrow_back, color: Colors.black),
            onPressed: () => Navigator.pop(context),
          ),

          title: const Text(
            'Product Details',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: Colors.black,
            ),
          ),
          centerTitle: true,
          actions: [
            TextButton(
              onPressed: () async {
                await ref.read(AuthNotifierProvider.notifier).logIn();
                final userLogged = ref.watch(AuthNotifierProvider);
                if (userLogged.value ?? false) {
                  context.push('/cart');
                } else {
                  context.push('/login');
                }
              },
              child: AddToCartIcon(
                key: cartKey,
                icon: const Icon(Icons.shopping_cart, color: Colors.black),
                badgeOptions: BadgeOptions(active: cartCount > 0),
              ),
            ),
          ],
        ),
        body: SafeArea(
          child: CustomScrollView(
            slivers: [
              SliverToBoxAdapter(
                child: ProductDetailsView(
                  product: widget.productData,
                  variants: widget.productData.variants,
                  imageKey: imageKey,
                ),
              ),
            ],
          ),
        ),
        bottomNavigationBar: SafeArea(
          child: Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.white,
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(.06),
                  blurRadius: 20,
                  offset: const Offset(0, -4),
                ),
              ],
            ),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    'Rs ${isSelected?.price}',
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
                Expanded(
                  child: SizedBox(
                    height: 34,
                    child: ElevatedButton(
                      onPressed: () async {
                        // auth verification
                        await ref.read(AuthNotifierProvider.notifier).logIn();
                        if (isuserLogged.isLoading) return;
                        final val = isuserLogged.value ?? false;
                        if (val == false) {
                          context.push('/login');
                          return;
                        }
                        // Hive database update
                        final items = CartEntity(
                          id: isSelected!.id,
                          image: widget.productData.image,
                          price: isSelected.price,
                          size: isSelected.size,
                          title: widget.productData.title,
                          stock: isSelected.stock,
                        );
                        await ref
                            .read(cartProviderNotifier.notifier)
                            .addItem(items);
                        final hiveResponse = ref.watch(cartProviderNotifier);
                        hiveResponse.when(
                          data: (data) async {
                            if (data?.success == true) {
                              await runAnimation?.call(imageKey);

                              if (!mounted) return;

                              ref.read(cartProvider.notifier).state++;

                              cartKey.currentState?.runCartAnimation(
                                (cartCount + 1).toString(),
                              );
                            } else {
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  content: Text('Cannot add item'),
                                ),
                              );
                            }
                          },
                          error: (e, _) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(content: Text(e.toString())),
                            );
                          },
                          loading: () {},
                        );
                      },
                      style: ElevatedButton.styleFrom(
                        elevation: 0,
                        backgroundColor: const Color(0xFF4A3A3A),
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: const Text('Add to Cart'),
                    ),
                  ),
                ),
              ],
            ),
          ).animate().fade().slideY(begin: 2, duration: Duration(seconds: 1)),
        ),
      ),
    );
  }
}
