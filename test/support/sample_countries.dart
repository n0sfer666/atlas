import 'package:atlas/features/countries/domain/countries_repository.dart';
import 'package:atlas/features/countries/domain/country.dart';

Country buildCountry({
  required String code,
  required String name,
  String region = 'Europe',
  String subregion = 'Western Europe',
  int population = 1000000,
  double area = 1000,
  String? capital = 'Capital',
  List<String> languages = const ['Lang'],
  List<String> currencies = const ['Currency'],
}) {
  return Country(
    code: code,
    name: name,
    officialName: 'Official $name',
    region: region,
    subregion: subregion,
    population: population,
    area: area,
    capital: capital,
    flagUrl: '',
    flagEmoji: '🏳️',
    languages: languages,
    currencies: currencies,
  );
}

final List<Country> sampleCountries = [
  buildCountry(
    code: 'CHN',
    name: 'China',
    region: 'Asia',
    population: 1400000000,
    area: 9600000,
  ),
  buildCountry(
    code: 'IND',
    name: 'India',
    region: 'Asia',
    population: 1380000000,
    area: 3287000,
  ),
  buildCountry(
    code: 'NGA',
    name: 'Nigeria',
    region: 'Africa',
    population: 206000000,
    area: 923768,
  ),
  buildCountry(
    code: 'DEU',
    name: 'Germany',
    region: 'Europe',
    population: 83000000,
    area: 357022,
  ),
  buildCountry(
    code: 'FRA',
    name: 'France',
    region: 'Europe',
    population: 67000000,
    area: 551695,
  ),
];

class FakeCountriesRepository implements CountriesRepository {
  FakeCountriesRepository(this.data);

  final List<Country> data;

  @override
  Future<List<Country>> fetchAll() async => data;
}
