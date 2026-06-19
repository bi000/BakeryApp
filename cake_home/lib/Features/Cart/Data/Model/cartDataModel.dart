//  this model is for data layer which is used for json conversion and field for local storage
import 'package:cake_home/Features/Cart/Domain/Entity/cartModelEntity.dart';

class CartDataModel {
  final int productId;
  final String title;
  final String image;
  final String price;
  final String size;
  final int stock;
  CartDataModel({
    required this.productId,
    required this.title,
    required this.image,
    required this.price,
    required this.size,
    required this.stock,
  });
  // conversion goes here  >>>>>>>>>>>>>>>
  CartModelEntity toEntity() => CartModelEntity(
    productId: productId,
    title: title,
    image: image,
    size: size,
    price: price,
    stock: stock,
  );
}
