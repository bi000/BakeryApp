import 'package:cake_home/Features/Cart/Domain/Entity/cartModelEntity.dart';

class DeleteCartModel {
  final int itemId;
  final String size;
  DeleteCartModel({required this.itemId, required this.size});
}

class SuccessModel {
  final bool success;
  SuccessModel({required this.success});
  ResponseMsg toEntity() => ResponseMsg(success: success);
}
