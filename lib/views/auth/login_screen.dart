import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';

import 'package:meepl_air_quality_audit/common/widgets/system_ui/app_system_ui_overlay.dart';
import 'package:meepl_air_quality_audit/controllers/auth/login_controller.dart';
import 'package:meepl_air_quality_audit/utils/constants/app_text.dart';
import 'package:meepl_air_quality_audit/utils/constants/colors.dart';
import 'package:meepl_air_quality_audit/utils/constants/sizes.dart';
import 'package:meepl_air_quality_audit/views/auth/widgets/auth_header.dart';
import 'package:meepl_air_quality_audit/views/auth/widgets/login_text_field.dart';

/// Corporate UI-only Login screen for MEEPL Air Quality Audit.
class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  static const double _maxCardWidth = 460;
  static const double _buttonHeight = 50;
  static const double _loaderSize = 22;

  @override
  Widget build(BuildContext context) {
    final controller = Get.isRegistered<LoginController>()
        ? Get.find<LoginController>()
        : Get.put(LoginController());
    final theme = Theme.of(context);
    final textTheme = theme.textTheme;
    final palette = AppColors.of(context);

    return AppSystemUiOverlay(
      child: Scaffold(
        body: SafeArea(
          child: Center(
            child: SingleChildScrollView(
              keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
              padding: const EdgeInsets.symmetric(
                horizontal: AppSizes.md,
                vertical: AppSizes.lg,
              ),
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: _maxCardWidth),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    const AuthHeader(),
                    const SizedBox(height: AppSizes.lg),
                    Container(
                      padding: const EdgeInsets.all(AppSizes.lg),
                      decoration: BoxDecoration(
                        color: theme.colorScheme.surface,
                        borderRadius:
                            BorderRadius.circular(AppSizes.cardRadiusLg),
                        border: Border.all(color: theme.dividerColor),
                        boxShadow: [
                          BoxShadow(
                            color: AppColors.tint(palette.primaryDark, 0.06),
                            blurRadius: AppSizes.md,
                            offset: const Offset(0, AppSizes.xs),
                          ),
                        ],
                      ),
                      child: Obx(
                        () => Form(
                          key: controller.formKey,
                          autovalidateMode: controller.hasAttemptedSubmit.value
                              ? AutovalidateMode.onUserInteraction
                              : AutovalidateMode.disabled,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              LoginTextField(
                                label: AppText.emailLabel,
                                hint: AppText.emailHint,
                                controller: controller.emailController,
                                focusNode: controller.emailFocusNode,
                                prefixIcon: Iconsax.sms,
                                keyboardType: TextInputType.emailAddress,
                                textInputAction: TextInputAction.next,
                                autofillHints: const [AutofillHints.email],
                                enabled: !controller.isLoading.value,
                                validator: controller.validateEmail,
                                onFieldSubmitted: (_) =>
                                    controller.passwordFocusNode.requestFocus(),
                              ),
                              const SizedBox(
                                height: AppSizes.spaceBtwInputFields,
                              ),
                              Obx(
                                () => LoginTextField(
                                  label: AppText.passwordLabel,
                                  hint: AppText.passwordHint,
                                  controller: controller.passwordController,
                                  focusNode: controller.passwordFocusNode,
                                  prefixIcon: Iconsax.lock,
                                  obscureText: controller.obscurePassword.value,
                                  textInputAction: TextInputAction.done,
                                  autofillHints: const [AutofillHints.password],
                                  enabled: !controller.isLoading.value,
                                  validator: controller.validatePassword,
                                  onFieldSubmitted: (_) => controller.signIn(),
                                  suffixIcon: IconButton(
                                    onPressed:
                                        controller.togglePasswordVisibility,
                                    tooltip: controller.obscurePassword.value
                                        ? AppText.showPasswordTooltip
                                        : AppText.hidePasswordTooltip,
                                    icon: Icon(
                                      controller.obscurePassword.value
                                          ? Iconsax.eye_slash
                                          : Iconsax.eye,
                                      size: AppSizes.iconMd - AppSizes.xs,
                                      color: AppColors.textSecondary,
                                    ),
                                  ),
                                ),
                              ),
                              const SizedBox(height: AppSizes.sm),
                              Row(
                                children: [
                                  Expanded(
                                    child: InkWell(
                                      borderRadius: BorderRadius.circular(
                                        AppSizes.borderRadiusMd,
                                      ),
                                      onTap: () => controller.toggleRememberMe(
                                        !controller.rememberMe.value,
                                      ),
                                      child: Padding(
                                        padding: const EdgeInsets.symmetric(
                                          vertical: AppSizes.xs,
                                        ),
                                        child: Row(
                                          mainAxisSize: MainAxisSize.min,
                                          children: [
                                            SizedBox(
                                              width: AppSizes.iconMd,
                                              height: AppSizes.iconMd,
                                              child: Obx(
                                                () => Checkbox(
                                                  value: controller
                                                      .rememberMe.value,
                                                  side: BorderSide(
                                                    color: theme.dividerColor,
                                                    width: 1.4,
                                                  ),
                                                  onChanged: controller
                                                      .toggleRememberMe,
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
                              ),
                              const SizedBox(height: AppSizes.md),
                              SizedBox(
                                width: double.infinity,
                                height: _buttonHeight,
                                child: Obx(
                                  () => ElevatedButton(
                                    onPressed: controller.isLoading.value
                                        ? null
                                        : controller.signIn,
                                    style: ElevatedButton.styleFrom(
                                      disabledBackgroundColor: AppColors.tint(
                                        palette.primary,
                                        0.65,
                                      ),
                                      disabledForegroundColor:
                                          theme.colorScheme.onPrimary,
                                    ),
                                    child: AnimatedSwitcher(
                                      duration:
                                          const Duration(milliseconds: 200),
                                      child: controller.isLoading.value
                                          ? SizedBox(
                                              key: const ValueKey('loading'),
                                              width: _loaderSize,
                                              height: _loaderSize,
                                              child: CircularProgressIndicator(
                                                strokeWidth: 2.4,
                                                valueColor:
                                                    AlwaysStoppedAnimation<
                                                        Color>(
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
                                                  size: AppSizes.iconMd -
                                                      AppSizes.xs,
                                                ),
                                                SizedBox(width: AppSizes.sm),
                                                Text(AppText.signIn),
                                              ],
                                            ),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: AppSizes.lg),
                    const _LoginFooter(),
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

class _LoginFooter extends StatelessWidget {
  const _LoginFooter();

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final palette = AppColors.of(context);

    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Iconsax.shield_tick,
              size: AppSizes.iconSm,
              color: palette.primary,
            ),
            const SizedBox(width: AppSizes.xs),
            Flexible(
              child: Text(
                AppText.loginSecurityNote,
                textAlign: TextAlign.center,
                style: textTheme.labelMedium?.copyWith(
                  color: AppColors.textSecondary,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: AppSizes.sm),
        Text(
          AppText.copyrightNotice,
          textAlign: TextAlign.center,
          style: textTheme.labelMedium?.copyWith(
            color: AppColors.textSecondary,
          ),
        ),
        const SizedBox(height: AppSizes.xs),
        Text(
          AppText.appVersion,
          textAlign: TextAlign.center,
          style: textTheme.labelMedium?.copyWith(
            color: AppColors.darkGrey,
          ),
        ),
      ],
    );
  }
}
