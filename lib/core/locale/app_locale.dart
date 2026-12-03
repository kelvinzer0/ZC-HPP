import 'package:intl/intl.dart';

/// App locale & currency settings
class AppLocale {
  // Prevents instantiation and extension
  AppLocale._();

  static const String appName = 'ZC HPP';
  static const String currencyCode = 'Rp';
  static const String currencySymbol = currencyCode;
  static const String dateFormat = 'dd MMM yyyy';
  static const String timeFormat = 'HH:mm';

  static final NumberFormat _currencyFormat = NumberFormat.currency(
    locale: 'id_ID',
    symbol: '',
    decimalDigits: 0,
  );

  /// Default currency code shown on currency text fields
  static String get defaultCurrencyCode => currencyCode;

  /// Format currency value (e.g. 5000 -> "Rp5.000")
  static String formatCurrency(double value) {
    return '$currencySymbol${_currencyFormat.format(value)}';
  }

  /// Format money value (e.g. 5000 -> "Rp5.000")
  static String formatMoney(double value) => formatCurrency(value);

  /// Format percentage value (e.g. 0.25 -> "25%")
  static String formatPercent(double value) {
    final rounded = (value * 100).round();
    return '$rounded%';
  }

  /// Format date value
  static String formatDate(DateTime date) {
    try {
      return DateFormat(dateFormat).format(date);
    } catch (_) {
      return date.toString();
    }
  }

  /// Format time value
  static String formatTime(DateTime date) {
    try {
      return DateFormat(timeFormat).format(date);
    } catch (_) {
      return date.toString();
    }
  }

  /// Format date & time value
  static String formatDateTime(DateTime date) {
    try {
      return DateFormat('$dateFormat $timeFormat').format(date);
    } catch (_) {
      return date.toString();
    }
  }
}
