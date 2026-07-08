// lib/core/utils/formatters.dart
import 'package:intl/intl.dart';

class AppFormatters {
  AppFormatters._();

  static final _currencyFormatter = NumberFormat.currency(
    locale: 'en_IN',
    symbol: '₹',
    decimalDigits: 0,
  );

  static final _compactFormatter = NumberFormat.compact(locale: 'en_IN');

  static final _dateFormatter = DateFormat('dd MMM yyyy');
  static final _shortDateFormatter = DateFormat('dd MMM');
  static final _timeFormatter = DateFormat('hh:mm a');
  static final _monthFormatter = DateFormat('MMMM yyyy');

  /// Format number as Indian currency: ₹2,45,000
  static String currency(double amount) => _currencyFormatter.format(amount);

  /// Format compact: ₹2.45L
  static String currencyCompact(double amount) {
    if (amount >= 100000) {
      return '₹${(amount / 100000).toStringAsFixed(2)}L';
    } else if (amount >= 1000) {
      return '₹${(amount / 1000).toStringAsFixed(1)}K';
    }
    return currency(amount);
  }

  /// Format date: 15 Dec 2025
  static String date(DateTime date) => _dateFormatter.format(date);

  /// Format short date: 15 Dec
  static String shortDate(DateTime date) => _shortDateFormatter.format(date);

  /// Format time: 10:30 AM
  static String time(DateTime date) => _timeFormatter.format(date);

  /// Format month: December 2025
  static String month(DateTime date) => _monthFormatter.format(date);

  /// Format percentage: 75.0%
  static String percent(double value) => '${value.toStringAsFixed(0)}%';

  /// Format days remaining: 30 Days
  static String daysRemaining(int days) {
    if (days == 0) return 'Today';
    if (days == 1) return '1 Day';
    if (days < 30) return '$days Days';
    if (days < 365) return '${(days / 30).round()} Months';
    return '${(days / 365).toStringAsFixed(1)} Years';
  }

  /// Get relative time label: Today, Yesterday, 2 Jul
  static String relativeDate(DateTime date) {
    final now = DateTime.now();
    final diff = now.difference(date).inDays;
    if (diff == 0) return 'Today';
    if (diff == 1) return 'Yesterday';
    return shortDate(date);
  }
}
