import 'package:flutter_boilerplate/core/utils/email_validator.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('accepts a normal email address', () {
    expect(EmailValidator.isValidEmail('dev@example.com'), isTrue);
  });

  test('rejects malformed email addresses', () {
    expect(EmailValidator.isValidEmail('dev.example.com'), isFalse);
    expect(EmailValidator.isValidEmail('dev@example'), isFalse);
    expect(EmailValidator.isValidEmail(''), isFalse);
  });
}
