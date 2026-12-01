import 'package:flutter/material.dart';

import 'package:meepl_air_quality_audit/utils/popups/loaders.dart';

class AppHelpers {
  AppHelpers._();

  static void success(String message) =>
      AppLoaders.successSnackBar(title: 'Success', message: message);
  static void error(String message) =>
      AppLoaders.errorSnackBar(title: 'Error', message: message);
  static void info(String message) =>
      AppLoaders.infoSnackBar(title: 'Note', message: message);
  static void warning(String message) =>
      AppLoaders.warningSnackBar(title: 'Attention', message: message);

  static double? parse(String? s) =>
      s == null ? null : double.tryParse(s.trim());

  static bool isWide(BuildContext c) => MediaQuery.of(c).size.width >= 700;
}
