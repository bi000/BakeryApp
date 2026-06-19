import 'package:cake_home/Features/Home/Domain/entities/Banner_model.dart';

class ProductDataModel extends ProductBannerModel {
  ProductDataModel({
    required super.title,
    required super.image,
    required super.active,
  });
  //factory
  // conversion json data into the Data model
  factory ProductDataModel.fromJson(Map<String, dynamic> json) =>
      ProductDataModel(
        title: json['title'] as String? ?? 'no title',
        image: json['image'] as String? ?? 'no image',
        active: json['is_active'] as bool? ?? true,
      );
  //conversion into the domain entity
}
