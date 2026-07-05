import 'package:atlas/features/countries/data/countries_local_data_source.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('bundled dataset loads, parses and looks sane', () async {
    final countries = await CountriesLocalDataSource().fetchAll();

    expect(countries.length, greaterThan(200));
    expect(countries.every((c) => c.region.isNotEmpty), isTrue);
    expect(countries.every((c) => c.code.length == 3), isTrue);

    final china = countries.firstWhere((c) => c.code == 'CHN');
    expect(china.population, greaterThan(1000000000));
    expect(china.flagUrl, contains('flagcdn.com'));
  });
}
