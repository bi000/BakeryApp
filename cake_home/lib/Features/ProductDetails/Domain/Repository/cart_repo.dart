import 'package:cake_home/Features/ProductDetails/Domain/Entity/cart_entity.dart';

abstract class AddToCartInterface {
  // addding to cart
  Future<Message> addToCart(CartEntity item);
}
