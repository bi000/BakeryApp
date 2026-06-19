//model for data. no  ui and logic
class SignupModel {
  final String name;
  final String email;
  final String phone;
  final String password;
  final String confirmPassword;
  SignupModel({
    required this.name,
    required this.email,
    required this.phone,
    required this.password,
    required this.confirmPassword,
  });
}

class Message {
  final String message;
  Message({required this.message});
}
