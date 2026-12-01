import 'package:flutter/material.dart';

/// Central colour palette for the MEEPL Air Quality Audit app (light only).
class AppColors {
  AppColors._();

  static const Color primary = Color(0xFF15803D);
  static const Color darkGreen = Color(0xFF166534);
  static const Color secondary = Color(0xFF22C55E);
  static const Color lightGreen = Color(0xFFDCFCE7);
  static const Color background = Color(0xFFF7FAF7);
  static const Color card = Color(0xFFFFFFFF);
  static const Color textPrimary = Color(0xFF172B1F);
  static const Color textSecondary = Color(0xFF64748B);
  static const Color border = Color(0xFFE2E8F0);
  static const Color success = Color(0xFF16A34A);
  static const Color warning = Color(0xFFF59E0B);
  static const Color error = Color(0xFFDC2626);

  /// Returns [c] with the given opacity (0..1) without deprecated APIs.
  static Color tint(Color c, double opacity) =>
      c.withAlpha((opacity * 255).round().clamp(0, 255));
}
