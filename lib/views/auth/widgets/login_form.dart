import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';

import 'package:meepl_air_quality_audit/controllers/auth/login_controller.dart';
import 'package:meepl_air_quality_audit/utils/constants/app_text.dart';
import 'package:meepl_air_quality_audit/utils/constants/colors.dart';
import 'package:meepl_air_quality_audit/utils/constants/sizes.dart';
import 'package:meepl_air_quality_audit/views/auth/widgets/login_remember_forgot_row.dart';
import 'package:meepl_air_quality_audit/views/auth/widgets/login_submit_button.dart';
import 'package:meepl_air_quality_audit/views/auth/widgets/login_text_field.dart';

/// Card-wrapped Login form containing email, password, options, and submit button.
class LoginForm extends StatelessWidget {
  const LoginForm({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = LoginController.instance;
    final theme = Theme.of(context);
    final palette = AppColors.of(context);

    return Container(
      padding: const EdgeInsets.all(AppSizes.lg),
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        borderRadius: BorderRadius.circular(AppSizes.cardRadiusLg),
        border: Border.symmetric(
            vertical: BorderSide(color: theme.dividerColor, width: 2)),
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
              const SizedBox(height: AppSizes.spaceBtwInputFields),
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
                    onPressed: controller.togglePasswordVisibility,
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
              const LoginRememberForgotRow(),
              const SizedBox(height: AppSizes.md),
              const LoginSubmitButton(),
            ],
          ),
        ),
      ),
    );
  }
}
