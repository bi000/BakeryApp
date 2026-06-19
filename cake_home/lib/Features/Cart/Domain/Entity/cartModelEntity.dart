class CartModelEntity {
  final int productId;
  final String title;
  final String image;
  final String size;
  final String price;
  final int quantity;
  final bool isSelected;
  final int stock;
  CartModelEntity({
    required this.productId,
    required this.title,
    required this.image,
    required this.size,
    required this.price,
    required this.stock,
    this.quantity = 1,
    this.isSelected = true,
  });
  CartModelEntity copyWith({
    int? productId,
    String? title,
    String? image,
    String? size,
    String? price,
    int? quantity,
    bool? isSelected,
    int? stock,
  }) {
    return CartModelEntity(
      productId: productId ?? this.productId,
      title: title ?? this.title,
      image: image ?? this.image,
      size: size ?? this.size,
      price: price ?? this.price,
      quantity: quantity ?? this.quantity,
      isSelected: isSelected ?? this.isSelected,
      stock: stock ?? this.stock,
    );
  }
}

// remove items
class RemoveItemEntity {
  final int productId;
  final String size;
  RemoveItemEntity({required this.productId, required this.size});
}

class ResponseMsg {
  final bool success;
  ResponseMsg({required this.success});
}
