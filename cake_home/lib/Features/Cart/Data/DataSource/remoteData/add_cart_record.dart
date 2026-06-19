import 'package:cake_home/Features/Cart/Data/Model/addRecord.dart';
import 'package:cake_home/Features/Cart/Data/Model/record_response.dart';
import 'package:dio/dio.dart';

class AddCartRecord {
  final Dio dio;
  AddCartRecord({required this.dio});
  Future<RecordResponseModel> addCartRecord(
    List<CartRecordModel> cartItems,
  ) async {
    try {
      print(cartItems.map((e) => e.toJson()).toList());
      final response = await dio.post(
        'createOrder/',
        data: {'items': cartItems.map((e) => e.toJson()).toList()},
      );
      print(response.data);
      final data = response.data;
      // json to model conversion
      return RecordResponseModel.fromJson(data);
    } catch (e) {
      rethrow;
    }
  }
}
