import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../domain/country.dart';
import 'countries_providers.dart';

class CountriesController extends AsyncNotifier<List<Country>> {
  @override
  Future<List<Country>> build() {
    return ref.watch(countriesRepositoryProvider).fetchAll();
  }

  Future<void> refresh() async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(
      () => ref.read(countriesRepositoryProvider).fetchAll(),
    );
  }
}
