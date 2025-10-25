import 'package:doc_app/core/presentation/theme/app_text_styles.dart';
import 'package:doc_app/core/presentation/utils/extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../core/presentation/routing/app_routes.dart';
import '../../../../../core/presentation/widgets/app_filled_button.dart';
import '../../ui/widgets/auth_switcher_button.dart';
import 'containers/auth_form_fields_container.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.fromLTRB(24.w, 50.h, 24.w, 24.h),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                'Welcome Back',
                style: AppTextStyles.bold24,
              ),
              8.verticalSpace,
              Text(
                "We're excited to have you back, can't wait to see what you've been up to since you last logged in.",
                style: AppTextStyles.regular14.copyWith(height: 1.8),
              ),
              36.verticalSpace,
              LoginForm(),
              32.verticalSpace,
              AppFilledButton(
                onPressed: () {},
                child: Text('Login'),
              ),
              16.verticalSpace,
              AuthSwitcherButton(
                labelText: 'Don\'t have an account?',
                actionText: 'Sign up',
                onSwitch: () => context.pushReplacementNamed(AppRoutes.register),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
