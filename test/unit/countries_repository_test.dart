import 'package:atlas/features/countries/data/countries_local_data_source.dart';
import 'package:atlas/features/countries/data/countries_remote_data_source.dart';
import 'package:atlas/features/countries/data/countries_repository_impl.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import '../support/sample_countries.dart';

class _MockRemote extends Mock implements CountriesRemoteDataSource {}

class _MockLocal extends Mock implements CountriesLocalDataSource {}

void main() {
  late _MockRemote remote;
  late _MockLocal local;
  late CountriesRepositoryImpl repository;

  setUp(() {
    remote = _MockRemote();
    local = _MockLocal();
    repository = CountriesRepositoryImpl(remote: remote, local: local);
  });

  test('uses remote data when it succeeds', () async {
    when(() => remote.fetchAll()).thenAnswer((_) async => sampleCountries);

    final result = await repository.fetchAll();

    expect(result, sampleCountries);
    verifyNever(() => local.fetchAll());
  });

  test('falls back to the bundled snapshot when remote throws', () async {
    when(() => remote.fetchAll()).thenThrow(Exception('offline'));
    when(() => local.fetchAll()).thenAnswer((_) async => sampleCountries);

    final result = await repository.fetchAll();

    expect(result, sampleCountries);
    verify(() => local.fetchAll()).called(1);
  });

  test('falls back to the bundled snapshot when remote is empty', () async {
    when(() => remote.fetchAll()).thenAnswer((_) async => const []);
    when(() => local.fetchAll()).thenAnswer((_) async => sampleCountries);

    final result = await repository.fetchAll();

    expect(result, sampleCountries);
    verify(() => local.fetchAll()).called(1);
  });
}
