import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';

import 'package:meepl_air_quality_audit/common/widgets/system_ui/app_system_ui_overlay.dart';
import 'package:meepl_air_quality_audit/controllers/auth/login_controller.dart';
import 'package:meepl_air_quality_audit/utils/constants/colors.dart';
import 'package:meepl_air_quality_audit/utils/constants/sizes.dart';
import 'package:meepl_air_quality_audit/utils/theme/app_text_styles.dart';
import 'package:meepl_air_quality_audit/views/auth/widgets/auth_header.dart';
import 'package:meepl_air_quality_audit/views/auth/widgets/login_text_field.dart';

/// Corporate UI-only Login screen for MEEPL Air Quality Audit.
class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.isRegistered<LoginController>()
        ? Get.find<LoginController>()
        : Get.put(LoginController());
    const green = AppColors.greenPalette;

    return AppSystemUiOverlay(
      child: Scaffold(
        backgroundColor: green.background,
        body: SafeArea(
          child: Center(
            child: SingleChildScrollView(
              keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
              padding: const EdgeInsets.symmetric(
                horizontal: AppSizes.md,
                vertical: AppSizes.lg,
              ),
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 460),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    const AuthHeader(),
                    const SizedBox(height: AppSizes.lg),
                    Container(
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        color: AppColors.white,
                        borderRadius: BorderRadius.circular(AppSizes.cardRadiusLg),
                        border: Border.all(color: AppColors.border),
                        boxShadow: [
                          BoxShadow(
                            color: AppColors.tint(green.primaryDark, 0.06),
                            blurRadius: 18,
                            offset: const Offset(0, 6),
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
                                label: 'Email Address',
                                hint: 'Enter your email address',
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
                              const SizedBox(height: AppSizes.spaceBtwInputFields),
                              Obx(
                                () => LoginTextField(
                                  label: 'Password',
                                  hint: 'Enter your password',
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
                                        ? 'Show password'
                                        : 'Hide password',
                                    icon: Icon(
                                      controller.obscurePassword.value
                                          ? Iconsax.eye_slash
                                          : Iconsax.eye,
                                      size: 20,
                                      color: AppColors.textSecondary,
                                    ),
                                  ),
                                ),
                              ),
                              const SizedBox(height: 12),
                              Row(
                                children: [
                                  Expanded(
                                    child: InkWell(
                                      borderRadius: BorderRadius.circular(8),
                                      onTap: () => controller.toggleRememberMe(
                                        !controller.rememberMe.value,
                                      ),
                                      child: Padding(
                                        padding: const EdgeInsets.symmetric(
                                          vertical: 4,
                                        ),
                                        child: Row(
                                          mainAxisSize: MainAxisSize.min,
                                          children: [
                                            SizedBox(
                                              width: 24,
                                              height: 24,
                                              child: Obx(
                                                () => Checkbox(
                                                  value: controller
                                                      .rememberMe.value,
                                                  activeColor: green.primary,
                                                  checkColor: AppColors.white,
                                                  shape: RoundedRectangleBorder(
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            5),
                                                  ),
                                                  side: const BorderSide(
                                                    color: AppColors.border,
                                                    width: 1.4,
                                                  ),
                                                  onChanged: controller
                                                      .toggleRememberMe,
                                                ),
                                              ),
                                            ),
                                            const SizedBox(width: 8),
                                            Flexible(
                                              child: Text(
                                                'Remember Me',
                                                style: AppTextStyles.body
                                                    .copyWith(
                                                  fontSize: 13.5,
                                                  color: green.textPrimary,
                                                ),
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
                                      foregroundColor: green.primaryDark,
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 8,
                                        vertical: 8,
                                      ),
                                      minimumSize: const Size(48, 40),
                                    ),
                                    child: Text(
                                      'Forgot Password?',
                                      style: AppTextStyles.bodyBold.copyWith(
                                        fontSize: 13.5,
                                        color: green.primary,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 20),
                              SizedBox(
                                width: double.infinity,
                                height: 50,
                                child: Obx(
                                  () => ElevatedButton(
                                    onPressed: controller.isLoading.value
                                        ? null
                                        : controller.signIn,
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: green.primary,
                                      foregroundColor: AppColors.white,
                                      disabledBackgroundColor:
                                          AppColors.tint(green.primary, 0.65),
                                      disabledForegroundColor: AppColors.white,
                                      elevation: 0,
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(
                                          AppSizes.buttonRadius,
                                        ),
                                      ),
                                    ),
                                    child: AnimatedSwitcher(
                                      duration:
                                          const Duration(milliseconds: 200),
                                      child: controller.isLoading.value
                                          ? const SizedBox(
                                              key: ValueKey('loading'),
                                              width: 22,
                                              height: 22,
                                              child: CircularProgressIndicator(
                                                strokeWidth: 2.4,
                                                valueColor:
                                                    AlwaysStoppedAnimation<
                                                        Color>(AppColors.white),
                                              ),
                                            )
                                          : const Row(
                                              key: ValueKey('label'),
                                              mainAxisSize: MainAxisSize.min,
                                              children: [
                                                Icon(Iconsax.login, size: 19),
                                                SizedBox(width: 8),
                                                Text('Sign In'),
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
                    _LoginFooter(green: green),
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
  const _LoginFooter({required this.green});

  final AppThemePalette green;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Iconsax.shield_tick,
              size: 15,
              color: green.primary,
            ),
            const SizedBox(width: 6),
            Flexible(
              child: Text(
                'Secure access to your audit workspace.',
                textAlign: TextAlign.center,
                style: AppTextStyles.caption.copyWith(
                  color: AppColors.textSecondary,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        Text(
          '© 2026 MAHABAL ENVIRO ENGINEERS PVT. LTD.',
          textAlign: TextAlign.center,
          style: AppTextStyles.caption.copyWith(
            fontSize: 11.5,
            color: AppColors.textSecondary,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          'Version 1.0.0',
          textAlign: TextAlign.center,
          style: AppTextStyles.caption.copyWith(
            fontSize: 11,
            color: AppColors.darkGrey,
          ),
        ),
      ],
    );
  }
}
