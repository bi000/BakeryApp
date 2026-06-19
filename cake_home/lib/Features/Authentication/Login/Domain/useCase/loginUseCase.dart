import 'package:cake_home/Core/Storage/secure_token_storage.dart';
import 'package:cake_home/Features/Authentication/Login/Domain/Entity/login_model.dart';
import 'package:cake_home/Features/Authentication/Login/Domain/Repository/login_repository_interface.dart';

class LoginUseCase {
  final LoginRepoInterface loginRepository;
  LoginUseCase({required this.loginRepository});
  Future<LoginResponse> loginInfo(LoginModel loginInfo) async {
    return await loginRepository.Login(loginInfo);
  }
}

class IsLoggedInUser {
  final TokenStorage tokenStorage;
  IsLoggedInUser({required this.tokenStorage});
  Future<bool> call() async {
    final readAccessToken = await tokenStorage.getAccessToken();
    print('myAccess token is = $readAccessToken');
    return readAccessToken != null;
  }
}
