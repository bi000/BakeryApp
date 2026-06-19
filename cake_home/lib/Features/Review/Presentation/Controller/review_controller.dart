import 'package:cake_home/Features/Cart/Domain/Entity/cartModelEntity.dart';
import 'package:cake_home/Features/Checkout/Domain/Entity/checkoutEntity.dart';
import 'package:cake_home/Features/Review/Presentation/Controller/rivew_data_model.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class ReviewController extends StateNotifier<ReviewModel> {
  // constructor
  ReviewController() : super(ReviewModel());
  void getCheckoutInfo(CheckoutEntity item) {
    print('item are ${item.name}');
    state = state.copyWith(
      name: item.name,
      email: item.email,
      phone: item.phone,
      country: item.country,
      city: item.city,
      street: item.street,
      payment: item.payment,
    );
  }
}

final reviewNotifierProvider =
    StateNotifierProvider<ReviewController, ReviewModel>(
      (ref) =>
          // returns ReviewController object
          ReviewController(),
    );

// product Information
class ReviewProductInfo extends StateNotifier<ProductInformationModel> {
  // object
  ReviewProductInfo() : super(ProductInformationModel());
  void getReviewData(List<CartModelEntity> cartItems) {
    print('cart items is =${cartItems.length}');
    final selectedItems = cartItems.where((e) => e.isSelected).toList();
    final totalCost = selectedItems.fold(
      0.0,
      (sum, items) => sum + (double.parse(items.price) * items.quantity),
    );
    print('total cost = $totalCost');
    state = state.copyWith(selectedItems: selectedItems, totalPrice: totalCost);
  }
}

final reviewProductNotifier =
    StateNotifierProvider<ReviewProductInfo, ProductInformationModel>((ref) {
      return ReviewProductInfo();
    });
