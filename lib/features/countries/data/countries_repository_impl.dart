import '../domain/countries_repository.dart';
import '../domain/country.dart';
import 'countries_local_data_source.dart';
import 'countries_remote_data_source.dart';

class CountriesRepositoryImpl implements CountriesRepository {
  const CountriesRepositoryImpl({required this.remote, required this.local});

  final CountriesRemoteDataSource remote;
  final CountriesLocalDataSource local;

  @override
  Future<List<Country>> fetchAll() async {
    try {
      final countries = await remote.fetchAll();
      if (countries.isNotEmpty) return countries;
      return local.fetchAll();
    } on Exception {
      return local.fetchAll();
    }
  }
}
