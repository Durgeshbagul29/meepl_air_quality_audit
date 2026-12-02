import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';

import 'package:meepl_air_quality_audit/utils/theme/app_text_styles.dart';
import 'package:meepl_air_quality_audit/utils/constants/app_text.dart';
import 'package:meepl_air_quality_audit/utils/constants/colors.dart';
import 'package:meepl_air_quality_audit/utils/constants/sizes.dart';
import 'package:meepl_air_quality_audit/common/styles/padding.dart';
import 'package:meepl_air_quality_audit/common/widgets/system_ui/app_system_ui_overlay.dart';

class NoInternetScreen extends StatelessWidget {
  const NoInternetScreen({super.key, required this.onRetry});

  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final palette = AppColors.of(context);
    return PopScope(
      canPop: false,
      child: AppSystemUiOverlay(
        child: Scaffold(
          backgroundColor: AppColors.white,
          body: SafeArea(
            child: Center(
              child: SingleChildScrollView(
                padding: AppPadding.screenPadding,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      width: 140,
                      height: 140,
                      decoration: BoxDecoration(
                        color: palette.primaryLight,
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: AppColors.tint(palette.primary, 0.2),
                          width: 2,
                        ),
                      ),
                      child: Icon(
                        Iconsax.cloud_cross,
                        size: 64,
                        color: palette.primary,
                      ),
                    ),
                    const SizedBox(height: AppSizes.lg),
                    Text(
                      AppText.noInternetTitle,
                      style: AppTextStyles.h1.copyWith(fontSize: 22),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 12),
                    Text(
                      AppText.noInternetSubTitle,
                      textAlign: TextAlign.center,
                      style: AppTextStyles.body.copyWith(
                        color: AppColors.textSecondary,
                        height: 1.5,
                      ),
                    ),
                    const SizedBox(height: AppSizes.spaceBtwSections),
                    ElevatedButton.icon(
                      onPressed: onRetry,
                      icon: const Icon(Iconsax.refresh, size: 20),
                      label: const Text(AppText.tryAgain),
                      style: ElevatedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 28,
                          vertical: AppSizes.buttonHeight,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
