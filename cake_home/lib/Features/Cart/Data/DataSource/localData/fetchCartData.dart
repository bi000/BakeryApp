import 'package:cake_home/Features/ProductDetails/Data/Model/cart_data_model.dart';
import 'package:hive_flutter/adapters.dart';

class FetchCart {
  final Box<CartModel> box;
  FetchCart({required this.box});
  List<CartModel> fetchCartItems() {
    // fetching cart items
    return box.values.toList();
  }
}
