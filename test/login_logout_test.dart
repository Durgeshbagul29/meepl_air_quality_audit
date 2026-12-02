import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';

import 'package:meepl_air_quality_audit/controllers/auth/login_controller.dart';
import 'package:meepl_air_quality_audit/meepl_app.dart';
import 'package:meepl_air_quality_audit/routes/app_route_observer.dart';
import 'package:meepl_air_quality_audit/routes/route_names.dart';

void main() {
  tearDown(Get.reset);

  testWidgets('LoginScreen displays branding, form fields, and footer',
      (WidgetTester tester) async {
    await tester.pumpWidget(
      const MeeplApp(initialRoute: RouteNames.login),
    );
    await tester.pumpAndSettle();

    expect(find.text('MAHABAL ENVIRO ENGINEERS PVT. LTD.'), findsOneWidget);
    expect(find.text('Welcome Back'), findsOneWidget);
    expect(
      find.text('Sign in to continue to your Air Quality Audit workspace.'),
      findsOneWidget,
    );
    expect(find.text('Enter your email address'), findsOneWidget);
    expect(find.text('Enter your password'), findsOneWidget);
    expect(find.text('Remember Me'), findsOneWidget);
    expect(find.text('Forgot Password?'), findsOneWidget);
    expect(find.text('Sign In'), findsOneWidget);
    expect(find.text('Secure access to your audit workspace.'), findsOneWidget);
    expect(find.text('Version 1.0.0'), findsOneWidget);
  });

  testWidgets('LoginController validators check email and password format',
      (WidgetTester tester) async {
    await tester.pumpWidget(
      const MeeplApp(initialRoute: RouteNames.login),
    );
    await tester.pumpAndSettle();

    final controller = LoginController.instance;
    expect(controller.validateEmail(''), 'Email address is required');
    expect(controller.validateEmail('invalid-email'),
        'Enter a valid email address');
    expect(controller.validateEmail('engineer@meepl.co.in'), isNull);
    expect(controller.validatePassword(''), 'Password is required');
    expect(controller.validatePassword('secret123'), isNull);
  });

  testWidgets('Password visibility toggle reveals and hides password text',
      (WidgetTester tester) async {
    await tester.pumpWidget(
      const MeeplApp(initialRoute: RouteNames.login),
    );
    await tester.pumpAndSettle();

    final controller = LoginController.instance;
    expect(controller.obscurePassword.value, isTrue);

    await tester.tap(find.byIcon(Iconsax.eye_slash));
    await tester.pumpAndSettle();

    expect(controller.obscurePassword.value, isFalse);
    expect(find.byIcon(Iconsax.eye), findsOneWidget);

    await tester.tap(find.byIcon(Iconsax.eye));
    await tester.pumpAndSettle();

    expect(controller.obscurePassword.value, isTrue);
  });

  testWidgets(
      'Tapping Sign In navigates directly to Dashboard and Profile Logout clears stack',
      (WidgetTester tester) async {
    await tester.pumpWidget(
      const MeeplApp(initialRoute: RouteNames.login),
    );
    await tester.pumpAndSettle();

    await tester.ensureVisible(find.text('Sign In'));
    await tester.tap(find.text('Sign In'));
    await tester.pumpAndSettle();

    // Navigated to Dashboard (NavigationMenu).
    expect(AppRouteObserver.instance.currentRouteName, RouteNames.navigationMenu);
    expect(find.text('Dashboard'), findsOneWidget);

    // Open Profile tab.
    await tester.tap(find.text('Profile'));
    await tester.pumpAndSettle();

    expect(find.text('Logout'), findsOneWidget);
    expect(find.text('Sign out from your account'), findsOneWidget);

    // Tap Logout -> Confirmation dialog appears.
    await tester.ensureVisible(find.text('Logout'));
    await tester.tap(find.text('Logout'));
    await tester.pumpAndSettle();

    expect(
      find.text('Are you sure you want to logout from your account?'),
      findsOneWidget,
    );

    // Tap Cancel -> remain on Profile.
    await tester.tap(find.text('Cancel'));
    await tester.pumpAndSettle();
    expect(find.text('Sign out from your account'), findsOneWidget);

    // Tap Logout again and confirm -> navigate to Login and clear stack.
    await tester.tap(find.text('Logout'));
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(ElevatedButton, 'Logout'));
    await tester.pumpAndSettle();

    expect(AppRouteObserver.instance.currentRouteName, RouteNames.login);
    expect(
      AppRouteObserver.instance.hasRoute(RouteNames.navigationMenu),
      isFalse,
    );
    expect(find.text('Welcome Back'), findsOneWidget);
  });
}
