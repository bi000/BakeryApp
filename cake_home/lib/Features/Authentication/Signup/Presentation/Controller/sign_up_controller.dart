import 'package:cake_home/Features/Authentication/Signup/Data/Datasource/sign_up_data.dart';
import 'package:cake_home/Features/Authentication/Signup/Data/Repository/sign_up_repo_imp.dart';
import 'package:cake_home/Features/Authentication/Signup/Domain/Entities/signup_model.dart';
import 'package:cake_home/Features/Authentication/Signup/Domain/UseCase/signup_usecase.dart';
import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

//injecting dependency
//setting url to Dio
final dioProvider = Provider<Dio>((ref) {
  return Dio(BaseOptions(baseUrl: 'http://127.0.0.1:8000/api/'));
});
//injecting dio  to data source
final signUpdataProvider = Provider<SignUpData>((ref) {
  final readDio = ref.read(dioProvider);
  return SignUpData(dio: readDio);
});
// injecting data source to repository
//connection betweeen data and domain
final repoDataProvider = Provider<SignUpRepoImp>((ref) {
  final readSignUpDataLayer = ref.read(signUpdataProvider);
  return SignUpRepoImp(signUpRepo: readSignUpDataLayer);
});
//injecting repository to use case
final usecaseProvider = Provider<SignUpUseCase>((ref) {
  final readRepo = ref.read(repoDataProvider);
  return SignUpUseCase(singUpRepository: readRepo);
});

class AuthService extends AsyncNotifier<Message?> {
  @override
  Future<Message?> build() async {
    return null;
  }

  Future<void> signUp(SignupModel model) async {
    state = const AsyncLoading(); //waits untill work is done.

    // Clean & recommended way
    state = await AsyncValue.guard(() async {
      final useCase = ref.read(usecaseProvider); // read here
      final result = await useCase(
        model,
      ); // useCase returns ApiResult<ApiMessage>
      return result;
    });
    print('stateMessage is:${state.value!.message}');
  }
}

final authServiceProvider = AsyncNotifierProvider<AuthService, Message?>(
  AuthService.new,
);
//dispose controller
