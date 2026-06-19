import 'dart:async';
import 'package:cake_home/Core/Network/Interceptor.dart';
import 'package:cake_home/Core/Storage/secure_token_storage.dart';
import 'package:cake_home/Core/Storage/token_storage.dart';
import 'package:cake_home/Features/Authentication/Login/Data/Datasource/login_remote_data.dart';
import 'package:cake_home/Features/Authentication/Login/Data/Repository/login_repo_data.dart';
import 'package:cake_home/Features/Authentication/Login/Domain/Entity/login_model.dart';
import 'package:cake_home/Features/Authentication/Login/Domain/useCase/loginUseCase.dart';
import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final tokenStorageProvider = Provider<TokenStorage>((ref) {
  return StorageImplement();
});
//initlizating the dio with url
final dioProvider = Provider<Dio>((ref) {
  final dio = Dio(BaseOptions(baseUrl: 'http://127.0.0.1:8000/api/'));
  final tokenS = ref.read(tokenStorageProvider); //reading token storage
  final interceptor = AuthInterceptor(
    storage: tokenS,
  ); //injecting token storage to interceptor
  dio.interceptors.add(interceptor); //injecting interceptor to dio interceptor
  return dio; // returns dio with interceptor
});
//injection into the remote data source class in data Layer
final remoteDataProvider = Provider<LoginRemoteDataSource>((ref) {
  final readDio = ref.watch(dioProvider);
  return LoginRemoteDataSource(dio: readDio);
});
final dataRepoProvider = Provider<LoginRepoImplement>((ref) {
  final readRemoteData = ref.read(remoteDataProvider);
  final readTokenStorage = ref.read(
    tokenStorageProvider,
  ); // reading token storage
  return LoginRepoImplement(
    dataSource: readRemoteData,
    storage:
        readTokenStorage, //inejecting token storage to repository to access token
  );
});
final useCaseProvider = Provider<LoginUseCase>((ref) {
  final readRepoData = ref.read(dataRepoProvider);
  return LoginUseCase(loginRepository: readRepoData);
});

class LoginService extends AsyncNotifier<LoginResponse?> {
  @override
  //setting asyn login responses value usiing build method
  Future<LoginResponse?> build() async {
    return null;
  }

  Future<void> loginCrediential(LoginModel model) async {
    try {
      state = AsyncLoading(); //make state waiting
      state = await AsyncValue.guard(() {
        final usecase = ref.read(useCaseProvider);
        final result = usecase.loginInfo(model);
        return result;
      });
      print(state.value!.refreshToken);
    } catch (e) {
      print('error is:$e');
    }
  }
}

final LoginServiceProvider =
    AsyncNotifierProvider<LoginService, LoginResponse?>(LoginService.new);

class AuthNotifier extends AsyncNotifier<bool> {
  late final TokenStorage tokenStore;
  @override
  // build() is to initialize the value. it does not re-run to update state
  Future<bool> build() async {
    tokenStore = ref.read(tokenStorageProvider);
    final token = await tokenStore.getAccessToken();
    return token != null;
  }

  Future<void> logIn() async {
    state = const AsyncData(true);
  }

  Future<void> logout() async {
    await tokenStore.clear();
    state = const AsyncData(false);
  }
}

final AuthNotifierProvider = AsyncNotifierProvider<AuthNotifier, bool>(
  AuthNotifier.new,
);
