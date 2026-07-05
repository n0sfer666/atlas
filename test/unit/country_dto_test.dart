import 'package:atlas/features/countries/data/country_dto.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('CountryDto.fromJson', () {
    test('maps a full payload', () {
      final country = CountryDto.fromJson(const {
        'cca3': 'FRA',
        'name': {'common': 'France', 'official': 'French Republic'},
        'region': 'Europe',
        'subregion': 'Western Europe',
        'population': 67000000,
        'area': 551695.0,
        'capital': ['Paris'],
        'flags': {'png': 'https://example.com/fr.png'},
        'flag': '🇫🇷',
        'languages': {'fra': 'French'},
        'currencies': {
          'EUR': {'name': 'Euro', 'symbol': '€'},
        },
      });

      expect(country.code, 'FRA');
      expect(country.name, 'France');
      expect(country.officialName, 'French Republic');
      expect(country.capital, 'Paris');
      expect(country.flagUrl, 'https://example.com/fr.png');
      expect(country.languages, ['French']);
      expect(country.currencies, ['Euro']);
    });

    test('applies safe defaults for missing fields', () {
      final country = CountryDto.fromJson(const {'cca3': 'XXX'});

      expect(country.name, 'Unknown');
      expect(country.population, 0);
      expect(country.area, 0);
      expect(country.capital, isNull);
      expect(country.languages, isEmpty);
      expect(country.currencies, isEmpty);
    });
  });
}
