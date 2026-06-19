class AddUserRecordModel {
  final String name;
  final String email;
  final String phone;
  final String country;
  final String city;
  final String street;
  final String? payment;
  // constructor
  AddUserRecordModel({
    required this.name,
    required this.email,
    required this.phone,
    required this.country,
    required this.street,
    required this.city,
    required this.payment,
  });
  // map conversion
  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'email': email,
      'phone': phone,
      'country': country,
      'state': street,
      'city': city,
      'payment_method': payment,
    };
  }
}
