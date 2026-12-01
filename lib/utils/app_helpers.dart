import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../app/theme/app_colors.dart';

class AppHelpers {
  AppHelpers._();

  static void success(String message) => _show('Success', message, AppColors.success, Icons.check_circle);
  static void error(String message) => _show('Error', message, AppColors.error, Icons.error);
  static void info(String message) => _show('Note', message, AppColors.darkGreen, Icons.info);
  static void warning(String message) => _show('Attention', message, AppColors.warning, Icons.warning_amber);

  static void _show(String title, String msg, Color c, IconData icon) {
    Get.closeAllSnackbars();
    Get.snackbar(
      title,
      msg,
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: c,
      colorText: Colors.white,
      icon: Icon(icon, color: Colors.white),
      margin: const EdgeInsets.all(12),
      borderRadius: 12,
      duration: const Duration(seconds: 3),
    );
  }

  static double? parse(String? s) => s == null ? null : double.tryParse(s.trim());

  static bool isWide(BuildContext c) => MediaQuery.of(c).size.width >= 700;
}
