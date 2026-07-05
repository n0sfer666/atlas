import 'package:intl/intl.dart';

class Formatters {
  const Formatters._();

  static final NumberFormat _decimal = NumberFormat.decimalPattern('en_US');

  static String integer(num value) => _decimal.format(value);

  static String compact(num value) {
    if (value >= 1e12) return '${_trim(value / 1e12)}T';
    if (value >= 1e9) return '${_trim(value / 1e9)}B';
    if (value >= 1e6) return '${_trim(value / 1e6)}M';
    if (value >= 1e3) return '${_trim(value / 1e3)}K';
    return _decimal.format(value);
  }

  static String areaKm2(double value) => '${compact(value)} km²';

  static String density(num population, double area) {
    if (area <= 0) return '—';
    return '${_decimal.format((population / area).round())} /km²';
  }

  static String _trim(double value) {
    final fixed = value.toStringAsFixed(value >= 100 ? 0 : 1);
    return fixed.endsWith('.0') ? fixed.substring(0, fixed.length - 2) : fixed;
  }
}
