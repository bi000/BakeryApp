import 'package:dio/dio.dart';

class PaymentDataSource {
  final Dio dio;
  PaymentDataSource({required this.dio});
  Future<bool> verifyPayment(String paymentData) async {
    try {
      final response = await dio.post(
        'verify/',
        data: paymentData,
      );
      return response.statusCode == 200;
    } catch (e) {
      print('Payment verification failed: $e');
      return false;
    }
  }
}
