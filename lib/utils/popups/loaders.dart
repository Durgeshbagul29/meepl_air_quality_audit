import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';

import 'package:meepl_air_quality_audit/utils/constants/colors.dart';
import 'package:meepl_air_quality_audit/utils/constants/sizes.dart';
import 'package:meepl_air_quality_audit/utils/popups/widgets/slide_toast_widget.dart';
import 'package:meepl_air_quality_audit/utils/popups/widgets/toast_content_widget.dart';

class AppLoaders {
  AppLoaders._();

  static OverlayEntry? _currentEntry;

  static void hideSnackBar() {
    if (_currentEntry != null) {
      if (_currentEntry!.mounted) {
        _currentEntry!.remove();
      }
      _currentEntry = null;
    }

    final context = Get.context;
    if (context != null) {
      ScaffoldMessenger.of(context).hideCurrentSnackBar();
    }
  }

  static void _showToast({
    required Widget icon,
    required String title,
    String message = '',
    required Color backgroundColor,
    Duration duration = const Duration(seconds: 3),
  }) {
    hideSnackBar();

    final overlay = Get.key.currentState?.overlay ??
        (Get.context != null ? Navigator.maybeOf(Get.context!)?.overlay : null);

    if (overlay == null) {
      final context = Get.context;
      if (context == null) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          elevation: AppSizes.cardElevation * 3,
          behavior: SnackBarBehavior.floating,
          margin: const EdgeInsets.all(AppSizes.spaceBtwItems),
          backgroundColor: backgroundColor,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppSizes.borderRadiusLg),
          ),
          duration: duration,
          content: ToastContentWidget(
            icon: icon,
            title: title,
            message: message,
            titleStyle: const TextStyle(
              color: AppColors.white,
              fontWeight: FontWeight.bold,
              fontSize: AppSizes.fontSizeSm,
            ),
            messageStyle: const TextStyle(
              color: AppColors.white,
              fontSize: AppSizes.fontSizeXs,
            ),
          ),
        ),
      );
      return;
    }

    late OverlayEntry entry;
    entry = OverlayEntry(
      builder: (context) => SlideToastWidget(
        icon: icon,
        title: title,
        message: message,
        backgroundColor: backgroundColor,
        duration: duration,
        onDismissed: () {
          if (_currentEntry == entry) {
            if (_currentEntry!.mounted) {
              _currentEntry!.remove();
            }
            _currentEntry = null;
          }
        },
      ),
    );

    _currentEntry = entry;
    overlay.insert(entry);
  }

  static void customSnackBar({
    required Object message,
    Duration duration = const Duration(seconds: 3),
  }) {
    _showToast(
      icon: const SizedBox.shrink(),
      title: message.toString(),
      backgroundColor: AppColors.darkGreen,
      duration: duration,
    );
  }

  static void infoSnackBar({
    required String title,
    String message = '',
    Duration duration = const Duration(seconds: 3),
  }) {
    _showToast(
      icon: const Icon(Iconsax.info_circle, color: AppColors.white),
      title: title,
      message: message,
      backgroundColor: AppColors.darkGreen,
      duration: duration,
    );
  }

  static void successSnackBar({
    required String title,
    String message = '',
    int duration = 3,
  }) {
    _showToast(
      icon: const Icon(Iconsax.tick_circle, color: AppColors.white),
      title: title,
      message: message,
      backgroundColor: AppColors.success,
      duration: Duration(seconds: duration),
    );
  }

  static void warningSnackBar({required String title, String message = ''}) {
    _showToast(
      icon: const Icon(Iconsax.warning_2, color: AppColors.white),
      title: title,
      message: message,
      backgroundColor: AppColors.warning,
    );
  }

  static void errorSnackBar({required String title, String message = ''}) {
    _showToast(
      icon: const Icon(Iconsax.close_circle, color: AppColors.white),
      title: title,
      message: message,
      backgroundColor: AppColors.error,
    );
  }
}
