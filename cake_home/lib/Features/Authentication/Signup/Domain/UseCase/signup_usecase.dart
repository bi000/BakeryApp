import 'package:cake_home/Features/Authentication/Signup/Domain/Entities/signup_model.dart';
import 'package:cake_home/Features/Authentication/Signup/Domain/Repository/signup_repo.dart';

class SignUpUseCase {
  // Domain Repository  injection
  //connecting  domain repository with usecase
  final SignupRepo singUpRepository;
  SignUpUseCase({required this.singUpRepository});
  // call() is a special method recognized automatically by Dart
  Future<Message> call(SignupModel signupModel) async {
    // returns Messge Model
    //  this repository return type is message
    return await singUpRepository.signup(
      signupModel,
    ); // returns response provided by domain repository
  }
}
