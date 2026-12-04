import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'package:meepl_air_quality_audit/common/widgets/system_ui/app_system_ui_overlay.dart';
import 'package:meepl_air_quality_audit/controllers/auth/login_controller.dart';
import 'package:meepl_air_quality_audit/utils/constants/sizes.dart';
import 'package:meepl_air_quality_audit/views/auth/widgets/auth_header.dart';
import 'package:meepl_air_quality_audit/views/auth/widgets/login_footer.dart';
import 'package:meepl_air_quality_audit/views/auth/widgets/login_form.dart';

/// Corporate UI-only Login screen for MEEPL Air Quality Audit.
class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  static const double _maxCardWidth = 460;

  @override
  Widget build(BuildContext context) {
    if (!Get.isRegistered<LoginController>()) {
      Get.put(LoginController());
    }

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
                child: const Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    AuthHeader(),
                    SizedBox(height: AppSizes.lg),
                    LoginForm(),
                    SizedBox(height: AppSizes.lg),
                    LoginFooter(),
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
