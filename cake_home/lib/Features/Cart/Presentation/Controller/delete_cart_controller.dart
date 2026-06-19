import 'package:cake_home/Features/Cart/Data/DataSource/localData/removeCart.dart';
import 'package:cake_home/Features/Cart/Data/Repository/deleteCartRepository.dart';
import 'package:cake_home/Features/Cart/Domain/Entity/cartModelEntity.dart';
import 'package:cake_home/Features/Cart/Domain/useCase/deleteCartItem.dart';
import 'package:cake_home/Features/Cart/Presentation/Controller/cart_controller.dart';
import 'package:cake_home/Features/ProductDetails/Data/Model/cart_data_model.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive_flutter/adapters.dart';

// dependency injection
final hiveProvider = Provider<Box<CartModel>>((ref) {
  return Hive.box<CartModel>('cartBox');
});
final deleteCartDataSourceProvider = Provider<RemoveCart>((ref) {
  final readHive = ref.read(hiveProvider);
  return RemoveCart(box: readHive);
});
final deleteRepoImpl = Provider<DeleteCartImpl>((ref) {
  final readRepo = ref.read(deleteCartDataSourceProvider);
  return DeleteCartImpl(removeCart: readRepo);
});
final deleteUseCaseProvider = Provider<DeleteItem>((ref) {
  final readUseCase = ref.read(deleteRepoImpl);
  return DeleteItem(removeItem: readUseCase);
});

class DeleteCartItemNotifier
    extends FamilyAsyncNotifier<ResponseMsg?, RemoveItemEntity> {
  late RemoveItemEntity productId;
  @override
  Future<ResponseMsg?> build(RemoveItemEntity id) async {
    productId = id;
    return null;
  }

  Future<void> deleteItm() async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(() async {
      final useCase = ref.read(deleteUseCaseProvider);
      final result = useCase(productId);
      // refresh the ui
      ref.read(cartNotifierProvider.notifier).refresh();
      return result;
    });
  }
}

final getDeleteCartItemNotifier =
    AsyncNotifierProvider.family<
      DeleteCartItemNotifier,
      ResponseMsg?,
      RemoveItemEntity
    >(DeleteCartItemNotifier.new);
