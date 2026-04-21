import 'package:flutter_test/flutter_test.dart';
import 'package:dalil_app/core/utils/validators.dart';

void main() {
  group('Validators.phone', () {
    test('accepts valid Algerian mobile +213 6XX', () {
      expect(Validators.phone('+213600000000'), isNull);
    });

    test('accepts valid Algerian mobile +213 7XX', () {
      expect(Validators.phone('+213700000000'), isNull);
    });

    test('rejects empty string', () {
      expect(Validators.phone(''), isNotNull);
    });

    test('rejects short number', () {
      expect(Validators.phone('+2136'), isNotNull);
    });

    test('rejects non-Algerian prefix', () {
      expect(Validators.phone('+33612345678'), isNotNull);
    });
  });

  group('Validators.name', () {
    test('accepts valid Arabic name', () {
      expect(Validators.name('أحمد بن علي'), isNull);
    });

    test('accepts valid French name', () {
      expect(Validators.name('Ahmed Ben Ali'), isNull);
    });

    test('rejects empty', () {
      expect(Validators.name(''), isNotNull);
    });

    test('rejects single character', () {
      expect(Validators.name('A'), isNotNull);
    });
  });

  group('Validators.required', () {
    test('passes non-empty string', () {
      expect(Validators.required('hello'), isNull);
    });

    test('rejects empty string', () {
      expect(Validators.required(''), isNotNull);
    });

    test('rejects whitespace-only', () {
      expect(Validators.required('   '), isNotNull);
    });
  });
}
