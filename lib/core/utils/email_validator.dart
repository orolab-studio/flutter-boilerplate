import 'package:flutter_boilerplate/core/constants/validation_patterns.dart';

abstract final class EmailValidator {
  static final RegExp _emailPattern = RegExp(ValidationPatterns.email);

  static bool isValidEmail(String value) {
    return _emailPattern.hasMatch(value.trim());
  }
}
