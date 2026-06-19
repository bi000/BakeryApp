import 'package:cake_home/Features/Authentication/Login/Data/Model/login_data_model.dart';
import 'package:cake_home/Features/Authentication/Login/Domain/Entity/login_model.dart';
import 'package:dio/dio.dart';

class LoginRemoteDataSource {
  final Dio dio;
  LoginRemoteDataSource({required this.dio});
  Future<LoginResponse> login(LoginDataModel data) async {
    //login method returns login responses
    try {
      final responses = await dio.post('login/', data: data.toJson());
      print(data.toJson());
      print(responses);
      final serverResponse = LoginData.fromJson(responses.data);
      return serverResponse.toEntity(); //return login responses
    } on DioException catch (e) {
      print('$e');
      rethrow;
    } catch (e) {
      rethrow;
    }
  }
}
