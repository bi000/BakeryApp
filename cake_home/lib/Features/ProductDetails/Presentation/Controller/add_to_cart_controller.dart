// Dependency injection
import 'package:cake_home/Features/ProductDetails/Data/DataSource/LocalDataSource/add_to_cart_dataSource.dart';
import 'package:cake_home/Features/ProductDetails/Data/Model/cart_data_model.dart';
import 'package:cake_home/Features/ProductDetails/Data/Repository/add_to_cart_repo_impl.dart';
import 'package:cake_home/Features/ProductDetails/Domain/Entity/cart_entity.dart';
import 'package:cake_home/Features/ProductDetails/Domain/useCase/add_to_cart_useCase.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive_flutter/adapters.dart';

// Dependency Injection
final hiveProvider = Provider<Box<CartModel>>((ref) {
  return Hive.box<CartModel>('cartBox');
});
final addToCartLocalData = Provider<AddToCartDataSource>((ref) {
  final hiveStorage = ref.read(hiveProvider);
  return AddToCartDataSource(box: hiveStorage);
});
final addToRepoProvider = Provider<AddToCartRepoImpl>((ref) {
  final readLocalDataSource = ref.read(addToCartLocalData);
  return AddToCartRepoImpl(cartItem: readLocalDataSource);
});
final addToUseCaseProvider = Provider<AddToCartUsecase>((ref) {
  final readRepo = ref.read(addToRepoProvider);
  return AddToCartUsecase(cartInterface: readRepo);
});

class AddToCartProvider extends AsyncNotifier<Message?> {
  @override
  Future<Message?> build() async {
    return null;
  }

  Future<void> addItem(CartEntity dataItems) async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(() async {
      // read usecase provider instance
      final useCase = ref.read(addToUseCaseProvider);
      final result = await useCase(dataItems);
      return result;
    });
  }
}

final cartProviderNotifier = AsyncNotifierProvider<AddToCartProvider, Message?>(
  () => AddToCartProvider(),
);
