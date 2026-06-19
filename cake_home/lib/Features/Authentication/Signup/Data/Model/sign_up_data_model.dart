import 'package:cake_home/Features/Authentication/Signup/Domain/Entities/signup_model.dart';

class SignUpDataModel {
  final String name;
  final String email;
  final String phone;
  final String password;
  final String confirmPassword;
  SignUpDataModel({
    required this.name,
    required this.email,
    required this.phone,
    required this.password,
    required this.confirmPassword,
  });

  Map<String, dynamic> toJson() {
    return {
      'full_name': name,
      'email': email,
      'phone': phone,
      'password': password,
      'confirm_password': confirmPassword,
    };
  }
}

class ApiMessage extends Message {
  ApiMessage({required super.message});
  // factory method
  factory ApiMessage.fromJson(Map<String, dynamic> json) {
    //returns ApiMessage class with filled all data of property
    return ApiMessage(
      message: json['message'] as String? ?? "Error while fetching data",
    );
  }
  //converts Data layer model to entity model
  Message toEntity() {
    return Message(message: message);
  }
}
