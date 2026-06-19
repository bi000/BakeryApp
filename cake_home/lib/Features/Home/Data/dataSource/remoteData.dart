import 'package:cake_home/Features/Home/Data/modal/BannerModel.dart';
import 'package:dio/dio.dart';

class BannerRemoteData {
  final Dio dio;
  BannerRemoteData({required this.dio});
  Future<List<ProductDataModel>> getBanner() async {
    try {
      final response = await dio.get('banner/');
      return (response.data as List)
          .map((e) => ProductDataModel.fromJson(e))
          .toList();
    } on DioException catch (e) {
      throw Exception(e);
    }
  }
}
