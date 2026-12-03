import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:meepl_air_quality_audit/meepl_app.dart';
import 'package:meepl_air_quality_audit/controllers/theme_controller.dart';
import 'package:meepl_air_quality_audit/routes/route_names.dart';
import 'package:meepl_air_quality_audit/utils/constants/colors.dart';
import 'package:meepl_air_quality_audit/utils/constants/enums.dart';
import 'package:meepl_air_quality_audit/common/widgets/screens/no_internet_screen.dart';

void main() {
  tearDown(Get.reset);

  testWidgets('Onboarding screen navigates through slides to Get Started',
      (WidgetTester tester) async {
    await tester.pumpWidget(
      const MeeplApp(initialRoute: RouteNames.onboarding),
    );
    await tester.pumpAndSettle();

    expect(find.text('MEEPL Air Quality Audit'), findsOneWidget);
    expect(find.text('Skip'), findsOneWidget);

    await tester.tap(find.text('Skip'));
    await tester.pumpAndSettle();

    expect(find.text('Get Started'), findsOneWidget);

    await tester.tap(find.text('Get Started'));
    await tester.pumpAndSettle();

    expect(find.text('Dashboard'), findsOneWidget);
  });

  testWidgets('NoInternetScreen displays offline message and triggers retry',
      (WidgetTester tester) async {
    var retried = false;
    await tester.pumpWidget(
      MaterialApp(
        home: NoInternetScreen(
          onRetry: () => retried = true,
        ),
      ),
    );

    expect(find.text('No Internet Connection'), findsOneWidget);
    expect(find.text('Try Again'), findsOneWidget);

    await tester.tap(find.text('Try Again'));
    expect(retried, isTrue);
  });

  testWidgets('SettingsScreen switches between Blue/Green themes and Roboto/Nunito fonts',
      (WidgetTester tester) async {
    await tester.pumpWidget(
      const MeeplApp(initialRoute: RouteNames.settings),
    );
    await tester.pumpAndSettle();

    final ctrl = ThemeController.instance;
    expect(ctrl.colorTheme.value, AppColorTheme.blue);
    expect(ctrl.fontOption.value, AppFontOption.ptSans);
    expect(AppColors.primary, AppColors.bluePalette.primary);
    expect(find.text('Default'), findsNWidgets(2));
    expect(find.text('Default active'), findsOneWidget);

    await tester.tap(find.text('MEEPL Green'));
    await tester.pumpAndSettle();

    expect(ctrl.colorTheme.value, AppColorTheme.green);
    expect(AppColors.primary, AppColors.greenPalette.primary);
    expect(find.text('Reset to Default'), findsOneWidget);

    await tester.tap(find.text('Nunito'));
    await tester.pumpAndSettle();

    expect(ctrl.fontOption.value, AppFontOption.nunito);
    final scaffoldCtx = tester.element(find.byType(Scaffold));
    expect(
      Theme.of(scaffoldCtx).textTheme.bodyMedium?.fontFamily,
      'Nunito',
    );

    await tester.tap(find.text('Reset to Default'));
    await tester.pumpAndSettle();

    expect(ctrl.colorTheme.value, AppColorTheme.blue);
    expect(ctrl.fontOption.value, AppFontOption.ptSans);
    expect(AppColors.primary, AppColors.bluePalette.primary);
    expect(find.text('Default active'), findsOneWidget);
  });

  testWidgets('NavigationMenu shows active Profile icon with primary color',
      (WidgetTester tester) async {
    await tester.pumpWidget(
      const MeeplApp(initialRoute: RouteNames.navigationMenu),
    );
    await tester.pumpAndSettle();

    expect(find.byIcon(Icons.account_circle_outlined), findsOneWidget);

    await tester.tap(find.text('Profile'));
    await tester.pumpAndSettle();

    final activeIcon = tester.widget<Icon>(find.byIcon(Icons.account_circle));
    expect(activeIcon.color, AppColors.primary);
  });
}
