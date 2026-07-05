import 'dart:convert';

import 'package:http/http.dart' as http;

import '../domain/country.dart';
import 'country_dto.dart';

class CountriesRemoteDataSource {
  CountriesRemoteDataSource({http.Client? client, Uri? source})
      : _client = client ?? http.Client(),
        _source = source ?? _defaultSource;

  static final Uri _defaultSource = Uri.parse(
    'https://raw.githubusercontent.com/n0sfer666/atlas/main/assets/countries.json',
  );

  final http.Client _client;
  final Uri _source;

  Future<List<Country>> fetchAll() async {
    final response =
        await _client.get(_source).timeout(const Duration(seconds: 15));
    if (response.statusCode != 200) {
      throw Exception('Remote source returned ${response.statusCode}');
    }
    final decoded = jsonDecode(response.body);
    if (decoded is! List) {
      throw Exception('Unexpected remote payload shape');
    }
    return CountryDto.listFromDynamic(decoded);
  }

  void dispose() => _client.close();
}
