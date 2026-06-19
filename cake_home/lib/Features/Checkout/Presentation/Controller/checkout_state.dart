class CheckoutState {
  final String? paymentMethod;
  CheckoutState({this.paymentMethod});
  CheckoutState copyWith({final String? paymentMethod}) {
    return CheckoutState(paymentMethod: paymentMethod ?? this.paymentMethod);
  }
}
