import 'package:cake_home/Core/Storage/secure_token_storage.dart';
import 'package:cake_home/Features/Authentication/Login/Data/Datasource/login_remote_data.dart';
import 'package:cake_home/Features/Authentication/Login/Data/Model/login_data_model.dart';
import 'package:cake_home/Features/Authentication/Login/Domain/Entity/login_model.dart';
import 'package:cake_home/Features/Authentication/Login/Domain/Repository/login_repository_interface.dart';

class LoginRepoImplement extends LoginRepoInterface {
  final LoginRemoteDataSource dataSource;
  final TokenStorage storage;
  LoginRepoImplement({required this.dataSource, required this.storage});
  @override
  Future<LoginResponse> Login(LoginModel loginData) async {
    final info = LoginDataModel(
      email: loginData.email,
      password: loginData.password,
    );

    final data = await dataSource.login(
      info,
    ); //calling it means returning login resposes;
    await storage.saveToken(data.accessToken, data.refreshToken);
    return data;
  }
}
