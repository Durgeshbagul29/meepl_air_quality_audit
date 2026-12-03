import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'package:meepl_air_quality_audit/utils/constants/colors.dart';
import 'package:meepl_air_quality_audit/utils/constants/enums.dart';
import 'package:meepl_air_quality_audit/utils/local_storage/storage_utility.dart';
import 'package:meepl_air_quality_audit/utils/theme/app_text_styles.dart';
import 'package:meepl_air_quality_audit/utils/theme/app_theme.dart';

/// Manages the active colour palette (Blue / Green) and font (Roboto / Nunito),
/// persisting user choices via [AppLocalStorage].
class ThemeController extends GetxController {
  static ThemeController get instance => Get.find<ThemeController>();

  static const String colorThemeKey = 'appColorTheme';
  static const String fontOptionKey = 'appFontOption';

  final Rx<AppColorTheme> colorTheme = AppColorTheme.blue.obs;
  final Rx<AppFontOption> fontOption = AppFontOption.ptSans.obs;

  @override
  void onInit() {
    super.onInit();
    _loadSavedPreferences();
    _syncStaticTokens();
  }

  void _loadSavedPreferences() {
    try {
      final storage = AppLocalStorage();
      final savedTheme = storage.readData<String>(colorThemeKey);
      if (savedTheme != null) {
        colorTheme.value = AppColorTheme.values.firstWhere(
          (e) => e.name == savedTheme,
          orElse: () => AppColorTheme.blue,
        );
      }
      final savedFont = storage.readData<String>(fontOptionKey);
      if (savedFont != null) {
        fontOption.value = AppFontOption.values.firstWhere(
          (e) => e.name == savedFont,
          orElse: () => AppFontOption.ptSans,
        );
      }
    } catch (_) {
      // Ignore storage errors in isolated widget tests without platform channels.
    }
  }

  void _syncStaticTokens() {
    AppColors.activePalette = AppColors.paletteFor(colorTheme.value);
    AppTextStyles.activeFontFamily = fontOption.value.fontFamily;
  }

  ThemeData get themeData => AppTheme.build(
        colorTheme: colorTheme.value,
        fontOption: fontOption.value,
      );

  Future<void> setColorTheme(AppColorTheme theme) async {
    if (colorTheme.value == theme) return;
    colorTheme.value = theme;
    _syncStaticTokens();
    try {
      await AppLocalStorage().saveData(colorThemeKey, theme.name);
    } catch (_) {
      // Ignore storage errors in isolated widget tests.
    }
  }

  Future<void> setFontOption(AppFontOption font) async {
    if (fontOption.value == font) return;
    fontOption.value = font;
    _syncStaticTokens();
    try {
      await AppLocalStorage().saveData(fontOptionKey, font.name);
    } catch (_) {
      // Ignore storage errors in isolated widget tests.
    }
  }
}
