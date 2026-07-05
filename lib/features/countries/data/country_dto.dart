import '../domain/country.dart';

class CountryDto {
  const CountryDto._();

  static List<Country> listFromDynamic(List<dynamic> raw) => raw
      .whereType<Map<String, dynamic>>()
      .map(fromJson)
      .where((country) => country.region.isNotEmpty && country.code.isNotEmpty)
      .toList();

  static Country fromJson(Map<String, dynamic> json) {
    final name = _asMap(json['name']);
    final flags = _asMap(json['flags']);
    return Country(
      code: (json['cca3'] as String?) ?? '',
      name: (name['common'] as String?) ?? 'Unknown',
      officialName: (name['official'] as String?) ?? '',
      region: (json['region'] as String?) ?? '',
      subregion: (json['subregion'] as String?) ?? '',
      population: _asInt(json['population']),
      area: _asDouble(json['area']),
      capital: _firstString(json['capital']),
      flagUrl: (flags['png'] as String?) ?? (flags['svg'] as String?) ?? '',
      flagEmoji: (json['flag'] as String?) ?? '',
      languages: _values(json['languages']),
      currencies: _currencyNames(json['currencies']),
    );
  }

  static Map<String, dynamic> _asMap(Object? value) =>
      value is Map<String, dynamic> ? value : const {};

  static int _asInt(Object? value) =>
      value is num ? value.toInt() : 0;

  static double _asDouble(Object? value) =>
      value is num ? value.toDouble() : 0;

  static String? _firstString(Object? value) {
    if (value is List && value.isNotEmpty && value.first is String) {
      return value.first as String;
    }
    return null;
  }

  static List<String> _values(Object? value) {
    if (value is Map) {
      return value.values.whereType<String>().toList();
    }
    return const [];
  }

  static List<String> _currencyNames(Object? value) {
    if (value is Map) {
      return value.values
          .whereType<Map<String, dynamic>>()
          .map((currency) => currency['name'])
          .whereType<String>()
          .toList();
    }
    return const [];
  }
}
