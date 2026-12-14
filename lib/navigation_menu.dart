import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';

import 'package:meepl_air_quality_audit/common/widgets/navigation/app_back_scope.dart';
import 'package:meepl_air_quality_audit/controllers/audit_controller.dart';
import 'package:meepl_air_quality_audit/controllers/navigation_controller.dart';
import 'package:meepl_air_quality_audit/utils/constants/colors.dart';
import 'package:meepl_air_quality_audit/utils/constants/sizes.dart';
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
        bottomNavigationBar: Container(
          decoration: BoxDecoration(
            color: AppColors.white,
            borderRadius: const BorderRadius.vertical(
              top: Radius.circular(AppSizes.borderRadiusNav),
            ),
            boxShadow: [
              BoxShadow(
                color: AppColors.tint(AppColors.black, 0.06),
                blurRadius: AppSizes.md,
                offset: const Offset(0, -AppSizes.xs),
              ),
            ],
          ),
          child: CustomPaint(
            foregroundPainter: const _TopCurveBorderPainter(
              color: AppColors.border,
              radius: AppSizes.borderRadiusNav,
              strokeWidth: AppSizes.borderWidthSm,
            ),
            child: ClipRRect(
              borderRadius: const BorderRadius.vertical(
                top: Radius.circular(AppSizes.borderRadiusNav),
              ),
              child: Obx(
                () => NavigationBar(
                  backgroundColor: Colors.transparent,
                  surfaceTintColor: Colors.transparent,
                  elevation: 0,
                  height: AppSizes.navBarHeight,
                  selectedIndex:
                      controller.index.value.clamp(0, _screens.length - 1),
                  onDestinationSelected: controller.select,
                  destinations: [
                    NavigationDestination(
                      icon: const Icon(
                        Iconsax.category,
                        color: AppColors.textSecondary,
                      ),
                      selectedIcon: Icon(
                        Iconsax.category5,
                        color: palette.primary,
                      ),
                      label: 'Dashboard',
                    ),
                    NavigationDestination(
                      icon: const Icon(
                        Iconsax.task_square,
                        color: AppColors.textSecondary,
                      ),
                      selectedIcon: Icon(
                        Iconsax.task_square5,
                        color: palette.primary,
                      ),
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

class _TopCurveBorderPainter extends CustomPainter {
  const _TopCurveBorderPainter({
    required this.color,
    required this.radius,
    required this.strokeWidth,
  });

  final Color color;
  final double radius;
  final double strokeWidth;

  @override
  void paint(Canvas canvas, Size size) {
    final halfStroke = strokeWidth / 2;
    final r = radius.clamp(0.0, size.width / 2);

    final path = Path()
      ..moveTo(halfStroke, r)
      ..arcToPoint(
        Offset(r, halfStroke),
        radius: Radius.circular(r),
        clockwise: true,
      )
      ..lineTo(size.width - r, halfStroke)
      ..arcToPoint(
        Offset(size.width - halfStroke, r),
        radius: Radius.circular(r),
        clockwise: true,
      );

    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round;

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant _TopCurveBorderPainter oldDelegate) {
    return oldDelegate.color != color ||
        oldDelegate.radius != radius ||
        oldDelegate.strokeWidth != strokeWidth;
  }
}
