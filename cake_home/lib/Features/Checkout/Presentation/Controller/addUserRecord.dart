// dependency injection
// read secure storage
import 'package:cake_home/Core/Network/Interceptor.dart';
import 'package:cake_home/Core/Storage/secure_token_storage.dart';
import 'package:cake_home/Core/Storage/token_storage.dart';
import 'package:cake_home/Features/Checkout/Data/DataSource/RemoteDataSource/userRecordApiCall.dart';
import 'package:cake_home/Features/Checkout/Data/Repository/repoImplement.dart';
import 'package:cake_home/Features/Checkout/Domain/Entity/checkoutEntity.dart';
import 'package:cake_home/Features/Checkout/Domain/Entity/checkoutResponse.dart';
import 'package:cake_home/Features/Checkout/Domain/UseCase/userRecord.dart';
import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final tokenStorageProvider = Provider<TokenStorage>((ref) {
  return StorageImplement();
});
final dioProvider = Provider<Dio>((ref) {
  final readStorage = ref.read(tokenStorageProvider);
  final dio = Dio(BaseOptions(baseUrl: 'http://127.0.0.1:8000/product/'));
  // inject storage dependency into the interceptor
  final interceptor = AuthInterceptor(storage: readStorage);
  dio.interceptors.add(interceptor);
  return dio;
});
final addUserRecordProvider = Provider<AddUserInfo>((ref) {
  final dio = ref.read(dioProvider);
  return AddUserInfo(dio: dio);
});
final addUserRepoProvider = Provider<AddUserRepoImpl>((ref) {
  final userData = ref.read(addUserRecordProvider);
  return AddUserRepoImpl(userData: userData);
});
final addUserUseCaseProvider = Provider<AddUserRecordInfo>((ref) {
  final repository = ref.read(addUserRepoProvider);
  return AddUserRecordInfo(repository: repository);
});

class UserNotifier extends AsyncNotifier<CheckoutResponse?> {
  @override
  Future<CheckoutResponse?> build() async {
    return null;
  }

  Future<void> addRecord(CheckoutEntity data) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() async {
      final useCase = ref.read(addUserUseCaseProvider);
      final response = await useCase(data);
      return response;
    });
  }
}

final userRecordProvider =
    AsyncNotifierProvider<UserNotifier, CheckoutResponse?>(() {
      return UserNotifier();
    });
