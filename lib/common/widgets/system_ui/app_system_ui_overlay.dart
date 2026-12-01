import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

/// Reusable widget to manage edge-to-edge status bar & navigation bar overlays.
class AppSystemUiOverlay extends StatelessWidget {
  const AppSystemUiOverlay({
    super.key,
    required this.child,
    this.statusBarColor,
    this.statusBarIconBrightness,
    this.navigationBarColor,
    this.navigationBarIconBrightness,
    this.navigationBarDividerColor,
  });

  final Widget child;
  final Color? statusBarColor;
  final Brightness? statusBarIconBrightness;
  final Color? navigationBarColor;
  final Brightness? navigationBarIconBrightness;
  final Color? navigationBarDividerColor;

  /// Returns standard edge-to-edge overlay style for the light-mode MEEPL app.
  static SystemUiOverlayStyle getOverlayStyle({
    bool isDark = false,
    Color? statusBarColor,
    Brightness? statusBarIconBrightness,
    Color? navigationBarColor,
    Brightness? navigationBarIconBrightness,
    Color? navigationBarDividerColor,
  }) {
    final effectiveStatusBrightness =
        statusBarIconBrightness ?? (isDark ? Brightness.light : Brightness.dark);
    final effectiveNavBrightness =
        navigationBarIconBrightness ?? (isDark ? Brightness.light : Brightness.dark);

    return SystemUiOverlayStyle(
      statusBarColor: statusBarColor ?? Colors.transparent,
      statusBarIconBrightness: effectiveStatusBrightness,
      statusBarBrightness: effectiveStatusBrightness == Brightness.light
          ? Brightness.dark
          : Brightness.light,
      systemStatusBarContrastEnforced: false,
      systemNavigationBarColor: navigationBarColor ?? Colors.transparent,
      systemNavigationBarIconBrightness: effectiveNavBrightness,
      systemNavigationBarDividerColor:
          navigationBarDividerColor ?? Colors.transparent,
      systemNavigationBarContrastEnforced: false,
    );
  }

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: getOverlayStyle(
        statusBarColor: statusBarColor,
        statusBarIconBrightness: statusBarIconBrightness,
        navigationBarColor: navigationBarColor,
        navigationBarIconBrightness: navigationBarIconBrightness,
        navigationBarDividerColor: navigationBarDividerColor,
      ),
      child: child,
    );
  }
}
