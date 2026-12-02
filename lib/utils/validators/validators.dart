import 'package:flutter/services.dart';

class Validators {
  Validators._();

  static final List<TextInputFormatter> decimal = [
    FilteringTextInputFormatter.allow(RegExp(r'[0-9.\-]')),
  ];
  static final List<TextInputFormatter> digits10 = [
    FilteringTextInputFormatter.digitsOnly,
    LengthLimitingTextInputFormatter(10),
  ];

  static String? required(String? v, [String label = 'This field']) =>
      (v == null || v.trim().isEmpty) ? '$label is required' : null;

  static String? email(String? v) {
    if (v == null || v.trim().isEmpty) {
      return 'Email address is required';
    }
    final emailRegex = RegExp(r'^[\w\.\-+]+@([\w\-]+\.)+[\w\-]{2,}$');
    if (!emailRegex.hasMatch(v.trim())) {
      return 'Enter a valid email address';
    }
    return null;
  }

  static String? mobile(String? v) {
    if (v == null || v.trim().isEmpty) return 'Mobile number is required';
    if (!RegExp(r'^[0-9]{10}$').hasMatch(v.trim())) return 'Enter a 10-digit number';
    return null;
  }

  static String? number(String? v) {
    if (v == null || v.trim().isEmpty) return null;
    return double.tryParse(v.trim()) == null ? 'Enter a valid number' : null;
  }

  static String? latitude(String? v) {
    if (v == null || v.trim().isEmpty) return 'Required';
    final d = double.tryParse(v.trim());
    if (d == null || d < -90 || d > 90) return '-90 to 90';
    return null;
  }

  static String? longitude(String? v) {
    if (v == null || v.trim().isEmpty) return 'Required';
    final d = double.tryParse(v.trim());
    if (d == null || d < -180 || d > 180) return '-180 to 180';
    return null;
  }
}
