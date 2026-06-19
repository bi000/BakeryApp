import 'package:cake_home/Features/Authentication/Signup/Domain/Entities/signup_model.dart';

abstract class SignupRepo {
  //abstract interface which is implemented in data layer and
  // need to implement Future method 'signup' with parameters 'SignupModel'
  //method returns tupe is Message and method parameter is model created in domain layer
  Future<Message> signup(SignupModel signupModel);
}
