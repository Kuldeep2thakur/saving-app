// lib/core/utils/formatters.dart
import 'package:intl/intl.dart';

class AppFormatters {
  AppFormatters._();

  static final _currencyFormat = NumberFormat.currency(
    locale: 'en_IN',
    symbol: '₹',
    decimalDigits: 2,
  );

  static final _dateFormat = DateFormat('dd MMM yyyy');
  static final _timeFormat = DateFormat('hh:mm a');

  static String currency(double amount) {
    return _currencyFormat.format(amount);
  }

  static String date(DateTime date) {
    return _dateFormat.format(date);
  }

  static String time(DateTime date) {
    return _timeFormat.format(date);
  }

  static String percent(double value) {
    return '${value.toStringAsFixed(1)}%';
  }
}
