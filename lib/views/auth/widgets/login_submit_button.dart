import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';

import 'package:meepl_air_quality_audit/controllers/auth/login_controller.dart';
import 'package:meepl_air_quality_audit/utils/constants/app_text.dart';
import 'package:meepl_air_quality_audit/utils/constants/colors.dart';
import 'package:meepl_air_quality_audit/utils/constants/sizes.dart';

/// Primary Sign In submit button with loading state for the Login form.
class LoginSubmitButton extends StatelessWidget {
  const LoginSubmitButton({super.key});

  static const double _buttonHeight = 50;
  static const double _loaderSize = 22;

  @override
  Widget build(BuildContext context) {
    final controller = LoginController.instance;
    final theme = Theme.of(context);
    final palette = AppColors.of(context);

    return SizedBox(
      width: double.infinity,
      height: _buttonHeight,
      child: Obx(
        () => ElevatedButton(
          onPressed: controller.isLoading.value ? null : controller.signIn,
          style: ElevatedButton.styleFrom(
            disabledBackgroundColor: AppColors.tint(palette.primary, 0.65),
            disabledForegroundColor: theme.colorScheme.onPrimary,
          ),
          child: AnimatedSwitcher(
            duration: const Duration(milliseconds: 200),
            child: controller.isLoading.value
                ? SizedBox(
                    key: const ValueKey('loading'),
                    width: _loaderSize,
                    height: _loaderSize,
                    child: CircularProgressIndicator(
                      strokeWidth: 2.4,
                      valueColor: AlwaysStoppedAnimation<Color>(
                        theme.colorScheme.onPrimary,
                      ),
                    ),
                  )
                : const Row(
                    key: ValueKey('label'),
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        Iconsax.login,
                        size: AppSizes.iconMd - AppSizes.xs,
                      ),
                      SizedBox(width: AppSizes.sm),
                      Text(AppText.signIn),
                    ],
                  ),
          ),
        ),
      ),
    );
  }
}
