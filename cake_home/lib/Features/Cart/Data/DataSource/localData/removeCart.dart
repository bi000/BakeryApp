import 'package:cake_home/Features/Cart/Data/Model/deleteCartModel.dart';
import 'package:cake_home/Features/ProductDetails/Data/Model/cart_data_model.dart';
import 'package:hive_flutter/adapters.dart';

class RemoveCart {
  final Box<CartModel> box;
  RemoveCart({required this.box});
  Future<SuccessModel> deleteCartItem(DeleteCartModel items) async {
    try {
      final key = "${items.itemId}_${items.size}";
      box.delete(key);
      return SuccessModel(success: true);
    } catch (e) {
      print(e);
      return SuccessModel(success: false);
    }
  }
}
