import 'package:cake_home/Features/Cart/Domain/Entity/cartModelEntity.dart';
import 'package:cake_home/Features/Cart/Domain/Repository/deleteCartRepo.dart';

class DeleteItem {
  DeleteCartRepo removeItem;
  DeleteItem({required this.removeItem});
  Future<ResponseMsg> call(RemoveItemEntity id) async {
    return await removeItem.deleteItem(id);
  }
}
