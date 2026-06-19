import 'package:cake_home/Features/Cart/Domain/Entity/cart_record_entity.dart';

abstract class RecordRepository {
  Future<CartRecordResponseEntity> addRecord(List<CartRecordEntity> recordData);
}
