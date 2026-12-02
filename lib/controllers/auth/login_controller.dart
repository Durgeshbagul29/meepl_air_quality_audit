import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'package:meepl_air_quality_audit/controllers/navigation_controller.dart';
import 'package:meepl_air_quality_audit/routes/route_names.dart';
import 'package:meepl_air_quality_audit/utils/popups/loaders.dart';
import 'package:meepl_air_quality_audit/utils/validators/validators.dart';

/// Manages UI state and client-side validation for the Login screen.
///
/// NOTE: UI-only phase. Mock sign-in navigation is isolated in
/// [_performMockSignIn] so real authentication can be plugged in later
/// without modifying the Login UI.
class LoginController extends GetxController {
  static LoginController get instance => Get.find<LoginController>();

  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final FocusNode emailFocusNode = FocusNode();
  final FocusNode passwordFocusNode = FocusNode();

  final RxBool obscurePassword = true.obs;
  final RxBool rememberMe = false.obs;
  final RxBool isLoading = false.obs;
  final RxBool hasAttemptedSubmit = false.obs;
  final RxBool isFormValid = false.obs;

  @override
  void onInit() {
    super.onInit();
    emailController.addListener(_recomputeFormValidity);
    passwordController.addListener(_recomputeFormValidity);
  }

  void _recomputeFormValidity() {
    final valid = Validators.email(emailController.text) == null &&
        Validators.required(passwordController.text, 'Password') == null;
    if (isFormValid.value != valid) {
      isFormValid.value = valid;
    }
  }

  String? validateEmail(String? value) => Validators.email(value);

  String? validatePassword(String? value) =>
      Validators.required(value, 'Password');

  void togglePasswordVisibility() {
    obscurePassword.toggle();
  }

  void toggleRememberMe(bool? value) {
    rememberMe.value = value ?? false;
  }

  /// Placeholder UI interaction for Forgot Password (no recovery API).
  void onForgotPasswordTap() {
    FocusManager.instance.primaryFocus?.unfocus();
    AppLoaders.infoSnackBar(
      title: 'Password Recovery',
      message:
          'Please contact your MEEPL administrator to reset your password.',
    );
  }

  /// UI-only phase: tapping Sign In navigates directly to the Dashboard without
  /// requiring credentials or backend authentication.
  void signIn() {
    FocusManager.instance.primaryFocus?.unfocus();
    _performMockSignIn();
  }

  /// UI-only demonstration sign-in: navigates directly to Dashboard.
  /// Replace this method with real authentication API calls and form
  /// validation (`formKey.currentState?.validate()`) in a future phase.
  void _performMockSignIn() {
    if (Get.isRegistered<NavigationController>()) {
      NavigationController.instance.resetIndex();
    }
    Get.offAllNamed(RouteNames.navigationMenu);
  }

  @override
  void onClose() {
    emailController.removeListener(_recomputeFormValidity);
    passwordController.removeListener(_recomputeFormValidity);
    emailController.dispose();
    passwordController.dispose();
    emailFocusNode.dispose();
    passwordFocusNode.dispose();
    super.onClose();
  }
}
