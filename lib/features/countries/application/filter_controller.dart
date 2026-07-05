import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'countries_filter.dart';

class FilterController extends Notifier<CountriesFilter> {
  @override
  CountriesFilter build() => const CountriesFilter();

  void setQuery(String query) => state = state.copyWith(query: query);

  void setRegion(String region) => state = state.copyWith(region: region);

  void setSortField(SortField field) {
    if (state.sortField == field) {
      toggleDirection();
      return;
    }
    state = state.copyWith(sortField: field);
  }

  void toggleDirection() {
    final next = state.sortDirection == SortDirection.asc
        ? SortDirection.desc
        : SortDirection.asc;
    state = state.copyWith(sortDirection: next);
  }
}
