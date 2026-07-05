import 'package:flutter/foundation.dart';

import 'country.dart';

@immutable
class DashboardSummary {
  const DashboardSummary({
    required this.countryCount,
    required this.totalPopulation,
    required this.regionCount,
    required this.largest,
  });

  factory DashboardSummary.fromCountries(List<Country> countries) {
    if (countries.isEmpty) {
      return const DashboardSummary(
        countryCount: 0,
        totalPopulation: 0,
        regionCount: 0,
        largest: null,
      );
    }
    var totalPopulation = 0;
    final regions = <String>{};
    var largest = countries.first;
    for (final country in countries) {
      totalPopulation += country.population;
      regions.add(country.region);
      if (country.population > largest.population) largest = country;
    }
    return DashboardSummary(
      countryCount: countries.length,
      totalPopulation: totalPopulation,
      regionCount: regions.length,
      largest: largest,
    );
  }

  final int countryCount;
  final int totalPopulation;
  final int regionCount;
  final Country? largest;
}
