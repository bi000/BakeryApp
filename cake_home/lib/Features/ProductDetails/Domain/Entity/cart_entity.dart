class CartEntity {
  final int id;
  final String size;
  final String image;
  final String price;
  final String title;
  final int stock;
  // construction
  CartEntity({
    required this.id,
    required this.image,
    required this.price,
    required this.size,
    required this.title,
    required this.stock,
  });
}

class Message {
  final bool success;
  final bool error;
  Message({required this.success, required this.error});
}
