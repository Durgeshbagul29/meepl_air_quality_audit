import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'package:meepl_air_quality_audit/common/widgets/cards/common_card.dart';
import 'package:meepl_air_quality_audit/common/widgets/navigation/app_back_button.dart';
import 'package:meepl_air_quality_audit/common/widgets/navigation/app_back_scope.dart';
import 'package:meepl_air_quality_audit/controllers/theme_controller.dart';
import 'package:meepl_air_quality_audit/utils/constants/app_constants.dart';
import 'package:meepl_air_quality_audit/utils/constants/colors.dart';
import 'package:meepl_air_quality_audit/utils/constants/enums.dart';
import 'package:meepl_air_quality_audit/utils/constants/sizes.dart';
import 'package:meepl_air_quality_audit/utils/theme/app_text_styles.dart';
import 'package:meepl_air_quality_audit/views/settings/widgets/font_option_tile.dart';
import 'package:meepl_air_quality_audit/views/settings/widgets/theme_option_tile.dart';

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
        child: ListView(padding: const EdgeInsets.all(AppSizes.md), children: [
          CommonCard(
            child: Obx(() {
              final selectedTheme = themeCtrl.colorTheme.value;
              final selectedFont = themeCtrl.fontOption.value;
              final isDefault = themeCtrl.isDefaultTheme;
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text('Appearance', style: AppTextStyles.h3),
                      ),
                      TextButton(
                        onPressed: isDefault ? null : themeCtrl.resetToDefault,
                        style: TextButton.styleFrom(
                          padding: const EdgeInsets.symmetric(
                            horizontal: AppSizes.cardRadiusSm,
                            vertical: AppSizes.xs,
                          ),
                          minimumSize: Size.zero,
                          tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                        ),
                        child: Text(
                          isDefault ? 'Default active' : 'Reset to Default',
                          style: TextStyle(
                            fontSize: AppSizes.fontSizeXs,
                            fontWeight: FontWeight.w600,
                            color: isDefault
                                ? AppColors.textSecondary
                                : palette.primaryDark,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: AppSizes.xs),
                  Text(
                    'Choose your preferred app colour theme and font. Default: Sky Blue + PT Sans.',
                    style: AppTextStyles.caption,
                  ),
                  const SizedBox(height: AppSizes.borderRadiusXl),
                  Text('Theme Colour', style: AppTextStyles.bodyBold),
                  const SizedBox(height: AppSizes.sm),
                  Row(
                    children: [
                      for (var i = 0; i < AppColorTheme.values.length; i++) ...[
                        if (i > 0) const SizedBox(width: AppSizes.cardRadiusSm),
                        Expanded(
                          child: ThemeOptionTile(
                            option: AppColorTheme.values[i],
                            selected: selectedTheme == AppColorTheme.values[i],
                            isDefault: AppColorTheme.values[i] ==
                                ThemeController.defaultColorTheme,
                            onTap: () => themeCtrl
                                .setColorTheme(AppColorTheme.values[i]),
                          ),
                        ),
                      ],
                    ],
                  ),
                  const SizedBox(height: AppSizes.md),
                  Text('Font Family', style: AppTextStyles.bodyBold),
                  const SizedBox(height: AppSizes.sm),
                  LayoutBuilder(
                    builder: (context, constraints) {
                      const spacing = AppSizes.cardRadiusSm;
                      final tileWidth = (constraints.maxWidth - spacing) / 2;
                      return Wrap(
                        spacing: spacing,
                        runSpacing: spacing,
                        children: [
                          for (final option in AppFontOption.values)
                            SizedBox(
                              width: tileWidth,
                              child: FontOptionTile(
                                option: option,
                                selected: selectedFont == option,
                                isDefault:
                                    option == ThemeController.defaultFontOption,
                                palette: palette,
                                onTap: () => themeCtrl.setFontOption(option),
                              ),
                            ),
                        ],
                      );
                    },
                  ),
                ],
              );
            }),
          ),
          const SizedBox(height: AppSizes.smMd),
          CommonCard(
            child:
                Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(AppConstants.appName, style: AppTextStyles.h2),
              const SizedBox(height: AppSizes.xs),
              Text('Version 1.0.0 (UI-only phase)',
                  style: AppTextStyles.caption),
              const SizedBox(height: AppSizes.smMd),
              Text(AppConstants.company, style: AppTextStyles.bodyBold),
              const SizedBox(height: AppSizes.xsSm),
              Text(AppConstants.projectTitle, style: AppTextStyles.body),
            ]),
          ),
        ]),
      ),
    ),
    );
  }
}
