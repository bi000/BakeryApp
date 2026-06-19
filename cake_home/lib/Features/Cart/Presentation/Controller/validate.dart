import 'package:cake_home/Features/Cart/Domain/Entity/cartModelEntity.dart';
import 'package:cake_home/Features/Cart/Presentation/Controller/validate_state.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class ValidateItem extends StateNotifier<Verification> {
  ValidateItem() : super(Verification(message: '', isValid: false));
  bool checkout(List<CartModelEntity> itemValue) {
    // filtering and listing selected items
    final selectedItemList = itemValue.where((e) => e.isSelected).toList();
    final outOfStock = selectedItemList.any((e) => e.quantity >= e.stock);
    if (selectedItemList.isEmpty) {
      state = state.copyWith(
        message: 'Select at least  one item',
        isValid: false,
      );
      return false;
    } else if (outOfStock) {
      state = state.copyWith(message: 'Items are out of stock', isValid: false);
      return false;
    } else {
      state = state.copyWith(message: 'Proceed to checkout...', isValid: true);
      return true;
    }
  }
}

final validateItemProvider = StateNotifierProvider<ValidateItem, Verification>(
  (ref) => ValidateItem(),
);
