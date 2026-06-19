import 'package:cake_home/Features/Home/Domain/entities/product_variant.dart';
import 'package:cake_home/Features/Home/Domain/entities/review_entity.dart';

class ProductEntity {
  final int id;
  final String title;
  final String desc;
  final String price;
  final String image;
  final List<ProductVariantEntity> variants;
  final List<ReviewEntity> review;
  ProductEntity({
    required this.id,
    required this.title,
    required this.desc,
    required this.price,
    required this.image,
    required this.variants,
    required this.review,
  });
}
