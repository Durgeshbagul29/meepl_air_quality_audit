import 'package:flutter/material.dart';

import 'package:meepl_air_quality_audit/utils/constants/colors.dart';
import 'package:meepl_air_quality_audit/utils/constants/enums.dart';
import 'package:meepl_air_quality_audit/utils/constants/sizes.dart';
import 'package:meepl_air_quality_audit/utils/theme/widgets/appbar_theme.dart';
import 'package:meepl_air_quality_audit/utils/theme/widgets/bottom_sheet_theme.dart';
import 'package:meepl_air_quality_audit/utils/theme/widgets/checkbox_theme.dart';
import 'package:meepl_air_quality_audit/utils/theme/widgets/chip_theme.dart';
import 'package:meepl_air_quality_audit/utils/theme/widgets/elevated_button_theme.dart';
import 'package:meepl_air_quality_audit/utils/theme/widgets/outlined_button_theme.dart';
import 'package:meepl_air_quality_audit/utils/theme/widgets/text_field_theme.dart';
import 'package:meepl_air_quality_audit/utils/theme/widgets/text_theme.dart';

/// Light-only Material 3 theme supporting E-Com Blue & MEEPL Green palettes
/// and bundled Roboto & Nunito fonts.
class AppTheme {
  AppTheme._();

  static ThemeData build({
    AppColorTheme colorTheme = AppColorTheme.blue,
    AppFontOption fontOption = AppFontOption.ptSans,
  }) {
    final palette = AppColors.paletteFor(colorTheme);
    final fontFamily = fontOption.fontFamily;

    final scheme = ColorScheme.fromSeed(
      seedColor: palette.primary,
      brightness: Brightness.light,
    ).copyWith(
      primary: palette.primary,
      onPrimary: AppColors.white,
      secondary: palette.secondary,
      error: AppColors.error,
      surface: AppColors.card,
      onSurface: palette.textPrimary,
    );

    return ThemeData(
      useMaterial3: true,
      fontFamily: fontFamily,
      brightness: Brightness.light,
      colorScheme: scheme,
      primaryColor: palette.primary,
      disabledColor: AppColors.grey,
      scaffoldBackgroundColor: AppColors.white,
      splashFactory: NoSplash.splashFactory,
      splashColor: Colors.transparent,
      highlightColor: Colors.transparent,
      hoverColor: Colors.transparent,
      focusColor: Colors.transparent,
      textTheme: AppTextTheme.build(palette, fontFamily),
      appBarTheme: AppAppBarTheme.build(palette, fontFamily),
      actionIconTheme: ActionIconThemeData(
        backButtonIconBuilder: (BuildContext context) => const Icon(
          Icons.arrow_back_ios_new_rounded,
          size: AppSizes.iconBack,
        ),
      ),
      chipTheme: AppChipTheme.build(palette, fontFamily),
      checkboxTheme: AppCheckBoxTheme.build(palette),
      bottomSheetTheme: AppBottomSheetTheme.lightBottomSheetTheme,
      inputDecorationTheme: AppTextFieldTheme.build(palette, fontFamily),
      elevatedButtonTheme: AppElevatedButtonTheme.build(palette, fontFamily),
      outlinedButtonTheme: AppOutlinedButtonTheme.build(palette, fontFamily),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: AppColors.white,
        indicatorColor: palette.primaryLight,
        iconTheme: WidgetStateProperty.resolveWith<IconThemeData?>((states) {
          if (states.contains(WidgetState.selected)) {
            return IconThemeData(color: palette.primary, size: AppSizes.iconMd);
          }
          return const IconThemeData(
            color: AppColors.textSecondary,
            size: AppSizes.iconMd,
          );
        }),
        labelTextStyle: WidgetStateProperty.resolveWith<TextStyle?>((states) {
          if (states.contains(WidgetState.selected)) {
            return TextStyle(
              fontFamily: fontFamily,
              fontSize: AppSizes.fontSizeXs,
              fontWeight: FontWeight.w700,
              color: palette.primary,
            );
          }
          return TextStyle(
            fontFamily: fontFamily,
            fontSize: AppSizes.fontSizeXs,
            fontWeight: FontWeight.w500,
            color: AppColors.textSecondary,
          );
        }),
      ),
      snackBarTheme: const SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
      ),
      dividerColor: AppColors.border,
      extensions: <ThemeExtension<dynamic>>[palette],
    );
  }

  /// Default Sky Blue + PT Sans light theme.
  static ThemeData get blueLight => build(
        colorTheme: AppColorTheme.blue,
        fontOption: AppFontOption.ptSans,
      );

  /// MEEPL Green + PT Sans light theme.
  static ThemeData get greenLight => build(
        colorTheme: AppColorTheme.green,
        fontOption: AppFontOption.ptSans,
      );

  /// Active default theme.
  static ThemeData get light => blueLight;
}
