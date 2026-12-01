import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'app_colors.dart';

class AppTextStyles {
  AppTextStyles._();

  static TextStyle _base(double size, FontWeight w, Color c) =>
      GoogleFonts.inter(fontSize: size, fontWeight: w, color: c);

  static TextStyle get h1 => _base(24, FontWeight.w700, AppColors.textPrimary);
  static TextStyle get h2 => _base(18, FontWeight.w700, AppColors.textPrimary);
  static TextStyle get h3 => _base(15, FontWeight.w600, AppColors.textPrimary);
  static TextStyle get body => _base(14, FontWeight.w400, AppColors.textPrimary);
  static TextStyle get bodyBold => _base(14, FontWeight.w600, AppColors.textPrimary);
  static TextStyle get caption => _base(12, FontWeight.w400, AppColors.textSecondary);
  static TextStyle get captionBold => _base(12, FontWeight.w600, AppColors.textSecondary);
  static TextStyle get button => _base(14, FontWeight.w600, Colors.white);
}
