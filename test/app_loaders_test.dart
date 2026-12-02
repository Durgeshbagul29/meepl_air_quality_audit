import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import 'package:meepl_air_quality_audit/utils/constants/colors.dart';
import 'package:meepl_air_quality_audit/utils/popups/loaders.dart';

void main() {
  tearDown(() {
    AppLoaders.hideSnackBar();
    Get.reset();
  });

  void configureView(
    WidgetTester tester, {
    Size size = const Size(390, 844),
    FakeViewPadding padding = const FakeViewPadding(top: 47, bottom: 34),
    FakeViewPadding viewInsets = FakeViewPadding.zero,
  }) {
    tester.view.devicePixelRatio = 1.0;
    tester.view.physicalSize = size;
    tester.view.padding = padding;
    tester.view.viewPadding = padding;
    tester.view.viewInsets = viewInsets;
    addTearDown(tester.view.reset);
  }

  Widget buildHost() {
    return const GetMaterialApp(
      home: Scaffold(
        body: SizedBox.expand(),
      ),
    );
  }

  Finder findToastCard() {
    return find.byWidgetPredicate((widget) {
      if (widget is Container && widget.decoration is BoxDecoration) {
        final box = widget.decoration! as BoxDecoration;
        return box.boxShadow != null && box.boxShadow!.isNotEmpty;
      }
      return false;
    });
  }

  testWidgets('expands symmetrically from horizontal center and contracts on exit',
      (WidgetTester tester) async {
    configureView(tester);
    await tester.pumpWidget(buildHost());
    await tester.pump();

    AppLoaders.successSnackBar(
      title: 'Saved',
      message: 'Audit data synced successfully',
      duration: 2,
    );
    await tester.pump();

    final cardFinder = findToastCard();
    expect(cardFinder, findsOneWidget);

    final initialRect = tester.getRect(cardFinder);
    expect(initialRect.width, lessThan(60.0));
    expect(initialRect.center.dx, closeTo(195.0, 1.5));
    expect(initialRect.top, greaterThanOrEqualTo(47.0));

    await tester.pump(const Duration(milliseconds: 220));
    final midRect = tester.getRect(cardFinder);
    expect(midRect.width, greaterThan(initialRect.width));
    expect(midRect.center.dx, closeTo(195.0, 1.5));

    await tester.pump(const Duration(milliseconds: 400));
    final expandedRect = tester.getRect(cardFinder);
    expect(expandedRect.width, greaterThan(midRect.width));
    expect(expandedRect.center.dx, closeTo(195.0, 1.5));
    expect(find.text('Saved'), findsOneWidget);
    expect(find.text('Audit data synced successfully'), findsOneWidget);
    expect(find.byIcon(Iconsax.tick_circle), findsOneWidget);

    // Wait for 2s timer to trigger dismiss, then advance into reverse animation.
    await tester.pump(const Duration(seconds: 2));
    await tester.pump(const Duration(milliseconds: 220));
    expect(cardFinder, findsOneWidget);
    final contractingRect = tester.getRect(cardFinder);
    expect(contractingRect.width, lessThan(expandedRect.width));
    expect(contractingRect.center.dx, closeTo(195.0, 1.5));

    // Finish reverse animation; overlay entry should now be removed.
    await tester.pump(const Duration(milliseconds: 250));
    await tester.pump();
    expect(cardFinder, findsNothing);
    expect(tester.takeException(), isNull);
  });

  testWidgets('respects safe area, small screens, long text, and keyboard insets',
      (WidgetTester tester) async {
    configureView(
      tester,
      size: const Size(320, 568),
      padding: const FakeViewPadding(top: 44, bottom: 20),
      viewInsets: const FakeViewPadding(bottom: 260),
    );
    await tester.pumpWidget(buildHost());
    await tester.pump();

    AppLoaders.errorSnackBar(
      title: 'Connection Interrupted During Upload',
      message:
          'Unable to reach the monitoring server right now. Please check your network and retry.',
    );
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 600));

    final rect = tester.getRect(findToastCard());
    expect(rect.top, greaterThanOrEqualTo(44.0));
    expect(rect.left, greaterThanOrEqualTo(16.0));
    expect(rect.right, lessThanOrEqualTo(304.0));
    expect(rect.bottom, lessThanOrEqualTo(568.0 - 260.0));
    expect(tester.takeException(), isNull);

    // Clean up pending timer before test ends.
    AppLoaders.hideSnackBar();
    await tester.pump();
  });

  testWidgets('supports tap and downward swipe dismissal without duplicate errors',
      (WidgetTester tester) async {
    configureView(tester);
    await tester.pumpWidget(buildHost());
    await tester.pump();

    AppLoaders.warningSnackBar(
      title: 'Attention',
      message: 'Tap to dismiss',
    );
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 600));

    // Rapid double tap should safely dismiss once.
    await tester.tap(findToastCard());
    await tester.pump(const Duration(milliseconds: 50));
    await tester.tap(findToastCard(), warnIfMissed: false);
    await tester.pumpAndSettle();
    expect(findToastCard(), findsNothing);

    AppLoaders.infoSnackBar(
      title: 'Note',
      message: 'Swipe down to dismiss',
    );
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 600));

    await tester.fling(findToastCard(), const Offset(0, 180), 800);
    await tester.pump(const Duration(milliseconds: 50));
    await tester.pump(const Duration(milliseconds: 400));
    await tester.pump();
    expect(findToastCard(), findsNothing);
    expect(tester.takeException(), isNull);
  });

  testWidgets('supports customSnackBar with preserved color and centered text',
      (WidgetTester tester) async {
    configureView(tester);
    await tester.pumpWidget(buildHost());
    await tester.pump();

    AppLoaders.customSnackBar(message: 'Syncing');
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 600));

    expect(find.text('Syncing'), findsOneWidget);
    final container = tester.widget<Container>(findToastCard());
    final decoration = container.decoration! as BoxDecoration;
    expect(decoration.color, AppColors.darkGreen);
    expect(tester.takeException(), isNull);

    AppLoaders.hideSnackBar();
    await tester.pump();
  });
}
