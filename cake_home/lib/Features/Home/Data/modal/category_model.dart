import 'package:cake_home/Features/Home/Domain/entities/Main_category_entity.dart';
import 'package:cake_home/Features/Home/Domain/entities/productEntity.dart';
import 'package:cake_home/Features/Home/Domain/entities/product_variant.dart';
import 'package:cake_home/Features/Home/Domain/entities/review_entity.dart';
import 'package:cake_home/Features/Home/Domain/entities/sub_Categ_Banner.dart';
import 'package:cake_home/Features/Home/Domain/entities/sub_category_entity.dart';

class CategoryDataModel extends MainCategoryEntity {
  CategoryDataModel({
    required super.id,
    required super.title,
    required super.image,
    required super.type,
    required super.isActive,
    required super.categories,
  });
  // conversion into the Model(),
  factory CategoryDataModel.fromJson(Map<String, dynamic> json) =>
      CategoryDataModel(
        id: json['id'] as int? ?? 0,
        title: json['title'] as String? ?? 'not available',
        type: json['type'] as String? ?? 'no type',
        image: json['image'] as String? ?? 'no image available',
        isActive: json['is_active'] as bool,
        categories: (json['subcategories'] as List? ?? ['no data'])
            .map((e) => SubCategoryDataModel.fromJson(e))
            .toList(),
      );
}

//subCategory data Model(),
class SubCategoryDataModel extends SubCategoryEntity {
  SubCategoryDataModel({
    required super.id,
    required super.img,
    required super.type,
    required super.title,
    required super.product,
    required super.subBanner,
  });
  //model Conversion(),
  factory SubCategoryDataModel.fromJson(
    Map<String, dynamic> json,
  ) => SubCategoryDataModel(
    id: json['id'] as int? ?? 0,
    img: json['sub_image'] as String? ?? 'no image',
    type: json['type'] as String? ?? 'not type',
    title: json['title'] as String? ?? 'no title available',
    product: (json['products'] as List? ?? ['no data'])
        .map((e) => ProductDataModel.fromJson(e))
        .toList(),
    subBanner: (json['subimages'] as List? ?? ['no data'])
        .map((e) => SubBannerModel.fromJson(e))
        .toList(), // converting each list map data into single data converted to model
  );
}

class SubBannerModel extends SubCategBanner {
  SubBannerModel({required super.image, required super.title});
  factory SubBannerModel.fromJson(Map<String, dynamic> jsonData) =>
      SubBannerModel(image: jsonData['image'], title: jsonData['title']);
}

//product Model(),
class ProductDataModel extends ProductEntity {
  ProductDataModel({
    required super.id,
    required super.image,
    required super.desc,
    required super.price,
    required super.title,
    required super.review,
    required super.variants,
  });
  // model conversion from json to Model(),
  factory ProductDataModel.fromJson(Map<String, dynamic> jsonData) =>
      ProductDataModel(
        id: jsonData['id'] as int? ?? 0,
        image: jsonData['images'] as String? ?? 'no image',
        desc: jsonData['description'] as String? ?? 'no decs',
        price: jsonData['initial_price'] as String? ?? '0.0',
        title: jsonData['title'] as String? ?? 'no title available',
        variants: (jsonData['variants'] as List? ?? ['no data'])
            .map((e) => VariantModel.fromJson(e))
            .toList(),
        review: (jsonData['reviews'] as List? ?? ['no  data'])
            .map((e) => ReviewDataModel.fromJson(e))
            .toList(),
      );
}

// varient models
class VariantModel extends ProductVariantEntity {
  VariantModel({
    required super.id,
    required super.weight,
    required super.size,
    required super.price,
    required super.stock,
    required super.is_available,
  });
  factory VariantModel.fromJson(Map<String, dynamic> jsonD) => VariantModel(
    id: jsonD['id'] as int? ?? 0,
    weight: jsonD['weight'] as String? ?? 'weight is not available',
    size: jsonD['size'] as String? ?? 'size is not available',
    price: jsonD['price'] as String? ?? 'price is not available',
    stock: jsonD['stock'] as int? ?? 0,
    is_available: jsonD['is_available'] as bool? ?? false,
  );
}

//review class Model(),
class ReviewDataModel extends ReviewEntity {
  ReviewDataModel({
    required super.id,
    required super.userName,
    required super.rating,
    required super.comment,
    required super.product,
    required super.createdAt,
  });
  //json to model conversion
  factory ReviewDataModel.fromJson(Map<String, dynamic> data) =>
      ReviewDataModel(
        id: data['id'] as int? ?? 0,
        userName: data['user_name'] as String? ?? 'no name available',
        rating: data['rating'] as int? ?? 0,
        comment: data['comment'] as String? ?? 'no comment available',
        product: data['product'] as int? ?? 0,
        createdAt: data['created_at'] as String? ?? ' date not available',
      );
}
