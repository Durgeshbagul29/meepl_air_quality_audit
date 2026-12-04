import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'package:meepl_air_quality_audit/controllers/auth/login_controller.dart';
import 'package:meepl_air_quality_audit/utils/constants/app_text.dart';
import 'package:meepl_air_quality_audit/utils/constants/colors.dart';
import 'package:meepl_air_quality_audit/utils/constants/sizes.dart';

/// Remember Me checkbox and Forgot Password action row for the Login form.
class LoginRememberForgotRow extends StatelessWidget {
  const LoginRememberForgotRow({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = LoginController.instance;
    final theme = Theme.of(context);
    final textTheme = theme.textTheme;
    final palette = AppColors.of(context);

    return Row(
      children: [
        Expanded(
          child: InkWell(
            borderRadius: BorderRadius.circular(AppSizes.borderRadiusMd),
            onTap: () => controller.toggleRememberMe(
              !controller.rememberMe.value,
            ),
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: AppSizes.xs),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  SizedBox(
                    width: AppSizes.iconMd,
                    height: AppSizes.iconMd,
                    child: Obx(
                      () => Checkbox(
                        value: controller.rememberMe.value,
                        side: BorderSide(
                          color: theme.dividerColor,
                          width: 1.4,
                        ),
                        onChanged: controller.toggleRememberMe,
                      ),
                    ),
                  ),
                  const SizedBox(width: AppSizes.sm),
                  Flexible(
                    child: Text(
                      AppText.rememberMe,
                      style: textTheme.bodyMedium,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
        TextButton(
          onPressed: controller.onForgotPasswordTap,
          style: TextButton.styleFrom(
            foregroundColor: palette.primaryDark,
            padding: const EdgeInsets.symmetric(
              horizontal: AppSizes.sm,
              vertical: AppSizes.sm,
            ),
          ),
          child: Text(
            AppText.forgotPassword,
            style: textTheme.bodyLarge?.copyWith(
              color: palette.primary,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ],
    );
  }
}
