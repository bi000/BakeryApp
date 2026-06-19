import 'package:cake_home/Features/ProductDetails/Domain/Entity/cart_entity.dart';
import 'package:cake_home/Features/ProductDetails/Domain/Repository/cart_repo.dart';

class AddToCartUsecase {
  final AddToCartInterface cartInterface;
  AddToCartUsecase({required this.cartInterface});
  Future<Message> call(CartEntity cartData) async {
    return await cartInterface.addToCart(cartData);
  }
}
