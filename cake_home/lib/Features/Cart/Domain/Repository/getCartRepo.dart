import 'package:cake_home/Features/Cart/Domain/Entity/cartModelEntity.dart';

abstract class GetcartInterface {
  List<CartModelEntity> getCartItems();
}
