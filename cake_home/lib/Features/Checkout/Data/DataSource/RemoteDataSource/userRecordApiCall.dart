import 'package:cake_home/Features/Checkout/Data/Model/GetUserInfo.dart';
import 'package:cake_home/Features/Checkout/Data/Model/addUserInfo.dart';
import 'package:dio/dio.dart';

class AddUserInfo {
  final Dio dio;
  AddUserInfo({required this.dio});
  Future<GetUserModel> addInfo(AddUserRecordModel data) async {
    print('userRecord${data.toJson()}');

    try {
      final response = await dio.post(
        'createUserAddress/',
        data: data.toJson(),
      );
      print(response);
      if (response.statusCode == 201 || response.statusCode == 200) {
        return GetUserModel.fromJson(response.data);
      }
      throw Exception(
        'Request failed with status code: ${response.statusCode}',
      );
    } on DioException catch (e) {
      throw Exception(
        e.response?.data['message'] ?? 'Failed to add user record',
      );
    } catch (e) {
      throw Exception('Failed to add user record: $e');
    }
  }
}
