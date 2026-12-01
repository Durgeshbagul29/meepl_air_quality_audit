import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:meepl_air_quality_audit/meepl_app.dart';
import 'package:meepl_air_quality_audit/routes/route_names.dart';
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
}
