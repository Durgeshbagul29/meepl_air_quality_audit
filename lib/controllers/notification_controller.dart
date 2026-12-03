import 'package:get/get.dart';

import 'package:meepl_air_quality_audit/models/notification_model.dart';
import 'package:meepl_air_quality_audit/utils/helpers/app_helpers.dart';

enum NotificationFilter {
  all('All'),
  unread('Unread'),
  audit('Audit'),
  sync('Sync'),
  alert('Alert');

  const NotificationFilter(this.label);

  final String label;
}

class NotificationController extends GetxController {
  final RxList<AppNotification> notifications = <AppNotification>[].obs;
  final Rx<NotificationFilter> selectedFilter = NotificationFilter.all.obs;

  @override
  void onInit() {
    super.onInit();
    _loadSampleNotifications();
  }

  int get unreadCount => notifications.where((n) => !n.isRead).length;

  List<AppNotification> get filteredNotifications {
    switch (selectedFilter.value) {
      case NotificationFilter.all:
        return notifications.toList();
      case NotificationFilter.unread:
        return notifications.where((n) => !n.isRead).toList();
      case NotificationFilter.audit:
        return notifications
            .where((n) => n.category == NotificationCategory.audit)
            .toList();
      case NotificationFilter.sync:
        return notifications
            .where((n) => n.category == NotificationCategory.sync)
            .toList();
      case NotificationFilter.alert:
        return notifications
            .where((n) => n.category == NotificationCategory.alert)
            .toList();
    }
  }

  void setFilter(NotificationFilter filter) {
    selectedFilter.value = filter;
  }

  void markAsRead(String id) {
    final index = notifications.indexWhere((n) => n.id == id);
    if (index == -1 || notifications[index].isRead) return;
    notifications[index] = notifications[index].copyWith(isRead: true);
  }

  void markAllAsRead() {
    if (unreadCount == 0) return;
    for (var i = 0; i < notifications.length; i++) {
      if (!notifications[i].isRead) {
        notifications[i] = notifications[i].copyWith(isRead: true);
      }
    }
    AppHelpers.success('All notifications marked as read.');
  }

  void removeNotification(String id) {
    notifications.removeWhere((n) => n.id == id);
  }

  void clearAll() {
    if (notifications.isEmpty) return;
    notifications.clear();
    AppHelpers.info('Notifications cleared.');
  }

  Future<void> refreshNotifications() async {
    await Future<void>.delayed(const Duration(milliseconds: 350));
    if (notifications.isEmpty) {
      _loadSampleNotifications();
    }
  }

  void _loadSampleNotifications() {
    final now = DateTime.now();
    notifications.assignAll([
      AppNotification(
        id: 'notif-1',
        title: 'PM2.5 Threshold Alert',
        message:
            'Hourly reading at CAAQMS Station #04 exceeded 60 µg/m³ during 14:00–15:00 check.',
        timestamp: now.subtract(const Duration(minutes: 18)),
        category: NotificationCategory.alert,
        isRead: false,
      ),
      AppNotification(
        id: 'notif-2',
        title: 'Draft Datasheet Auto-Saved',
        message:
            'Format D-01 Daily Site Monitoring Datasheet progress has been saved locally.',
        timestamp: now.subtract(const Duration(hours: 2)),
        category: NotificationCategory.audit,
        isRead: false,
      ),
      AppNotification(
        id: 'notif-3',
        title: 'Offline Sync Completed',
        message:
            '2 pending site observation records were synchronized successfully.',
        timestamp: now.subtract(const Duration(hours: 5)),
        category: NotificationCategory.sync,
        isRead: true,
      ),
      AppNotification(
        id: 'notif-4',
        title: 'Reference Instrument Calibration Due',
        message:
            'BAM-1020 Reference Sampler calibration certificate expires in 5 days.',
        timestamp: now.subtract(const Duration(days: 1, hours: 3)),
        category: NotificationCategory.alert,
        isRead: true,
      ),
      AppNotification(
        id: 'notif-5',
        title: 'Audit Report Ready',
        message:
            'Completed daily datasheet for Industrial Zone North is ready for preview.',
        timestamp: now.subtract(const Duration(days: 2)),
        category: NotificationCategory.audit,
        isRead: true,
      ),
      AppNotification(
        id: 'notif-6',
        title: 'App Theme & Font Updated',
        message:
            'Your display preferences are saved and applied across all audit forms.',
        timestamp: now.subtract(const Duration(days: 3)),
        category: NotificationCategory.system,
        isRead: true,
      ),
    ]);
  }
}
