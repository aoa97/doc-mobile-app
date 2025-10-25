import 'package:doc_app/core/presentation/theme/app_colors.dart';
import 'package:flutter/material.dart';

class AppTheme {
  static final light = ThemeData(
    brightness: Brightness.light,
    primaryColor: AppColors.primarySwatch,
    colorScheme: ColorScheme.light(
      primary: AppColors.primarySwatch,
      onPrimary: AppColors.light,
      surface: AppColors.light,
      onSurface: AppColors.dark,
    ),
  );

  static final dark = ThemeData(
    brightness: Brightness.dark,
    primaryColor: AppColors.primarySwatch,
    colorScheme: ColorScheme.dark(
      primary: AppColors.primarySwatch,
      onPrimary: AppColors.light,
      surface: AppColors.dark,
      onSurface: AppColors.light,
    ),
  );
}
