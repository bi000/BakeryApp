import 'package:cake_home/Features/Cart/Domain/Entity/cartModelEntity.dart';
import 'package:cake_home/Features/Cart/Domain/Repository/getCartRepo.dart';

class GetCartUseCase {
  final GetcartInterface repoCart;
  GetCartUseCase({required this.repoCart});
  List<CartModelEntity> call() {
    return repoCart.getCartItems();
  }
}
