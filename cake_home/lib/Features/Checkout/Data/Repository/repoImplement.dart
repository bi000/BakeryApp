import 'package:cake_home/Features/Checkout/Data/DataSource/RemoteDataSource/userRecordApiCall.dart';
import 'package:cake_home/Features/Checkout/Data/Model/addUserInfo.dart';
import 'package:cake_home/Features/Checkout/Domain/Entity/checkoutEntity.dart';
import 'package:cake_home/Features/Checkout/Domain/Entity/checkoutResponse.dart';
import 'package:cake_home/Features/Checkout/Domain/Repository/AddUserRecordRepo.dart';

class AddUserRepoImpl extends AddUserRepository {
  final AddUserInfo userData;
  AddUserRepoImpl({required this.userData});
  @override
  Future<CheckoutResponse> addUserRecord(CheckoutEntity data) async {
    final userRecord = AddUserRecordModel(
      name: data.name,
      email: data.email,
      phone: data.phone,
      country: data.country,
      street: data.street,
      city: data.city,
      payment: data.payment,
    );
    final responseData = await userData.addInfo(userRecord);
    return responseData.toEntity();
  }
}
