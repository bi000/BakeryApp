import 'package:cake_home/Features/Authentication/Login/Domain/Entity/login_model.dart';

abstract class LoginRepoInterface {
  Future<LoginResponse> Login(LoginModel logindata);
}
