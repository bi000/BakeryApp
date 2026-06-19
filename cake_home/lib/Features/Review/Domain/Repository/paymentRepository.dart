// abstract class for payment repository
abstract class PaymentRepository {
  Future<bool> processPayment(String responseData);
}
