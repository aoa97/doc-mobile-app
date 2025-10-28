import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:reactive_forms/reactive_forms.dart';

import '../theme/app_colors.dart';
import 'app_reactive_text_field.dart';

class AppReactiveObsecureTextField extends HookWidget {
  final FormControl<String> formControl;
  final String label;

  const AppReactiveObsecureTextField({
    super.key,
    required this.label,
    required this.formControl,
  });

  @override
  Widget build(BuildContext context) {
    final showText = useState<bool>(false);

    return AppReactiveTextField(
      formControl: formControl,
      isObsecureText: !showText.value,
      label: label,
      suffixIcon: GestureDetector(
        onTap: () => showText.value = !showText.value,
        child: Icon(
          showText.value ? Icons.visibility_off : Icons.visibility,
          color: AppColors.primarySwatch,
        ),
      ),
    );
  }
}
