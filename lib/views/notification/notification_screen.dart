import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';

import 'package:meepl_air_quality_audit/common/widgets/appbar/common_app_bar.dart';
import 'package:meepl_air_quality_audit/common/widgets/dialogs/confirmation_dialog.dart';
import 'package:meepl_air_quality_audit/common/widgets/states/empty_state_widget.dart';
import 'package:meepl_air_quality_audit/controllers/notification_controller.dart';
import 'package:meepl_air_quality_audit/utils/constants/sizes.dart';
import 'package:meepl_air_quality_audit/views/notification/widgets/notification_card.dart';
import 'package:meepl_air_quality_audit/views/notification/widgets/notification_filter_bar.dart';
import 'package:meepl_air_quality_audit/views/notification/widgets/notification_summary_bar.dart';

class NotificationScreen extends StatelessWidget {
  const NotificationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.isRegistered<NotificationController>()
        ? Get.find<NotificationController>()
        : Get.put<NotificationController>(
            NotificationController(),
            permanent: true,
          );

    return Scaffold(
      appBar: CommonAppBar(
        title: 'Notifications',
        actions: [
          Obx(() {
            if (controller.notifications.isEmpty) {
              return const SizedBox.shrink();
            }
            return IconButton(
              tooltip: 'Clear all',
              onPressed: () async {
                final confirmed = await ConfirmationDialog.show(
                  title: 'Clear Notifications',
                  message: 'Remove all notifications from your inbox?',
                  confirmLabel: 'Clear all',
                  destructive: true,
                  icon: Iconsax.trash,
                );
                if (confirmed) {
                  controller.clearAll();
                }
              },
              icon: const Icon(Iconsax.trash),
            );
          }),
        ],
      ),
      body: SafeArea(
        top: false,
        child: Obx(() {
          final allItems = controller.notifications;
          final filtered = controller.filteredNotifications;
          final selectedFilter = controller.selectedFilter.value;
          final unreadCount = controller.unreadCount;

          return Column(
            children: [
              NotificationFilterBar(
                selectedFilter: selectedFilter,
                unreadCount: unreadCount,
                onSelect: controller.setFilter,
              ),
              if (allItems.isNotEmpty)
                NotificationSummaryBar(
                  totalCount: filtered.length,
                  unreadCount: unreadCount,
                  onMarkAllRead: controller.markAllAsRead,
                ),
              Expanded(
                child: RefreshIndicator(
                  onRefresh: controller.refreshNotifications,
                  child: filtered.isEmpty
                      ? ListView(
                          physics: const AlwaysScrollableScrollPhysics(),
                          children: [
                            SizedBox(
                              height: MediaQuery.of(context).size.height * 0.58,
                              child: EmptyStateWidget(
                                title: selectedFilter == NotificationFilter.all
                                    ? 'No notifications'
                                    : 'No ${selectedFilter.label.toLowerCase()} notifications',
                                message: selectedFilter == NotificationFilter.all
                                    ? 'You are all caught up. Pull down to refresh.'
                                    : 'Try switching filters to view other notifications.',
                                icon: Iconsax.notification,
                              ),
                            ),
                          ],
                        )
                      : ListView.separated(
                          padding: const EdgeInsets.fromLTRB(
                            AppSizes.md,
                            AppSizes.xs,
                            AppSizes.md,
                            AppSizes.mdLg,
                          ),
                          itemCount: filtered.length,
                          separatorBuilder: (_, __) =>
                              const SizedBox(height: AppSizes.cardRadiusSm),
                          itemBuilder: (context, index) {
                            final item = filtered[index];
                            return NotificationCard(
                              notification: item,
                              onTap: () => controller.markAsRead(item.id),
                              onDismissed: () =>
                                  controller.removeNotification(item.id),
                            );
                          },
                        ),
                ),
              ),
            ],
          );
        }),
      ),
    );
  }
}
