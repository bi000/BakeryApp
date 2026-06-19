import 'package:cake_home/Features/Authentication/Login/Presentation/Controller/state_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

class Cart extends ConsumerWidget {
  const Cart({super.key});
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final userLoggedIn = ref.watch(AuthNotifierProvider);
    return CircleAvatar(
      child: IconButton(
        onPressed: () async {
          await ref.read(AuthNotifierProvider.notifier).logIn();
          if (userLoggedIn.value ?? false) {
            context.push('/cart');
          } else {
            context.push('/login');
          }
        },
        icon: const Icon(Icons.shopping_cart, color: Color(0xFF4A3A3A)),
      ),
    );
  }
}
