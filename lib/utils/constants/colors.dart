import 'package:flutter/material.dart';

import 'package:meepl_air_quality_audit/utils/constants/enums.dart';

/// Immutable brand palette attached to [ThemeData] via [ThemeExtension].
@immutable
class AppThemePalette extends ThemeExtension<AppThemePalette> {
  const AppThemePalette({
    required this.primary,
    required this.primaryDark,
    required this.primaryLight,
    required this.secondary,
    required this.accent,
    required this.background,
    required this.textPrimary,
  });

  final Color primary;
  final Color primaryDark;
  final Color primaryLight;
  final Color secondary;
  final Color accent;
  final Color background;
  final Color textPrimary;

  Gradient get linearGradient => LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [primary, primaryDark],
      );

  @override
  AppThemePalette copyWith({
    Color? primary,
    Color? primaryDark,
    Color? primaryLight,
    Color? secondary,
    Color? accent,
    Color? background,
    Color? textPrimary,
  }) {
    return AppThemePalette(
      primary: primary ?? this.primary,
      primaryDark: primaryDark ?? this.primaryDark,
      primaryLight: primaryLight ?? this.primaryLight,
      secondary: secondary ?? this.secondary,
      accent: accent ?? this.accent,
      background: background ?? this.background,
      textPrimary: textPrimary ?? this.textPrimary,
    );
  }

  @override
  AppThemePalette lerp(covariant ThemeExtension<AppThemePalette>? other, double t) {
    if (other is! AppThemePalette) return this;
    return AppThemePalette(
      primary: Color.lerp(primary, other.primary, t) ?? primary,
      primaryDark: Color.lerp(primaryDark, other.primaryDark, t) ?? primaryDark,
      primaryLight: Color.lerp(primaryLight, other.primaryLight, t) ?? primaryLight,
      secondary: Color.lerp(secondary, other.secondary, t) ?? secondary,
      accent: Color.lerp(accent, other.accent, t) ?? accent,
      background: Color.lerp(background, other.background, t) ?? background,
      textPrimary: Color.lerp(textPrimary, other.textPrimary, t) ?? textPrimary,
    );
  }
}

/// Central colour palette for the MEEPL Air Quality Audit app (light only).
/// Supports switching between the E-Com Blue and MEEPL Green themes.
class AppColors {
  AppColors._();

  /// Sky Blue theme palette.
  static const AppThemePalette bluePalette = AppThemePalette(
    primary: Color(0xFF0EA5E9),
    primaryDark: Color(0xFF0284C7),
    primaryLight: Color(0xFFE0F2FE),
    secondary: Color(0xFF38BDF8),
    accent: Color(0xFF7DD3FC),
    background: Color(0xFFFFFFFF),
    textPrimary: Color(0xFF1E293B),
  );

  /// MEEPL Green theme palette.
  static const AppThemePalette greenPalette = AppThemePalette(
    primary: Color(0xFF15803D),
    primaryDark: Color(0xFF166534),
    primaryLight: Color(0xFFDCFCE7),
    secondary: Color(0xFF22C55E),
    accent: Color(0xFF86EFAC),
    background: Color(0xFFFFFFFF),
    textPrimary: Color(0xFF172B1F),
  );

  /// Active palette updated by `ThemeController`. Defaults to E-Com Blue.
  static AppThemePalette activePalette = bluePalette;

  static AppThemePalette paletteFor(AppColorTheme theme) =>
      theme == AppColorTheme.green ? greenPalette : bluePalette;

  /// Reads the active [AppThemePalette] from [BuildContext], registering a
  /// dependency on [Theme] so widgets rebuild automatically on theme switch.
  static AppThemePalette of(BuildContext context) =>
      Theme.of(context).extension<AppThemePalette>() ?? activePalette;

  // Dynamic Brand & Surface Colors (backed by activePalette)
  static Color get primary => activePalette.primary;
  static Color get primaryDark => activePalette.primaryDark;
  static Color get darkGreen => activePalette.primaryDark;
  static Color get secondary => activePalette.secondary;
  static Color get lightGreen => activePalette.primaryLight;
  static Color get primaryLight => activePalette.primaryLight;
  static Color get accent => activePalette.accent;

  static Color get background => activePalette.background;
  static Color get primaryBackground => activePalette.background;
  static Color get textPrimary => activePalette.textPrimary;
  static Color get buttonPrimary => activePalette.primary;

  // Static Surface & Container Colors
  static const Color light = Color(0xFFF6F6F6);
  static const Color dark = Color(0xFF272727);
  static const Color card = Color(0xFFFFFFFF);
  static const Color lightContainer = Color(0xFFF6F6F6);

  // Text Colors
  static const Color textSecondary = Color(0xFF64748B);
  static const Color textWhite = Colors.white;

  // Button Colors
  static const Color buttonSecondary = Color(0xFF64748B);
  static const Color buttonDisabled = Color(0xFFC4C4C4);

  // Border Colors
  static const Color border = Color(0xFFE2E8F0);
  static const Color borderPrimary = Color(0xFFE2E8F0);
  static const Color borderSecondary = Color(0xFFE6E6E6);

  // Status & Validation Colors
  static const Color success = Color(0xFF16A34A);
  static const Color successLight = Color(0xFF4ADE80);
  static const Color warning = Color(0xFFF59E0B);
  static const Color error = Color(0xFFDC2626);
  static const Color info = Color(0xFF1976D2);
  static const Color purple = Color(0xFF7C3AED);

  // Neutral Shades
  static const Color black = Color(0xFF000000);
  static const Color charcoalBlack = Color(0xFF121212);
  static const Color darkerGrey = Color(0xFF4F4F4F);
  static const Color darkGrey = Color(0xFF939393);
  static const Color grey = Color(0xFFE0E0E0);
  static const Color lightGrey = Color(0xFFF9F9F9);
  static const Color white = Color(0xFFFFFFFF);

  // Gradient Colors
  static Gradient get linearGradient => activePalette.linearGradient;

  /// Returns [c] with the given opacity (0..1) without deprecated APIs.
  static Color tint(Color c, double opacity) =>
      c.withAlpha((opacity * 255).round().clamp(0, 255));
}
