import 'package:atlas/features/countries/domain/dashboard_summary.dart';
import 'package:flutter_test/flutter_test.dart';

import '../support/sample_countries.dart';

void main() {
  group('DashboardSummary.fromCountries', () {
    test('aggregates counts, population, regions and largest', () {
      final summary = DashboardSummary.fromCountries(sampleCountries);

      expect(summary.countryCount, 5);
      expect(summary.regionCount, 3);
      expect(summary.totalPopulation, 1400000000 + 1380000000 + 206000000 + 83000000 + 67000000);
      expect(summary.largest?.name, 'China');
    });

    test('returns empty summary for empty input', () {
      final summary = DashboardSummary.fromCountries(const []);

      expect(summary.countryCount, 0);
      expect(summary.totalPopulation, 0);
      expect(summary.regionCount, 0);
      expect(summary.largest, isNull);
    });
  });
}
