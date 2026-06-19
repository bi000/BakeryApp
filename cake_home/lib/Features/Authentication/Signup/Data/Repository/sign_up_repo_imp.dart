import 'package:cake_home/Features/Authentication/Signup/Data/Datasource/sign_up_data.dart';
import 'package:cake_home/Features/Authentication/Signup/Data/Model/sign_up_data_model.dart';
import 'package:cake_home/Features/Authentication/Signup/Domain/Entities/signup_model.dart';
import 'package:cake_home/Features/Authentication/Signup/Domain/Repository/signup_repo.dart';

//decides where data comes from
// works as bridge between data and domain layer
class SignUpRepoImp extends SignupRepo {
  //data source class object injection
  final SignUpData signUpRepo;
  SignUpRepoImp({required this.signUpRepo}); // injection
  @override
  Future<Message> signup(SignupModel signUpModel) async {
    // assigning domain repository data to data layer model
    final model = SignUpDataModel(
      name: signUpModel.name,
      email: signUpModel.email,
      phone: signUpModel.phone,
      password: signUpModel.password,
      confirmPassword: signUpModel.confirmPassword,
    );
    return await signUpRepo.signupData(
      model,
    ); //returns response  provided by data layer class
  }
}
