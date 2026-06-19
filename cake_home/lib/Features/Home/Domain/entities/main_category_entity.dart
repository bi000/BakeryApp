import 'package:cake_home/Features/Home/Domain/entities/sub_category_entity.dart';

class MainCategoryEntity {
  final int id;
  final String title;
  final String image;
  final bool isActive;
  final String type;
  final List<SubCategoryEntity> categories;
  MainCategoryEntity({
    required this.id,
    required this.image,
    required this.type,
    required this.categories,
    required this.title,
    required this.isActive,
  });
}
