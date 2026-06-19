import 'package:cake_home/Features/Cart/Data/DataSource/remoteData/add_cart_record.dart';
import 'package:cake_home/Features/Cart/Data/Model/addRecord.dart';
import 'package:cake_home/Features/Cart/Domain/Entity/cart_record_entity.dart';
import 'package:cake_home/Features/Cart/Domain/Repository/recordRepository.dart';

class RecordRepositoryImpl extends RecordRepository {
  // dependency injection for AddCartRecord datasource
  final AddCartRecord cartRecord;
  RecordRepositoryImpl({required this.cartRecord});
  @override
  Future<CartRecordResponseEntity> addRecord(
    List<CartRecordEntity> recordData,
  ) async {
    try {
      // convert List<CartRecordEntity> to CartRecordModel
      final List<CartRecordModel> cartRecordModels = recordData
          .map(
            (record) => CartRecordModel(
              id: record.id,
              quantity: record.quantity,
              price: record.price,
            ),
          )
          .toList();
      final response = await cartRecord.addCartRecord(cartRecordModels);
      return response.toEntity();
    } catch (e) {
      rethrow;
    }
  }
}
