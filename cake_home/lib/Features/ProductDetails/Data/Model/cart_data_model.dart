import 'package:cake_home/Features/Cart/Domain/Entity/cartModelEntity.dart';
import 'package:cake_home/Features/ProductDetails/Domain/Entity/cart_entity.dart';
import 'package:hive/hive.dart';
part 'cart_data_model.g.dart';

// required for isar
@HiveType(typeId: 0)
class CartModel {
  @HiveField(0)
  final int productId;
  @HiveField(1)
  final String image;
  @HiveField(2)
  final String title;
  @HiveField(3)
  final String price;
  @HiveField(4)
  final String size;
  @HiveField(5)
  final int stock;
  CartModel({
    required this.productId,
    required this.image,
    required this.price,
    required this.size,
    required this.title,
    required this.stock,
  });
  // map string to  send post request

  CartModelEntity toEntity() => CartModelEntity(
    productId: productId,
    image: image,
    price: price,
    size: size,
    title: title,
    stock: stock,
  );
}

class MsgModel extends Message {
  MsgModel({required super.success, required super.error});
}
