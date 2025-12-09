import 'package:flutter/services.dart';

/// Phone number input formatter for Pakistani numbers (+92 XXX XXXXXXX)
class PhoneNumberFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    // Always ensure +92 prefix
    String text = newValue.text;

    // If user tries to delete +92, prevent it
    if (!text.startsWith('+92')) {
      text = '+92';
    }

    // Remove any non-digit characters except the leading +
    String digitsOnly = text.substring(3).replaceAll(RegExp(r'[^0-9]'), '');

    // Limit to 10 digits after +92
    if (digitsOnly.length > 10) {
      digitsOnly = digitsOnly.substring(0, 10);
    }

    // Format as +92 XXX XXXXXXX
    String formatted = '+92';
    if (digitsOnly.isNotEmpty) {
      formatted += ' ';
      if (digitsOnly.length <= 3) {
        formatted += digitsOnly;
      } else {
        formatted += digitsOnly.substring(0, 3);
        formatted += ' ';
        formatted += digitsOnly.substring(3);
      }
    }

    return TextEditingValue(
      text: formatted,
      selection: TextSelection.collapsed(offset: formatted.length),
    );
  }
}

/// CNIC input formatter (XXXXX-XXXXXXX-X)
class CNICFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    // Remove any non-digit characters
    String digitsOnly = newValue.text.replaceAll(RegExp(r'[^0-9]'), '');

    // Limit to 13 digits
    if (digitsOnly.length > 13) {
      digitsOnly = digitsOnly.substring(0, 13);
    }

    // Format as XXXXX-XXXXXXX-X
    String formatted = '';
    if (digitsOnly.isNotEmpty) {
      // First 5 digits
      if (digitsOnly.length <= 5) {
        formatted = digitsOnly;
      } else {
        formatted = digitsOnly.substring(0, 5);
        formatted += '-';

        // Next 7 digits
        if (digitsOnly.length <= 12) {
          formatted += digitsOnly.substring(5);
        } else {
          formatted += digitsOnly.substring(5, 12);
          formatted += '-';
          // Last digit
          formatted += digitsOnly.substring(12);
        }
      }
    }

    return TextEditingValue(
      text: formatted,
      selection: TextSelection.collapsed(offset: formatted.length),
    );
  }
}
