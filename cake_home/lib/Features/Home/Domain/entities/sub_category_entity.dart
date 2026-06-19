import 'package:cake_home/Features/Home/Domain/entities/productEntity.dart';
import 'package:cake_home/Features/Home/Domain/entities/sub_Categ_Banner.dart';

class SubCategoryEntity {
  final int id;
  final String title;
  final String type;
  final String img;
  final List<SubCategBanner> subBanner;
  final List<ProductEntity> product;
  SubCategoryEntity({
    required this.id,
    required this.type,
    required this.img,
    required this.product,
    required this.subBanner,
    required this.title,
  });
}
