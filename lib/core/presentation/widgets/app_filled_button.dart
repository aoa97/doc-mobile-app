import 'package:doc_app/core/presentation/theme/app_text_styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AppFilledButton extends StatelessWidget {
  final VoidCallback? onPressed;
  final Widget child;
  final Size? size;
  final Padding? padding;

  const AppFilledButton({
    super.key,
    required this.onPressed,
    required this.child,
    this.size,
    this.padding,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size == null ? double.infinity : null,
      child: FilledButton(
        onPressed: onPressed,
        style: ButtonStyle(
          tapTargetSize: MaterialTapTargetSize.shrinkWrap,
          shape: WidgetStateProperty.all(RoundedRectangleBorder(borderRadius: BorderRadius.circular(16.r))),
          padding: WidgetStateProperty.all(EdgeInsets.symmetric(vertical: 22.h)),
          fixedSize: WidgetStateProperty.all(size),
          textStyle: WidgetStateProperty.all(AppTextStyles.semiBold16),
        ),
        child: child,
      ),
    );
  }
}
