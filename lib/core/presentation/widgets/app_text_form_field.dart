import 'package:doc_app/core/presentation/theme/app_colors.dart';
import 'package:doc_app/core/presentation/theme/app_text_styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AppTextField extends StatelessWidget {
  final String label;

  const AppTextField({
    super.key,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    return TextField(
      style: TextStyle(fontSize: 14.sp),
      decoration: InputDecoration(
        contentPadding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 17.h),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16.r),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16.r),
          borderSide: BorderSide(color: AppColors.grey30),
        ),
        labelStyle: AppTextStyles.medium14,
        isDense: true,
        labelText: label,
      ),
    );
  }
}
