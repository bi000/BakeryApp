class ReviewModel {
  final String? name;
  final String? email;
  final String? phone;
  final String? country;
  final String? city;
  final String? street;
  final String? payment;
  // constructor
  ReviewModel({
    this.name,
    this.email,
    this.phone,
    this.country,
    this.city,
    this.street,
    this.payment,
  });
  ReviewModel copyWith({
    final String? name,
    final String? email,
    final String? phone,
    final String? country,
    final String? city,
    final String? street,
    final String? payment,
  }) {
    return ReviewModel(
      name: name ?? this.name,
      email: email ?? this.email,
      phone: phone ?? this.phone,
      country: country ?? this.country,
      city: city ?? this.city,
      street: street ?? this.street,
      payment: payment ?? this.payment,
    );
  }
}

// product Information model
class ProductInformationModel {
  final List? selectedItems;
  final double? totalPrice;
  ProductInformationModel({this.selectedItems, this.totalPrice});
  ProductInformationModel copyWith({
    final List? selectedItems,
    final double? totalPrice,
  }) {
    return ProductInformationModel(
      selectedItems: selectedItems ?? this.selectedItems,
      totalPrice: totalPrice ?? this.totalPrice,
    );
  }
}
