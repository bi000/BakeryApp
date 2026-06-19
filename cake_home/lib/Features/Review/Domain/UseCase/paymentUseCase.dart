import 'package:cake_home/Features/Review/Domain/Repository/paymentRepository.dart';

class PaymentUseCase {
  final PaymentRepository respository;
  PaymentUseCase({required this.respository});
  Future<bool> call(String responseData) async {
    return await respository.processPayment(responseData);
  }
}
