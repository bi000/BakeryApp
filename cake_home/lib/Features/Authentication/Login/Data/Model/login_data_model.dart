import 'package:cake_home/Features/Authentication/Login/Domain/Entity/login_model.dart';

// model for response data
class LoginData extends LoginResponse {
  LoginData({
    required super.message,
    required super.accessToken,
    required super.refreshToken,
  });
  factory LoginData.fromJson(Map<String, dynamic> json) {
    //factory method
    return LoginData(
      message: json['message'] as String? ?? 'no message',
      accessToken: json['access'] as String? ?? 'not available',
      refreshToken: json['refresh'] as String? ?? 'not available',
    );
  }
  //entity Conversion(),
  LoginResponse toEntity() {
    return LoginResponse(
      message: message,
      accessToken: accessToken,
      refreshToken: refreshToken,
    );
  }
}

//data model for login
class LoginDataModel {
  final String email;
  final String password;
  LoginDataModel({required this.email, required this.password});
  //json Conversion(),
  Map<String, dynamic> toJson() {
    return {'email': email, 'password': password};
  }
}
