// validating the text form field
class Validator {
  //text field validation
  static String? validateTextField(String? value) {
    if (value == null || value.isEmpty) {
      return 'Please enter full name';
    }
    return null;
  }

  static String? validateEmail(String? value) {
    if (value == null || value.isEmpty) {
      return 'Email is required';
    }
    final emailRegex = RegExp(r'^[^@]+@[^@]+\.[^@]+');
    if (!emailRegex.hasMatch(value)) {
      return 'Enter a valid email';
    }
    return null;
  }

  // validating password
  static String? validatePassword(String? value) {
    if (value == null || value.isEmpty) {
      return 'Password  is required';
    }
    if (value.length < 8) {
      return 'Password must be at least 8 characters';
    }
    return null;
  }

  // validating confirm password
  static String? confirmPass(String? value, String? password) {
    if (value == null || value.isEmpty) {
      return 'Confirm password is required';
    }
    if (value != password) {
      return 'Password does not match';
    }
    return null;
  }

  static String? validatePhone(String? value) {
    if (value == null || value.isEmpty) {
      return 'Password  is required';
    }
    if (value.length != 10) {
      return 'Contact should be 10 digits ';
    }
    return null;
  }
}
