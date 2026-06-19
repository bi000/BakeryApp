import 'package:cake_home/Features/Cart/Domain/Entity/cart_record_entity.dart';
import 'package:cake_home/Features/Cart/Domain/Repository/recordRepository.dart';

class CartRecordUseCase {
  final RecordRepository repository;
  CartRecordUseCase({required this.repository});
  Future<CartRecordResponseEntity> call(
    List<CartRecordEntity> recordData,
  ) async {
    return await repository.addRecord(recordData);
  }
}
