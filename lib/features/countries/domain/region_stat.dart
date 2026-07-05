import 'package:flutter/foundation.dart';

import 'country.dart';

@immutable
class RegionStat {
  const RegionStat({
    required this.region,
    required this.countryCount,
    required this.population,
  });

  final String region;
  final int countryCount;
  final int population;

  static List<RegionStat> fromCountries(List<Country> countries) {
    final counts = <String, int>{};
    final populations = <String, int>{};
    for (final country in countries) {
      counts.update(country.region, (v) => v + 1, ifAbsent: () => 1);
      populations.update(
        country.region,
        (v) => v + country.population,
        ifAbsent: () => country.population,
      );
    }
    final stats = counts.keys
        .map(
          (region) => RegionStat(
            region: region,
            countryCount: counts[region]!,
            population: populations[region]!,
          ),
        )
        .toList()
      ..sort((a, b) => b.population.compareTo(a.population));
    return stats;
  }
}
