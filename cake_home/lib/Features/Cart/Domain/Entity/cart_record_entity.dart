// cart record entity
import 'package:cake_home/Features/Cart/Domain/Entity/cart_record_itemEntity.dart';

class CartRecordEntity {
  final int id;
  final int quantity;
  final double price;
  CartRecordEntity({
    required this.quantity,
    required this.price,
    required this.id,
  });
}

class CartRecordResponseEntity {
  final bool success;
  final String orderId;
  final String totalCost;
  final String status;
  final String date;
  final List<cartRecordItemEntity> items;

  CartRecordResponseEntity({
    required this.success,
    required this.orderId,
    required this.totalCost,
    required this.status,
    required this.date,
    required this.items,
  });
}
