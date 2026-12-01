import 'package:flutter/material.dart';

/// Central colour palette for the MEEPL Air Quality Audit app (light only).
class AppColors {
  AppColors._();

  // Primary Brand Colors
  static const Color primary = Color(0xFF15803D);
  static const Color darkGreen = Color(0xFF166534);
  static const Color secondary = Color(0xFF22C55E);
  static const Color lightGreen = Color(0xFFDCFCE7);
  static const Color primaryLight = Color(0xFFDCFCE7);
  static const Color accent = Color(0xFF86EFAC);

  // Surface & Background Colors
  static const Color background = Color(0xFFF7FAF7);
  static const Color primaryBackground = Color(0xFFF7FAF7);
  static const Color light = Color(0xFFF6F6F6);
  static const Color dark = Color(0xFF272727);
  static const Color card = Color(0xFFFFFFFF);
  static const Color lightContainer = Color(0xFFF6F6F6);

  // Text Colors
  static const Color textPrimary = Color(0xFF172B1F);
  static const Color textSecondary = Color(0xFF64748B);
  static const Color textWhite = Colors.white;

  // Button Colors
  static const Color buttonPrimary = primary;
  static const Color buttonSecondary = Color(0xFF64748B);
  static const Color buttonDisabled = Color(0xFFC4C4C4);

  // Border Colors
  static const Color border = Color(0xFFE2E8F0);
  static const Color borderPrimary = Color(0xFFE2E8F0);
  static const Color borderSecondary = Color(0xFFE6E6E6);

  // Status & Validation Colors
  static const Color success = Color(0xFF16A34A);
  static const Color warning = Color(0xFFF59E0B);
  static const Color error = Color(0xFFDC2626);
  static const Color info = Color(0xFF1976D2);

  // Neutral Shades
  static const Color black = Color(0xFF000000);
  static const Color charcoalBlack = Color(0xFF121212);
  static const Color darkerGrey = Color(0xFF4F4F4F);
  static const Color darkGrey = Color(0xFF939393);
  static const Color grey = Color(0xFFE0E0E0);
  static const Color lightGrey = Color(0xFFF9F9F9);
  static const Color white = Color(0xFFFFFFFF);

  // Gradient Colors
  static const Gradient linearGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [
      primary,
      darkGreen,
    ],
  );

  /// Returns [c] with the given opacity (0..1) without deprecated APIs.
  static Color tint(Color c, double opacity) =>
      c.withAlpha((opacity * 255).round().clamp(0, 255));
}
