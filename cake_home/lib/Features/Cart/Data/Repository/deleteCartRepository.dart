import 'package:cake_home/Features/Cart/Data/DataSource/localData/removeCart.dart';
import 'package:cake_home/Features/Cart/Data/Model/deleteCartModel.dart';
import 'package:cake_home/Features/Cart/Domain/Entity/cartModelEntity.dart';
import 'package:cake_home/Features/Cart/Domain/Repository/deleteCartRepo.dart';

class DeleteCartImpl extends DeleteCartRepo {
  final RemoveCart removeCart;
  DeleteCartImpl({required this.removeCart});
  @override
  Future<ResponseMsg> deleteItem(RemoveItemEntity id) async {
    print(id.productId);
    final model = DeleteCartModel(itemId: id.productId, size: id.size);
    final response = await removeCart.deleteCartItem(model);
    return ResponseMsg(success: response.success);
  }
}
