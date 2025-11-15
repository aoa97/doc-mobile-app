import 'package:doc_app/core/presentation/theme/app_text_styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widget_previews.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'preview_wrapper.dart';

class AppFilledButton extends StatelessWidget {
  final VoidCallback? onPressed;
  final Widget child;
  final Size? size;
  final EdgeInsetsGeometry? padding;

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
          tapTargetSize: .shrinkWrap,
          shape: .all(RoundedRectangleBorder(borderRadius: .circular(16.r))),
          padding: .all(padding ?? .symmetric(vertical: 22.h)),
          fixedSize: .all(size),
          textStyle: .all(AppTextStyles.semiBold16),
        ),
        child: child,
      ),
    );
  }
}

@Preview()
Widget appFilledButtonPreview() {
  return PreviewWrapper(
    child: AppFilledButton(
      onPressed: () {},
      size: Size(200.w, 56.h),
      child: const Text("Get Started"),
    ),
  );
}
