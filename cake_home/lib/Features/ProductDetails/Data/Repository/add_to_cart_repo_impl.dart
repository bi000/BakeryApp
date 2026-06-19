import 'package:cake_home/Features/ProductDetails/Data/DataSource/LocalDataSource/add_to_cart_dataSource.dart';
import 'package:cake_home/Features/ProductDetails/Data/Model/cart_data_model.dart';
import 'package:cake_home/Features/ProductDetails/Domain/Entity/cart_entity.dart';
import 'package:cake_home/Features/ProductDetails/Domain/Repository/cart_repo.dart';

class AddToCartRepoImpl extends AddToCartInterface {
  final AddToCartDataSource cartItem;
  AddToCartRepoImpl({required this.cartItem});
  @override
  Future<Message> addToCart(CartEntity item) async {
    print(item.stock);
    final model = CartModel(
      productId: item.id,
      image: item.image,
      price: item.price,
      size: item.size,
      title: item.title,
      stock: item.stock,
    );
    return await cartItem.addInCart(model);
  }
}
