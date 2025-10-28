import 'package:doc_app/core/presentation/utils/extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/presentation/routing/app_routes.dart';
import '../../../../core/presentation/theme/app_text_styles.dart';
import '../../controller/cubit/auth_cubit.dart';
import '../../controller/cubit/auth_state.dart';
import '../containers/login_form.dart';
import '../widgets/auth_switcher_button.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocListener<AuthCubit, AuthState>(
      listener: (context, state) => state.whenOrNull(
        loading: context.showLoadingOverlay,
        authenticated: context.hideLoadingOverlay, // We didn't push here because it's handled in AuthGate
        error: (message, _) => context
          ..hideLoadingOverlay()
          ..showErrorDialog(message),
      ),
      child: Scaffold(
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
      ),
    );
  }
}
