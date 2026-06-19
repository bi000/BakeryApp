import 'package:cake_home/Core/Utils/api_result.dart';
import 'package:cake_home/Features/Authentication/Signup/Data/Model/sign_up_data_model.dart';
import 'package:cake_home/Features/Authentication/Signup/Domain/Entities/signup_model.dart';
import 'package:dio/dio.dart';

//wraps dio
//converts model to api call
class SignUpData {
  final Dio dio;
  SignUpData({required this.dio});
  Future<Message> signupData(SignUpDataModel signupdata) async {
    try {
      print(signupdata.toJson());
      final response = await dio.post(
        'signup/',
        data: signupdata.toJson(),
      ); // json conversion
      final msg = ApiMessage.fromJson(
        response.data,
      ); // returns ApiMessage class with filled data
      return msg.toEntity(); // converts ApiMessage to Message
    } on DioException catch (e) {
      print("Dio Error: ${e.response?.data ?? e.message}");
      rethrow;
    } catch (e) {
      ApiResult.failure('Error: $e'); // return error message
      rethrow;
    }
  }
}
