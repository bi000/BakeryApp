// Record Items
import 'package:cake_home/Features/Cart/Domain/Entity/cart_record_entity.dart';
import 'package:cake_home/Features/Cart/Domain/Entity/cart_record_itemEntity.dart';

class ResponseItem {
  final String productId;
  final String productName;
  final int quantity;
  final double price;
  final String image;
  ResponseItem({
    required this.productId,
    required this.productName,
    required this.quantity,
    required this.price,
    required this.image,
  });
}

class RecordResponseModel {
  final bool success;
  final String orderId;
  final String totalCost;
  final String status;
  final String date;
  final List<ResponseItem> items;

  RecordResponseModel({
    required this.success,
    required this.orderId,
    required this.totalCost,
    required this.status,
    required this.date,
    required this.items,
  });

  factory RecordResponseModel.fromJson(Map<String, dynamic> json) {
    final order = json['order'] as Map<String, dynamic>? ?? {};
    return RecordResponseModel(
      success: json['success'] as bool? ?? false,
      orderId: order['order_id']?.toString() ?? 'order_id_not_found',
      totalCost: order['total_amount']?.toString() ?? 'total_amount not found',
      status: order['status']?.toString() ?? 'status not found',
      date: order['created_at']?.toString() ?? 'created_at not found',
      items: (order['items'] as List<dynamic>? ?? [])
          .map(
            (item) => ResponseItem(
              productId: item['id']?.toString() ?? 'id_not_found',
              productName:
                  item['product_name']?.toString() ?? 'product_name_not_found',
              quantity: item['quantity'] as int? ?? 0,
              price: double.tryParse(item['amount']?.toString() ?? '0') ?? 0.0,
              image: item['image']?.toString() ?? 'image_not_found',
            ),
          )
          .toList(),
    );
  }
  CartRecordResponseEntity toEntity() {
    return CartRecordResponseEntity(
      success: success,
      orderId: orderId,
      totalCost: totalCost,
      status: status,
      date: date,
      items: items
          .map(
            (item) => cartRecordItemEntity(
              productId: item.productId,
              productName: item.productName,
              quantity: item.quantity,
              price: item.price,
              image: item.image,
            ),
          )
          .toList(),
    );
  }
}
