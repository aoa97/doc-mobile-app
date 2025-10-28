import 'package:doc_app/core/presentation/utils/extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/presentation/routing/app_routes.dart';
import '../../../../core/presentation/theme/app_text_styles.dart';
import '../../controller/cubit/auth_cubit.dart';
import '../../controller/cubit/auth_state.dart';
import '../containers/register_form.dart';
import '../widgets/auth_switcher_button.dart';

class RegisterScreen extends StatelessWidget {
  const RegisterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocListener<AuthCubit, AuthState>(
      listener: (context, state) => state.whenOrNull(
        loading: context.showLoadingOverlay,
        authenticated: () => context
          ..hideLoadingOverlay()
          ..pushReplacementNamed(AppRoutes.home), // We did push here because we left auth gate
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
      ),
    );
  }
}
