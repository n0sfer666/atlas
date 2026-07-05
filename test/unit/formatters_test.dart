import 'package:atlas/core/format/formatters.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('Formatters.compact', () {
    test('formats billions', () {
      expect(Formatters.compact(1400000000), '1.4B');
    });

    test('formats millions', () {
      expect(Formatters.compact(2500000), '2.5M');
    });

    test('formats thousands', () {
      expect(Formatters.compact(15000), '15K');
    });

    test('keeps small numbers grouped', () {
      expect(Formatters.compact(842), '842');
    });
  });

  group('Formatters.density', () {
    test('returns dash when area is zero', () {
      expect(Formatters.density(100, 0), '—');
    });

    test('rounds people per square kilometre', () {
      expect(Formatters.density(1000, 4), '250 /km²');
    });
  });

  test('integer groups thousands', () {
    expect(Formatters.integer(1234567), '1,234,567');
  });
}
