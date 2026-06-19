class ProductVariantEntity {
  final int id;
  final String weight;
  final String size;
  final String price;
  final int stock;
  final bool is_available;
  // constructor
  ProductVariantEntity({
    required this.id,
    required this.weight,
    required this.size,
    required this.price,
    required this.stock,
    required this.is_available,
  });
}
