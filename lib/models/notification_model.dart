import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';

import 'package:meepl_air_quality_audit/utils/constants/colors.dart';

enum NotificationCategory {
  audit('Audit', Iconsax.document_text),
  sync('Sync', Iconsax.refresh),
  alert('Alert', Iconsax.warning_2),
  system('System', Iconsax.setting_2);

  const NotificationCategory(this.label, this.icon);

  final String label;
  final IconData icon;

  Color get color {
    switch (this) {
      case NotificationCategory.audit:
        return AppColors.info;
      case NotificationCategory.sync:
        return AppColors.success;
      case NotificationCategory.alert:
        return AppColors.warning;
      case NotificationCategory.system:
        return AppColors.textSecondary;
    }
  }
}

class AppNotification {
  const AppNotification({
    required this.id,
    required this.title,
    required this.message,
    required this.timestamp,
    required this.category,
    this.isRead = false,
    this.auditId,
  });

  final String id;
  final String title;
  final String message;
  final DateTime timestamp;
  final NotificationCategory category;
  final bool isRead;
  final String? auditId;

  AppNotification copyWith({
    String? id,
    String? title,
    String? message,
    DateTime? timestamp,
    NotificationCategory? category,
    bool? isRead,
    String? auditId,
  }) {
    return AppNotification(
      id: id ?? this.id,
      title: title ?? this.title,
      message: message ?? this.message,
      timestamp: timestamp ?? this.timestamp,
      category: category ?? this.category,
      isRead: isRead ?? this.isRead,
      auditId: auditId ?? this.auditId,
    );
  }
}
