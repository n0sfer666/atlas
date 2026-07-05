import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../data/countries_local_data_source.dart';
import '../data/countries_remote_data_source.dart';
import '../data/countries_repository_impl.dart';
import '../domain/countries_repository.dart';
import '../domain/country.dart';
import '../domain/dashboard_summary.dart';
import '../domain/region_stat.dart';
import 'countries_controller.dart';
import 'countries_filter.dart';
import 'filter_controller.dart';

final countriesRemoteDataSourceProvider =
    Provider<CountriesRemoteDataSource>((ref) {
  final source = CountriesRemoteDataSource();
  ref.onDispose(source.dispose);
  return source;
});

final countriesLocalDataSourceProvider =
    Provider<CountriesLocalDataSource>((ref) => CountriesLocalDataSource());

final countriesRepositoryProvider = Provider<CountriesRepository>(
  (ref) => CountriesRepositoryImpl(
    remote: ref.watch(countriesRemoteDataSourceProvider),
    local: ref.watch(countriesLocalDataSourceProvider),
  ),
);

final countriesControllerProvider =
    AsyncNotifierProvider<CountriesController, List<Country>>(
  CountriesController.new,
);

final filterControllerProvider =
    NotifierProvider<FilterController, CountriesFilter>(FilterController.new);

final filteredCountriesProvider = Provider<List<Country>>((ref) {
  final all = ref.watch(countriesControllerProvider).value ?? const <Country>[];
  return ref.watch(filterControllerProvider).apply(all);
});

final availableRegionsProvider = Provider<List<String>>((ref) {
  final all = ref.watch(countriesControllerProvider).value ?? const <Country>[];
  final regions = all.map((country) => country.region).toSet().toList()..sort();
  return [allRegions, ...regions];
});

final regionStatsProvider = Provider<List<RegionStat>>(
  (ref) => RegionStat.fromCountries(ref.watch(filteredCountriesProvider)),
);

final summaryProvider = Provider<DashboardSummary>(
  (ref) => DashboardSummary.fromCountries(ref.watch(filteredCountriesProvider)),
);

final countryByCodeProvider = Provider.family<Country?, String>((ref, code) {
  final all = ref.watch(countriesControllerProvider).value ?? const <Country>[];
  for (final country in all) {
    if (country.code == code) return country;
  }
  return null;
});
