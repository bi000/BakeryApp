import 'package:cake_home/Features/Authentication/Signup/Domain/Entities/signup_model.dart';

abstract class RemoveCartRepo {
  Future<Message> deleteItem(int productId);
}
