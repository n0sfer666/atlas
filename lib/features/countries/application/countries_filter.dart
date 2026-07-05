import 'package:flutter/foundation.dart';

import '../domain/country.dart';

enum SortField {
  name('Name'),
  population('Population'),
  area('Area');

  const SortField(this.label);
  final String label;
}

enum SortDirection { asc, desc }

const String allRegions = 'All regions';

@immutable
class CountriesFilter {
  const CountriesFilter({
    this.query = '',
    this.region = allRegions,
    this.sortField = SortField.population,
    this.sortDirection = SortDirection.desc,
  });

  final String query;
  final String region;
  final SortField sortField;
  final SortDirection sortDirection;

  CountriesFilter copyWith({
    String? query,
    String? region,
    SortField? sortField,
    SortDirection? sortDirection,
  }) {
    return CountriesFilter(
      query: query ?? this.query,
      region: region ?? this.region,
      sortField: sortField ?? this.sortField,
      sortDirection: sortDirection ?? this.sortDirection,
    );
  }

  List<Country> apply(List<Country> source) {
    final trimmed = query.trim().toLowerCase();
    final filtered = source.where((country) {
      final matchesRegion = region == allRegions || country.region == region;
      final matchesQuery = trimmed.isEmpty ||
          country.name.toLowerCase().contains(trimmed) ||
          (country.capital?.toLowerCase().contains(trimmed) ?? false);
      return matchesRegion && matchesQuery;
    }).toList()
      ..sort((a, b) {
        final comparison = switch (sortField) {
          SortField.name => a.name.compareTo(b.name),
          SortField.population => a.population.compareTo(b.population),
          SortField.area => a.area.compareTo(b.area),
        };
        return sortDirection == SortDirection.asc ? comparison : -comparison;
      });
    return filtered;
  }
}
