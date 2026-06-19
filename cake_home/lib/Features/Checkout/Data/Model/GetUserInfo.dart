import 'package:cake_home/Features/Checkout/Domain/Entity/checkoutResponse.dart';

class GetUserModel {
  final bool success;
  final String name;
  final String email;
  final String phone;
  final String country;
  final String city;
  final String street;
  final String? payment;
  final String dates;
  GetUserModel({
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
  // json to data model conversion
  factory GetUserModel.fromJson(Map<String, dynamic> json) {
    final address = json['address'] as Map<String, dynamic>? ?? {};
    return GetUserModel(
      success: json['success'] as bool? ?? false,
      name: address['name'] as String? ?? 'no name',
      email: address['email'] as String? ?? 'no email',
      phone: address['phone'] as String? ?? 'no phone',
      country: address['country'] as String? ?? 'no country',
      street: address['state'] as String? ?? 'no street',
      city: address['city'] as String? ?? 'no city',
      payment: address['payment_method'] as String? ?? 'no payment',
      dates: address['created_at'] as String? ?? 'no dates',
    );
  }
  // data model to entity conversion
  CheckoutResponse toEntity() {
    return CheckoutResponse(
      success: success,
      name: name,
      email: email,
      phone: phone,
      country: country,
      street: street,
      city: city,
      payment: payment,
      dates: dates,
    );
  }
}
