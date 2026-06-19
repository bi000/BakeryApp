import 'package:cake_home/Features/Checkout/Domain/Entity/checkoutEntity.dart';
import 'package:cake_home/Features/Checkout/Domain/Entity/checkoutResponse.dart';

abstract class AddUserRepository {
  Future<CheckoutResponse> addUserRecord(CheckoutEntity recordData);
}
