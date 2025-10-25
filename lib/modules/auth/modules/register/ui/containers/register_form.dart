import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../../core/presentation/widgets/app_text_form_field.dart';

class RegisterForm extends StatelessWidget {
  const RegisterForm({super.key});

  @override
  Widget build(BuildContext context) {
    return Form(
      child: Column(
        spacing: 16.h,
        children: [
          AppTextField(label: 'Name'),
          AppTextField(label: 'Email'),
          AppTextField(label: 'Phone'),
          AppTextField(label: 'Password'),
          AppTextField(label: 'Confirm Password'),
        ],
      ),
    );
  }
}
