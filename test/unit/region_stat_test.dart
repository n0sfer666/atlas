import 'package:atlas/features/countries/domain/region_stat.dart';
import 'package:flutter_test/flutter_test.dart';

import '../support/sample_countries.dart';

void main() {
  group('RegionStat.fromCountries', () {
    test('groups by region and sorts by population descending', () {
      final stats = RegionStat.fromCountries(sampleCountries);

      expect(stats.map((s) => s.region), ['Asia', 'Africa', 'Europe']);
      expect(stats.first.countryCount, 2);
      expect(stats.first.population, 1400000000 + 1380000000);
    });

    test('returns empty list for empty input', () {
      expect(RegionStat.fromCountries(const []), isEmpty);
    });
  });
}
