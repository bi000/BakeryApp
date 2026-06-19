import 'package:cake_home/Features/Cart/Data/DataSource/localData/fetchCartData.dart';
import 'package:cake_home/Features/Cart/Domain/Entity/cartModelEntity.dart';
import 'package:cake_home/Features/Cart/Domain/Repository/getCartRepo.dart';

class GetCartImpl extends GetcartInterface {
  final FetchCart fetch;
  GetCartImpl({required this.fetch});
  @override
  List<CartModelEntity> getCartItems() {
    final items = fetch.fetchCartItems();
    // converted into the entity
    return items.map((e) => e.toEntity()).toList();
  }
}
