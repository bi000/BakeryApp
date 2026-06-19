import 'package:cake_home/Core/Theme/text_theme.dart';
import 'package:cake_home/Features/ProductDetails/Data/Model/cart_data_model.dart';
import 'package:cake_home/Routes/appRouter.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive_flutter/hive_flutter.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  // initlizating isarService
  await Hive.initFlutter();
  Hive.registerAdapter(CartModelAdapter());
  await Hive.openBox<CartModel>('cartBox');
  runApp(
    ProviderScope(
      child: MaterialApp.router(
        theme: AppTheme.lightTheme,
        debugShowCheckedModeBanner: false,
        routerConfig: AppRouter().appRouter,
      ),
    ),
  );
}
