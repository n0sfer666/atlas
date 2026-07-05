import 'country.dart';

abstract interface class CountriesRepository {
  Future<List<Country>> fetchAll();
}
