class LoginModel {
  final String email;
  final String password;
  LoginModel({required this.email, required this.password});
}

//responed domain Model(),
class LoginResponse {
  final String message;
  final String accessToken;
  final String refreshToken;
  LoginResponse({
    required this.message,
    required this.accessToken,
    required this.refreshToken,
  });
}
