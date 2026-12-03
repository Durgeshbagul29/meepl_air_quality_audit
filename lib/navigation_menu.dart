import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';

import 'package:meepl_air_quality_audit/common/widgets/navigation/app_back_scope.dart';
import 'package:meepl_air_quality_audit/controllers/audit_controller.dart';
import 'package:meepl_air_quality_audit/controllers/navigation_controller.dart';
import 'package:meepl_air_quality_audit/utils/constants/colors.dart';
import 'package:meepl_air_quality_audit/views/audits/audit_list_screen.dart';
import 'package:meepl_air_quality_audit/views/dashboard/dashboard_screen.dart';
import 'package:meepl_air_quality_audit/views/profile/profile_screen.dart';

/// Hosts bottom-navigation tabs: Dashboard, Audits, Profile.
class NavigationMenu extends StatelessWidget {
  const NavigationMenu({super.key});

  static const List<Widget> _screens = <Widget>[
    DashboardScreen(),
    AuditListScreen(),
    ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    final controller = NavigationController.instance;
    final palette = AppColors.of(context);

    return AppBackScope.mainMenuShell(
      child: Scaffold(
        backgroundColor: palette.background,
        body: Obx(() {
          final safeIndex =
              controller.index.value.clamp(0, _screens.length - 1);
          return IndexedStack(
            index: safeIndex,
            children: _screens,
          );
        }),
        floatingActionButton: Obx(
          () => controller.index.value == NavigationController.profileIndex
              ? const SizedBox.shrink()
              : FloatingActionButton.extended(
                  backgroundColor: palette.primary,
                  foregroundColor: Colors.white,
                  onPressed: () => Get.find<AuditController>()
                      .createNewAudit(fromMainMenu: true),
                  icon: const Icon(Iconsax.add),
                  label: const Text('New Audit'),
                ),
        ),
        bottomNavigationBar: Obx(
          () => Container(
            decoration: BoxDecoration(
              color: AppColors.white,
              borderRadius: const BorderRadius.vertical(
                top: Radius.circular(24),
              ),
              boxShadow: [
                BoxShadow(
                  color: AppColors.black.withAlpha(13),
                  blurRadius: 16,
                  offset: const Offset(0, -4),
                ),
              ],
            ),
            child: CustomPaint(
              foregroundPainter: const _TopCurvedBorderPainter(
                radius: 24,
                color: AppColors.border,
                strokeWidth: 1.2,
              ),
              child: ClipRRect(
                borderRadius: const BorderRadius.vertical(
                  top: Radius.circular(24),
                ),
                child: NavigationBar(
                  height: 72,
                  elevation: 0,
                  backgroundColor: Colors.transparent,
                  surfaceTintColor: Colors.transparent,
                  selectedIndex:
                      controller.index.value.clamp(0, _screens.length - 1),
                  onDestinationSelected: controller.select,
                  destinations: [
                    NavigationDestination(
                      icon: const Icon(
                        Iconsax.category,
                        color: AppColors.textSecondary,
                      ),
                      selectedIcon:
                          Icon(Iconsax.category5, color: palette.primary),
                      label: 'Dashboard',
                    ),
                    NavigationDestination(
                      icon: const Icon(
                        Iconsax.task_square,
                        color: AppColors.textSecondary,
                      ),
                      selectedIcon:
                          Icon(Iconsax.task_square5, color: palette.primary),
                      label: 'Audits',
                    ),
                    NavigationDestination(
                      icon: const Icon(
                        Icons.account_circle_outlined,
                        color: AppColors.textSecondary,
                      ),
                      selectedIcon: Icon(
                        Icons.account_circle,
                        color: palette.primary,
                      ),
                      label: 'Profile',
                    ),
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

/// Paints a smooth border along the curved top-left, top, and top-right edges.
class _TopCurvedBorderPainter extends CustomPainter {
  const _TopCurvedBorderPainter({
    required this.radius,
    required this.color,
    required this.strokeWidth,
  });

  final double radius;
  final Color color;
  final double strokeWidth;

  @override
  void paint(Canvas canvas, Size size) {
    final halfStroke = strokeWidth / 2;
    final r = radius - halfStroke;
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..isAntiAlias = true;

    final path = Path()
      ..moveTo(halfStroke, radius)
      ..arcToPoint(
        Offset(radius, halfStroke),
        radius: Radius.circular(r),
      )
      ..lineTo(size.width - radius, halfStroke)
      ..arcToPoint(
        Offset(size.width - halfStroke, radius),
        radius: Radius.circular(r),
      );

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant _TopCurvedBorderPainter oldDelegate) =>
      oldDelegate.radius != radius ||
      oldDelegate.color != color ||
      oldDelegate.strokeWidth != strokeWidth;
}
