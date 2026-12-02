import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';

import 'package:meepl_air_quality_audit/common/widgets/cards/common_card.dart';
import 'package:meepl_air_quality_audit/common/widgets/navigation/app_back_button.dart';
import 'package:meepl_air_quality_audit/common/widgets/navigation/app_back_scope.dart';
import 'package:meepl_air_quality_audit/controllers/theme_controller.dart';
import 'package:meepl_air_quality_audit/utils/constants/app_constants.dart';
import 'package:meepl_air_quality_audit/utils/constants/colors.dart';
import 'package:meepl_air_quality_audit/utils/constants/enums.dart';
import 'package:meepl_air_quality_audit/utils/theme/app_text_styles.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final themeCtrl = Get.isRegistered<ThemeController>()
        ? Get.find<ThemeController>()
        : Get.put<ThemeController>(ThemeController(), permanent: true);
    final palette = AppColors.of(context);

    return AppBackScope.returnToDashboard(
      child: Scaffold(
        appBar: AppBar(
          leading: AppBackButton.maybeFor(context),
          title: const Text('Settings & About'),
        ),
        body: SafeArea(
        top: false,
        child: ListView(padding: const EdgeInsets.all(16), children: [
          CommonCard(
            child: Obx(() {
              final selectedTheme = themeCtrl.colorTheme.value;
              final selectedFont = themeCtrl.fontOption.value;
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Appearance', style: AppTextStyles.h3),
                  const SizedBox(height: 4),
                  Text(
                    'Choose your preferred app colour theme and font.',
                    style: AppTextStyles.caption,
                  ),
                  const SizedBox(height: 14),
                  Text('Theme Colour', style: AppTextStyles.bodyBold),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      for (var i = 0; i < AppColorTheme.values.length; i++) ...[
                        if (i > 0) const SizedBox(width: 10),
                        Expanded(
                          child: _ThemeOptionTile(
                            option: AppColorTheme.values[i],
                            selected: selectedTheme == AppColorTheme.values[i],
                            onTap: () => themeCtrl
                                .setColorTheme(AppColorTheme.values[i]),
                          ),
                        ),
                      ],
                    ],
                  ),
                  const SizedBox(height: 16),
                  Text('Font Family', style: AppTextStyles.bodyBold),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      for (var i = 0; i < AppFontOption.values.length; i++) ...[
                        if (i > 0) const SizedBox(width: 10),
                        Expanded(
                          child: _FontOptionTile(
                            option: AppFontOption.values[i],
                            selected: selectedFont == AppFontOption.values[i],
                            palette: palette,
                            onTap: () => themeCtrl
                                .setFontOption(AppFontOption.values[i]),
                          ),
                        ),
                      ],
                    ],
                  ),
                ],
              );
            }),
          ),
          const SizedBox(height: 12),
          CommonCard(
            child:
                Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(AppConstants.appName, style: AppTextStyles.h2),
              const SizedBox(height: 4),
              Text('Version 1.0.0 (UI-only phase)',
                  style: AppTextStyles.caption),
              const SizedBox(height: 12),
              Text(AppConstants.company, style: AppTextStyles.bodyBold),
              const SizedBox(height: 6),
              Text(AppConstants.projectTitle, style: AppTextStyles.body),
            ]),
          ),
          const SizedBox(height: 12),
          CommonCard(
            child:
                Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text('Current limitations', style: AppTextStyles.h3),
              const SizedBox(height: 8),
              const _Bullet(
                  'Audits are held in memory; closing the app clears them.'),
              const _Bullet(
                  'Signature PNG files are saved on the device (app documents folder).'),
              const _Bullet(
                  'Submit is a mock action; no server, login or cloud storage.'),
              const _Bullet(
                  'Report preview is on-screen only; no PDF is generated.'),
              const _Bullet('Light mode only (Blue & Green themes available).'),
            ]),
          ),
        ]),
      ),
    ),
    );
  }
}

class _ThemeOptionTile extends StatelessWidget {
  const _ThemeOptionTile({
    required this.option,
    required this.selected,
    required this.onTap,
  });

  final AppColorTheme option;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final optionPalette = AppColors.paletteFor(option);
    return InkWell(
      borderRadius: BorderRadius.circular(12),
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
        decoration: BoxDecoration(
          color: selected ? optionPalette.primaryLight : Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: selected ? optionPalette.primary : AppColors.border,
            width: selected ? 1.8 : 1,
          ),
        ),
        child: Row(
          children: [
            Container(
              width: 22,
              height: 22,
              decoration: BoxDecoration(
                color: optionPalette.primary,
                shape: BoxShape.circle,
                border:
                    Border.all(color: optionPalette.primaryDark, width: 1.5),
              ),
              child: selected
                  ? const Icon(Iconsax.check, size: 14, color: Colors.white)
                  : null,
            ),
            const SizedBox(width: 8),
            Expanded(
              child: Text(
                option.label,
                style: TextStyle(
                  fontSize: 13.5,
                  fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
                  color: optionPalette.textPrimary,
                ),
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _FontOptionTile extends StatelessWidget {
  const _FontOptionTile({
    required this.option,
    required this.selected,
    required this.palette,
    required this.onTap,
  });

  final AppFontOption option;
  final bool selected;
  final AppThemePalette palette;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(12),
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
        decoration: BoxDecoration(
          color: selected ? palette.primaryLight : Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: selected ? palette.primary : AppColors.border,
            width: selected ? 1.8 : 1,
          ),
        ),
        child: Row(
          children: [
            Container(
              width: 28,
              height: 28,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: selected ? palette.primary : AppColors.lightGrey,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(
                'Aa',
                style: TextStyle(
                  fontFamily: option.fontFamily,
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                  color: selected ? Colors.white : palette.textPrimary,
                ),
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: Text(
                option.label,
                style: TextStyle(
                  fontFamily: option.fontFamily,
                  fontSize: 13.5,
                  fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
                  color: palette.textPrimary,
                ),
                overflow: TextOverflow.ellipsis,
              ),
            ),
            if (selected)
              Icon(Iconsax.tick_circle5, size: 18, color: palette.primary),
          ],
        ),
      ),
    );
  }
}

class _Bullet extends StatelessWidget {
  const _Bullet(this.text);
  final String text;
  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.only(bottom: 6),
        child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Padding(
            padding: const EdgeInsets.only(top: 6, right: 8),
            child: Icon(
              Iconsax.record5,
              size: 6,
              color: AppColors.of(context).primary,
            ),
          ),
          Expanded(child: Text(text, style: AppTextStyles.body)),
        ]),
      );
}
