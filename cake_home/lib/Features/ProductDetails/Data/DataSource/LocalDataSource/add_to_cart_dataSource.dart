import 'package:cake_home/Features/ProductDetails/Data/Model/cart_data_model.dart';
import 'package:hive/hive.dart';

class AddToCartDataSource {
  final Box<CartModel> box;
  AddToCartDataSource({required this.box});
  Future<MsgModel> addInCart(CartModel items) async {
    try {
      final key = "${items.productId}_${items.size}";
      await box.put(key, items);
      return MsgModel(success: true, error: false);
    } catch (e) {
      print(e);
      return MsgModel(success: false, error: true);
    }
  }
}
