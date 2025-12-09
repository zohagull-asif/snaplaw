/// Validation utilities for form inputs
class Validators {
  /// Email validation
  /// Returns null if valid, error message if invalid
  static String? validateEmail(String? value) {
    if (value == null || value.isEmpty) {
      return 'Email is required';
    }

    // Email regex pattern
    final emailRegex = RegExp(
      r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$',
    );

    if (!emailRegex.hasMatch(value)) {
      return 'Please enter a valid email address';
    }

    return null;
  }

  /// Password validation
  /// Must be 8+ characters with special chars, numbers, and letters
  /// Returns null if valid, error message if invalid
  static String? validatePassword(String? value) {
    if (value == null || value.isEmpty) {
      return 'Password is required';
    }

    if (value.length < 8) {
      return 'Password must be at least 8 characters';
    }

    // Check for at least one letter
    if (!RegExp(r'[a-zA-Z]').hasMatch(value)) {
      return 'Password must contain at least one letter';
    }

    // Check for at least one number
    if (!RegExp(r'[0-9]').hasMatch(value)) {
      return 'Password must contain at least one number';
    }

    // Check for at least one special character
    if (!RegExp(r'[!@#$%^&*(),.?":{}|<>]').hasMatch(value)) {
      return 'Password must contain at least one special character';
    }

    return null;
  }

  /// Phone number validation for Pakistan (+92)
  /// Returns null if valid, error message if invalid
  static String? validatePhoneNumber(String? value) {
    if (value == null || value.isEmpty) {
      return 'Phone number is required';
    }

    // Remove spaces and dashes for validation
    final cleanedValue = value.replaceAll(RegExp(r'[\s-]'), '');

    // Check if it starts with +92 and has 10 more digits (total 13 with +92)
    if (!cleanedValue.startsWith('+92')) {
      return 'Phone number must start with +92';
    }

    // Remove +92 and check remaining digits
    final digitsAfterCode = cleanedValue.substring(3);

    if (digitsAfterCode.length != 10) {
      return 'Phone number must have 10 digits after +92';
    }

    if (!RegExp(r'^[0-9]+$').hasMatch(digitsAfterCode)) {
      return 'Phone number must contain only digits after +92';
    }

    return null;
  }

  /// CNIC validation (13 digits)
  /// Returns null if valid, error message if invalid
  static String? validateCNIC(String? value) {
    if (value == null || value.isEmpty) {
      return 'CNIC is required';
    }

    // Remove dashes for validation
    final cleanedValue = value.replaceAll('-', '');

    if (cleanedValue.length != 13) {
      return 'CNIC must be exactly 13 digits';
    }

    if (!RegExp(r'^[0-9]+$').hasMatch(cleanedValue)) {
      return 'CNIC must contain only digits';
    }

    return null;
  }

  /// Full name validation
  /// Returns null if valid, error message if invalid
  static String? validateFullName(String? value) {
    if (value == null || value.isEmpty) {
      return 'Full name is required';
    }

    if (value.trim().length < 3) {
      return 'Full name must be at least 3 characters';
    }

    return null;
  }

  /// Generic required field validation
  static String? validateRequired(String? value, String fieldName) {
    if (value == null || value.isEmpty) {
      return '$fieldName is required';
    }
    return null;
  }
}
