// Dependency Injection
import 'package:cake_home/Features/Cart/Data/DataSource/localData/fetchCartData.dart';
import 'package:cake_home/Features/Cart/Data/Repository/fetchCartRepository.dart';
import 'package:cake_home/Features/Cart/Domain/Entity/cartModelEntity.dart';
import 'package:cake_home/Features/Cart/Domain/useCase/getCartUsecase.dart';
import 'package:cake_home/Features/ProductDetails/Data/Model/cart_data_model.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive_flutter/hive_flutter.dart';

final hiveProvider = Provider<Box<CartModel>>((ref) {
  return Hive.box<CartModel>('cartBox');
});
final dataSourceProvider = Provider<FetchCart>((ref) {
  final readHive = ref.read(hiveProvider);
  return FetchCart(box: readHive);
});
final repoProvider = Provider<GetCartImpl>((ref) {
  final readDataSource = ref.read(dataSourceProvider);
  return GetCartImpl(fetch: readDataSource);
});
final useCaseProvider = Provider<GetCartUseCase>((ref) {
  final readRepo = ref.read(repoProvider);
  return GetCartUseCase(repoCart: readRepo);
});

// state management
class CartNottifer extends StateNotifier<List<CartModelEntity>> {
  final GetCartUseCase useCase;
  CartNottifer(this.useCase) : super([]) {
    loadCart();
  }
  // use for pull-to-refresh
  void loadCart() {
    state = useCase();
  }

  // reactive ui
  void refresh() {
    state = useCase();
  }

  // update counter
  void increment(int id) {
    state = [
      for (final itemval in state)
        if (itemval.productId == id)
          itemval.copyWith(quantity: itemval.quantity + 1)
        else
          itemval,
    ];
  }

  // decrese counter
  void decrement(int id) {
    state = [
      for (final val in state)
        if (val.productId == id && val.quantity > 1)
          val.copyWith(quantity: val.quantity - 1)
        else
          val,
    ];
  }

  // update selection
  void getSelected(int id, bool value) {
    state = [
      for (final select in state)
        if (select.productId == id)
          select.copyWith(isSelected: value)
        else
          select,
    ];
  }

  // varification for checkout
}

final cartNotifierProvider =
    StateNotifierProvider<CartNottifer, List<CartModelEntity>>((ref) {
      final useCase = ref.watch(useCaseProvider);
      return CartNottifer(useCase);
    });
// Provider computes value from state
// Provider can recompute value when watched dependency changed
// UI update when ref.watch() changes
final cartTotalProvider = Provider<double>((ref) {
  final cart = ref.watch(cartNotifierProvider);
  return cart
      .where((e) => e.isSelected)
      .fold(0.0, (sum, e) => sum + (double.parse(e.price) * e.quantity));
});
