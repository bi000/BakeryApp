class CheckoutValidate {
  static String? validateUserName(String? username) {
    if (username == null || username.isEmpty) {
      return 'Name is required!';
    }

    if (username.length < 3) {
      return 'Name is too short';
    }

    return null;
  }

  static String? validateEmail(String? email) {
    if (email == null || email.isEmpty) {
      return 'Email is required!';
    }

    final emailRegEx = RegExp(r'^[^@]+@[^@]+\.[^@]+$');

    if (!emailRegEx.hasMatch(email)) {
      return 'Enter valid email';
    }

    return null;
  }

  static String? validatePhone(String? phone) {
    if (phone == null || phone.isEmpty) {
      return 'Phone number is required!';
    }

    final phoneRegEx = RegExp(r'^[0-9]{10}$');

    if (!phoneRegEx.hasMatch(phone)) {
      return 'Enter valid phone number';
    }

    return null;
  }

  static String? validateCountry(String? country) {
    if (country == null || country.isEmpty) {
      return 'Country is required!';
    }

    return null;
  }

  static String? validateCity(String? city) {
    if (city == null || city.isEmpty) {
      return 'City is required!';
    }

    return null;
  }

  static String? validateStreet(String? street) {
    if (street == null || street.isEmpty) {
      return 'Street is required!';
    }

    if (street.length < 5) {
      return 'Enter valid street address';
    }

    return null;
  }
}
