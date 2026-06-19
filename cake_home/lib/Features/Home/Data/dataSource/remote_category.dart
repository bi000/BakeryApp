import 'package:cake_home/Features/Home/Data/modal/category_model.dart';
import 'package:dio/dio.dart';

class RemoteCategory {
  final Dio dio;
  RemoteCategory({required this.dio});
  Future<List<CategoryDataModel>> getCategoryItem() async {
    try {
      final responses = await dio.get('category/');
      return (responses.data as List)
          .map((e) => CategoryDataModel.fromJson(e))
          .toList();
    } on DioException catch (e) {
      print(e);
      throw Exception(e);
    }
  }
}
