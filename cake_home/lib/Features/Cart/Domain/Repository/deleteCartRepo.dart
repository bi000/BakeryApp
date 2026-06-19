import 'package:cake_home/Features/Cart/Domain/Entity/cartModelEntity.dart';

abstract class DeleteCartRepo {
  Future<ResponseMsg> deleteItem(RemoveItemEntity id);
}
