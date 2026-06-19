class CheckoutResponse {
  final bool success;
  final String name;
  final String email;
  final String phone;
  final String country;
  final String city;
  final String street;
  final String? payment;
  final String dates;
  // constructor
  CheckoutResponse({
    required this.success,
    required this.name,
    required this.email,
    required this.phone,
    required this.country,
    required this.street,
    required this.city,
    required this.payment,
    required this.dates,
  });
}
