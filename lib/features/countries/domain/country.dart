import 'package:flutter/foundation.dart';

@immutable
class Country {
  const Country({
    required this.code,
    required this.name,
    required this.officialName,
    required this.region,
    required this.subregion,
    required this.population,
    required this.area,
    required this.capital,
    required this.flagUrl,
    required this.flagEmoji,
    required this.languages,
    required this.currencies,
  });

  final String code;
  final String name;
  final String officialName;
  final String region;
  final String subregion;
  final int population;
  final double area;
  final String? capital;
  final String flagUrl;
  final String flagEmoji;
  final List<String> languages;
  final List<String> currencies;

  double get density => area > 0 ? population / area : 0;

  @override
  bool operator ==(Object other) =>
      identical(this, other) || other is Country && other.code == code;

  @override
  int get hashCode => code.hashCode;
}
