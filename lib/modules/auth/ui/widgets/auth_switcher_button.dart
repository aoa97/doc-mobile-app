import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/presentation/theme/app_text_styles.dart';
import '../../../../core/presentation/utils/extensions.dart';

class AuthSwitcherButton extends StatelessWidget {
  final String labelText;
  final String actionText;
  final VoidCallback onSwitch;

  const AuthSwitcherButton({
    super.key,
    required this.labelText,
    required this.actionText,
    required this.onSwitch,
  });

  @override
  Widget build(BuildContext context) {
    return RichText(
      textAlign: TextAlign.center,
      text: TextSpan(
        text: labelText,
        style: AppTextStyles.regular11.copyWith(color: context.theme.colorScheme.onSurface),
        // recognizer: TapGestureRecognizer()..onTap = () {},
        children: [
          WidgetSpan(
            alignment: .baseline,
            baseline: .alphabetic,
            child: TextButton(
              style: TextButton.styleFrom(
                padding: .symmetric(horizontal: 4.w),
                minimumSize: .zero,
                tapTargetSize: .shrinkWrap,
              ),
              onPressed: onSwitch,
              child: Text(
                actionText,
                style: AppTextStyles.semiBold11,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
