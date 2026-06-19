import 'package:cake_home/Features/Checkout/Presentation/Controller/checkout_state.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class PaymentNotifier extends StateNotifier<CheckoutState> {
  PaymentNotifier() : super(CheckoutState());
  void setPayment(String payment) {
    state = state.copyWith(paymentMethod: payment);
  }
}
final checkoutProvider = StateNotifierProvider<PaymentNotifier, CheckoutState>(
  (ref) => PaymentNotifier(),
);
