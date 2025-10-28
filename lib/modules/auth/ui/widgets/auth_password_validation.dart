import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:reactive_forms/reactive_forms.dart';

import '../../../../core/presentation/theme/app_colors.dart';
import '../../../../core/presentation/theme/app_text_styles.dart';
import '../../../../core/presentation/utils/regex.dart';

class AuthPasswordValidation extends HookWidget {
  final FormControl<String> passwordFormControl;
  final EdgeInsetsGeometry? margin;

  const AuthPasswordValidation({
    super.key,
    this.margin,
    required this.passwordFormControl,
  });

  @override
  Widget build(BuildContext context) {
    final isFocused = useState(false);

    useEffect(() {
      final subscription = passwordFormControl.focusChanges.listen((focused) {
        isFocused.value = focused;
      });

      return subscription.cancel;
    }, []);

    return AnimatedCrossFade(
      crossFadeState: isFocused.value ? CrossFadeState.showSecond : CrossFadeState.showFirst,
      sizeCurve: Curves.easeInOutCubicEmphasized,
      duration: const Duration(milliseconds: 300),
      firstChild: const SizedBox.shrink(),
      secondChild: ReactiveValueListenableBuilder<String>(
        formControl: passwordFormControl,
        builder: (context, control, _) {
          final value = control.value ?? '';

          final rules = [
            (label: 'At least 8 characters', matched: AppRegex.hasMinLength(value)),
            (label: 'At least one uppercase letter', matched: AppRegex.hasUpperCase(value)),
            (label: 'At least one lowercase letter', matched: AppRegex.hasLowerCase(value)),
            (label: 'At least one number', matched: AppRegex.hasNumber(value)),
            (label: 'At least one special character', matched: AppRegex.hasSpecialCharacter(value)),
          ];

          return Padding(
            padding: margin ?? EdgeInsets.zero,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ...rules.map(
                  (r) => Padding(
                    padding: const EdgeInsets.symmetric(vertical: 2),
                    child: Text(
                      '• ${r.label}',
                      style: AppTextStyles.regular12.copyWith(
                        color: r.matched ? AppColors.success : null,
                        decoration: r.matched ? TextDecoration.lineThrough : null,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
