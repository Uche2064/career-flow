import 'package:email_validator/email_validator.dart';

class Validators {
  static String? emailValidator(String? value) {
    if (value == null || value.isEmpty) {
      return 'Email is required';
    }
    if (!EmailValidator.validate(value)) {
      return 'Email is not valid';
    }
    return null;
  }

  static String? passwordValidator(String? value) {
    if (value == null || value.isEmpty) {
      return 'Password is required';
    }
    if (value.length < 6) {
      return 'Password must be at least 6 characters long';
    }
    return null;
  }

  static String? confirmPasswordValidator(String? value) {
    if (value == null || value.isEmpty) {
      return 'Confirm Password is required';
    }
    if (value.length < 6) {
      return 'Confirm Password must be at least 6 characters long';
    }
    return null;
  }

  static String? fullNameValidator(String? value) {
    if (value == null || value.isEmpty) {
      return 'Full Name is required';
    }
    if (value.length < 6) {
      return 'Full Name must be at least 6 characters long';
    }
    return null;
  }

  static String? passwordMatchValidator(
    String? password,
    String? confirmPassword,
  ) {
    if (password != confirmPassword) {
      return 'Passwords must be match';
    }
    return null;
  }
}
