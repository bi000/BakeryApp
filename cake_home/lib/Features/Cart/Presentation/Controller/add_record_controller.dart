import 'package:cake_home/Core/Network/Interceptor.dart';
import 'package:cake_home/Core/Storage/secure_token_storage.dart';
import 'package:cake_home/Core/Storage/token_storage.dart';
import 'package:cake_home/Features/Cart/Data/DataSource/remoteData/add_cart_record.dart';
import 'package:cake_home/Features/Cart/Data/Repository/fetch_record.dart';
import 'package:cake_home/Features/Cart/Domain/Entity/cartModelEntity.dart';
import 'package:cake_home/Features/Cart/Domain/Entity/cart_record_entity.dart';
import 'package:cake_home/Features/Cart/Domain/useCase/addCartRecordUseCase.dart';
import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

// reading token storage for interceptor
final tokenStorageProvider = Provider<TokenStorage>((ref) {
  return StorageImplement();
});

final dioProvider = Provider<Dio>((ref) {
  final readStorage = ref.read(tokenStorageProvider); // reading secure storage
  final dio = Dio(
    BaseOptions(baseUrl: 'http://127.0.0.1:8000/product/'),
  ); // api url
  final interceptor = AuthInterceptor(
    storage: readStorage,
  ); // adding storage dependency to interceptor
  dio.interceptors.add(interceptor); // adding interceptor to dio interceptor
  return dio;
});
final addRecordDataSourceProvider = Provider<AddCartRecord>((ref) {
  final readDio = ref.read(dioProvider);
  return AddCartRecord(dio: readDio);
});
final addRecordRepositoryProvider = Provider<RecordRepositoryImpl>((ref) {
  final readAddRecordDataSource = ref.read(addRecordDataSourceProvider);
  return RecordRepositoryImpl(cartRecord: readAddRecordDataSource);
});
final addRecordUseCaseProvider = Provider<CartRecordUseCase>((ref) {
  final readRepository = ref.read(addRecordRepositoryProvider);
  return CartRecordUseCase(repository: readRepository);
});

class AddRecordNotifier extends AsyncNotifier<CartRecordResponseEntity?> {
  @override
  Future<CartRecordResponseEntity?> build() async {
    return null;
  }

  Future<void> addRecord(List<CartModelEntity> cartItems) async {
    final selectedItemList = cartItems.where((e) => e.isSelected).toList();
    final isQuantityValid = selectedItemList.every(
      (e) => e.quantity > 0 && e.quantity <= e.stock,
    );
    if (isQuantityValid && selectedItemList.isNotEmpty) {
      final recordData = selectedItemList.map((item) {
        return CartRecordEntity(
          id: item.productId,
          price: double.tryParse(item.price) ?? 0.0,
          quantity: item.quantity,
        );
      }).toList();
      state = const AsyncValue.loading();
      state = await AsyncValue.guard(() async {
        final useCase = ref.read(addRecordUseCaseProvider);
        final response = await useCase(recordData);
        return response;
      });
    }
  }
}

final addRecordProvider =
    AsyncNotifierProvider<AddRecordNotifier, CartRecordResponseEntity?>(() {
      return AddRecordNotifier();
    });
