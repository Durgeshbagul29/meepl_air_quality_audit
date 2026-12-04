import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';

import 'package:meepl_air_quality_audit/controllers/daily_datasheet_controller.dart';
import 'package:meepl_air_quality_audit/meepl_app.dart';
import 'package:meepl_air_quality_audit/models/audit_model.dart';
import 'package:meepl_air_quality_audit/routes/route_names.dart';
import 'package:meepl_air_quality_audit/views/forms/sections/section_a_site_details.dart';

void main() {
  tearDown(() {
    Get.reset();
  });

  testWidgets(
      'Opening DailyDatasheetScreen always resets to Tab A (section 0)',
      (WidgetTester tester) async {
    await tester.pumpWidget(
      const MeeplApp(initialRoute: RouteNames.navigationMenu),
    );
    await tester.pumpAndSettle();

    final ds = Get.find<DailyDatasheetController>();
    ds.startNew(AuditModel(id: 'test-audit-1'));

    // Simulate leaving the controller on another tab before opening the screen.
    ds.goTo(4);
    expect(ds.currentSection.value, 4);

    Get.toNamed(RouteNames.datasheet);
    await tester.pumpAndSettle();

    expect(ds.currentSection.value, 0);
    expect(find.byType(SectionASiteDetails), findsOneWidget);

    // Scroll horizontal tab bar away and navigate to another tab, then re-open.
    if (ds.tabScroll.hasClients && ds.tabScroll.position.maxScrollExtent > 0) {
      ds.tabScroll.jumpTo(ds.tabScroll.position.maxScrollExtent);
      expect(ds.tabScroll.offset, greaterThan(0));
    }
    ds.goTo(3);
    expect(ds.currentSection.value, 3);

    Get.back();
    await tester.pumpAndSettle();

    ds.goTo(5);
    Get.toNamed(RouteNames.datasheet);
    await tester.pumpAndSettle();

    expect(ds.currentSection.value, 0);
    expect(find.byType(SectionASiteDetails), findsOneWidget);
    if (ds.tabScroll.hasClients) {
      expect(ds.tabScroll.offset, 0);
    }
  });
}
