class CartRecordModel {
  final int id;
  final int quantity;
  final double price;
  CartRecordModel({
    required this.id,
    required this.quantity,
    required this.price,
  });
  // Convert CartRecordModel to Map
  Map<String, dynamic> toJson() {
    return {'productId': id, 'quantity': quantity, 'price': price};
  }
}
