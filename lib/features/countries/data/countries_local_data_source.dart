import 'dart:convert';

import 'package:flutter/services.dart';

import '../domain/country.dart';
import 'country_dto.dart';

class CountriesLocalDataSource {
  CountriesLocalDataSource({AssetBundle? bundle}) : _bundle = bundle ?? rootBundle;

  static const String _asset = 'assets/countries.json';

  final AssetBundle _bundle;

  Future<List<Country>> fetchAll() async {
    final raw = await _bundle.loadString(_asset);
    final decoded = jsonDecode(raw);
    if (decoded is! List) {
      throw Exception('Bundled dataset is malformed');
    }
    return CountryDto.listFromDynamic(decoded);
  }
}
