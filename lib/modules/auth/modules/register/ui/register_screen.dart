import 'package:doc_app/core/presentation/utils/extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../core/presentation/routing/app_routes.dart';
import '../../../../../core/presentation/theme/app_text_styles.dart';
import '../../../../../core/presentation/widgets/app_filled_button.dart';
import '../../ui/widgets/auth_switcher_button.dart';
import 'containers/register_form.dart';

class RegisterScreen extends StatelessWidget {
  const RegisterScreen({super.key});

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
                'Create Account',
                style: AppTextStyles.bold24,
              ),
              8.verticalSpace,
              Text(
                "Sign up now and start exploring all that our app has to offer. We're excited to welcome you to our community!",
                style: AppTextStyles.regular14.copyWith(height: 1.8),
              ),
              36.verticalSpace,
              RegisterForm(),
              32.verticalSpace,
              AppFilledButton(
                onPressed: () {},
                child: Text('Create Account'),
              ),
              16.verticalSpace,
              AuthSwitcherButton(
                labelText: 'Already have an account?',
                actionText: 'Sign in',
                onSwitch: () => context.pushReplacementNamed(AppRoutes.login),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
