import 'package:atlas/features/countries/application/countries_filter.dart';
import 'package:flutter_test/flutter_test.dart';

import '../support/sample_countries.dart';

void main() {
  group('CountriesFilter.apply', () {
    test('returns all when no filter is set, sorted by population desc', () {
      const filter = CountriesFilter();
      final result = filter.apply(sampleCountries);

      expect(result.length, sampleCountries.length);
      expect(result.first.name, 'China');
      expect(result.last.name, 'France');
    });

    test('filters by region', () {
      const filter = CountriesFilter(region: 'Asia');
      final result = filter.apply(sampleCountries);

      expect(result.map((c) => c.name), ['China', 'India']);
    });

    test('filters by case-insensitive name query', () {
      const filter = CountriesFilter(query: 'GERMA');
      final result = filter.apply(sampleCountries);

      expect(result.single.name, 'Germany');
    });

    test('sorts by name ascending', () {
      const filter = CountriesFilter(
        sortField: SortField.name,
        sortDirection: SortDirection.asc,
      );
      final result = filter.apply(sampleCountries);

      expect(result.first.name, 'China');
      expect(result[1].name, 'France');
    });

    test('sorts by area descending', () {
      const filter = CountriesFilter(sortField: SortField.area);
      final result = filter.apply(sampleCountries);

      expect(result.first.name, 'China');
    });

    test('combines region and query', () {
      const filter = CountriesFilter(region: 'Europe', query: 'france');
      final result = filter.apply(sampleCountries);

      expect(result.single.name, 'France');
    });
  });
}
