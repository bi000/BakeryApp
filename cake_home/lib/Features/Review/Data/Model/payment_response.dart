import 'package:cake_home/Features/Review/Domain/Entity/resultMessage.dart';

class PaymentResponse {
  final String message;
  final String orderId;
  final double amount;
  final String productName;
  PaymentResponse({
    required this.message,
    required this.orderId,
    required this.amount,
    required this.productName,
  });
  // coversion from json to model
  factory PaymentResponse.fromJson(Map<String, dynamic> json) =>
      PaymentResponse(
        message: json['success'] as String? ?? 'no message arrived',
        orderId: json['order_id'] as String? ?? 'no order id available',
        amount: json['amount'] as double? ?? 0.0,
        productName: json['product_name'] as String? ?? 'no product name available',
      );

  // conversion from model to entity
  Result toEntity() => Result(
    message: message,
    orderId: orderId,
    totalAmount: amount,
    productName: productName,
  );
}
