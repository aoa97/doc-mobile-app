import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:reactive_forms/reactive_forms.dart';

import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';

class AppReactiveTextField<T> extends StatelessWidget {
  final String? label;
  final FormControl<T>? formControl;
  final String? formControlName;
  final void Function(FormControl<T>)? onChanged;
  final TextInputType? keyboardType;
  final String? errorText;
  final bool? isObsecureText;
  final Widget? prefixIcon;
  final Widget? suffixIcon;

  const AppReactiveTextField({
    super.key,
    this.formControl,
    this.formControlName,
    this.onChanged,
    this.keyboardType,
    this.errorText,
    this.label,
    this.isObsecureText,
    this.prefixIcon,
    this.suffixIcon,
  });

  @override
  Widget build(BuildContext context) {
    return ReactiveTextField<T>(
      formControl: formControl,
      formControlName: formControlName,
      validationMessages: {
        ValidationMessage.required: (_) => '${label ?? "This field"} is required',
      },
      onChanged: onChanged,
      keyboardType: keyboardType,
      obscureText: isObsecureText ?? false,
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
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16.r),
          borderSide: BorderSide(color: AppColors.grey30),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16.r),
          borderSide: const BorderSide(color: Colors.red),
        ),
        labelStyle: AppTextStyles.medium14,
        isDense: true,
        labelText: label,
        errorText: errorText,
        prefixIcon: prefixIcon,
        suffixIcon: suffixIcon,
      ),
    );
  }
}
