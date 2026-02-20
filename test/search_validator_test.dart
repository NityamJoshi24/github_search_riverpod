import 'package:flutter_test/flutter_test.dart';
import 'package:github_riverpod/core/validators/search_validator.dart';

void main() {
  group('SearchValidator', () {
    test('returns null for empty query', () {
      expect(SearchValidator.validate(''), isNull);
    });

    test('returns error for query length < 3', () {
      expect(SearchValidator.validate('ab'), 'Minimum 3 characters required');
    });

    test('returns error for invalid characters', () {
      expect(
        SearchValidator.validate('user@123'),
        'Only letters, numbers and hyphens allowed',
      );
    });

    test('returns null for valid query', () {
      expect(SearchValidator.validate('flutter'), isNull);
    });

    test('returns null for query with hyphens', () {
      expect(SearchValidator.validate('google-flutter'), isNull);
    });
  });
}
