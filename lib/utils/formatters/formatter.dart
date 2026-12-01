import 'package:intl/intl.dart';

class AppFormatter {
  AppFormatter._();

  /// Formats a [DateTime] into a readable string (e.g., 05-Sep-2025).
  static String formatDate(DateTime? date) {
    date ??= DateTime.now();
    return DateFormat('dd-MMM-yyyy').format(date);
  }

  /// Formats a numeric value using Indian locale grouping.
  static String formatNumber(num value) {
    return NumberFormat.decimalPattern('en_IN').format(value);
  }

  /// Formats a 10-digit Indian mobile number cleanly.
  static String formatPhoneNumber(String phoneNumber) {
    final digits = phoneNumber.replaceAll(RegExp(r'\D'), '');
    if (digits.length == 10) {
      return '${digits.substring(0, 5)} ${digits.substring(5)}';
    }
    if (digits.length == 12 && digits.startsWith('91')) {
      return '+91 ${digits.substring(2, 7)} ${digits.substring(7)}';
    }
    return phoneNumber;
  }
}
