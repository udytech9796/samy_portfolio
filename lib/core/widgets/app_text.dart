import 'package:flutter/material.dart';
import 'colors.dart';

/// Typography roles from blueprint §4.3.
class AppText {
  const AppText._();

  static TextStyle base({
    double size = 14,
    FontWeight weight = FontWeight.w400,
    Color? color,
    double? height,
  }) => TextStyle(
    fontSize: size,
    fontWeight: weight,
    color: color ?? AppColors.textSecondary,
    height: height,
  );

  static TextStyle sectionTitle([double size = 20]) =>
      base(size: size, weight: FontWeight.w600, color: AppColors.textColor);
  static TextStyle subSectionTitle() => base(size: 16);
  static TextStyle cardTitle() => base(size: 20, color: AppColors.textColor);
  static TextStyle body() => base(size: 15, height: 1.8);
  static TextStyle meta() => base(size: 16, color: AppColors.textColor);
  static TextStyle chip() => base(size: 12);
  static TextStyle tab() => base(size: 16);
  static TextStyle button() =>
      base(size: 14, weight: FontWeight.w800, color: AppColors.onAccent);
  static TextStyle badge() =>
      base(size: 14, weight: FontWeight.w700, color: AppColors.onAccent);
}
