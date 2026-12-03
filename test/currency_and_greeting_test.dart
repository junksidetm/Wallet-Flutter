import 'package:flutter_test/flutter_test.dart';
import 'package:wallet/core/services/currency_engine.dart';
import 'package:wallet/core/services/greeting_service.dart';

void main() {
  group('CurrencyEngine large amount compact formatting', () {
    test('detects more than 10 integer digits excluding decimals', () {
      expect(CurrencyEngine.isRawOverTenIntegerDigits('1000000000'), isFalse);
      expect(CurrencyEngine.isRawOverTenIntegerDigits('1000000000.99'), isFalse);
      expect(CurrencyEngine.isRawOverTenIntegerDigits('10000000000'), isTrue);
      expect(
        CurrencyEngine.isRawOverTenIntegerDigits('100000000000000000000'),
        isTrue,
      );
    });

    test('formats huge amounts into compact exponential notation', () {
      expect(
        CurrencyEngine.formatCompactExponent('100000000000000000000'),
        equals('1e+20'),
      );
      expect(
        CurrencyEngine.formatCompactExponent('12345678901'),
        equals('1.23e+10'),
      );
      expect(
        CurrencyEngine.formatCompactExponent('15000000000'),
        equals('1.5e+10'),
      );
      expect(
        CurrencyEngine.formatCurrency(1e20, 'USD', showSymbol: false),
        equals('1e+20'),
      );
      expect(
        CurrencyEngine.isRawOverTenIntegerDigits('1e+21'),
        isTrue,
      );
      expect(
        CurrencyEngine.formatCompactExponent('1e+21'),
        equals('1e+21'),
      );
      expect(
        CurrencyEngine.formatEditableAmount(1e21),
        equals('1000000000000000000000'),
      );
      expect(
        CurrencyEngine.formatEditableAmount(24.6),
        equals('24.6'),
      );
    });
  });

  group('GreetingService', () {
    test('returns greeting with userName', () {
      final service = GreetingService();
      final greeting = service.getGreeting(userName: 'Abhi');
      expect(greeting, isNotEmpty);
      expect(greeting.contains('Abhi'), isTrue);
    });
  });
}
