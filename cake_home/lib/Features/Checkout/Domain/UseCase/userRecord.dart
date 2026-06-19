import 'package:cake_home/Features/Checkout/Domain/Entity/checkoutEntity.dart';
import 'package:cake_home/Features/Checkout/Domain/Entity/checkoutResponse.dart';
import 'package:cake_home/Features/Checkout/Domain/Repository/AddUserRecordRepo.dart';

class AddUserRecordInfo {
  final AddUserRepository repository;
  AddUserRecordInfo({required this.repository});
  Future<CheckoutResponse> call(CheckoutEntity recordData) async {
    return await repository.addUserRecord(recordData);
  }
}
