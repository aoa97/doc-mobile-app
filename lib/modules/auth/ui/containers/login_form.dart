import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:reactive_forms/reactive_forms.dart';

import '../../../../core/presentation/widgets/app_filled_button.dart';
import '../../../../core/presentation/widgets/app_reactive_obsecure_text_field.dart';
import '../../../../core/presentation/widgets/app_reactive_text_field.dart';
import '../../controller/cubit/auth_cubit.dart';
import '../../controller/forms/login_form_group.dart';
import '../../data/models/login_request_body.dart';
import '../widgets/auth_password_validation.dart';

class LoginForm extends HookWidget {
  const LoginForm({super.key});

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<AuthCubit>();
    final loginForm = useMemoized(LoginFormGroup.new);

    void login() {
      loginForm.unfocus();

      if (loginForm.invalid) {
        loginForm.markAllAsTouched();
        return;
      }

      final params = LoginRequestBody(
        email: loginForm.email.value!, // "ahmed.usama@example.con"
        password: loginForm.password.value!, // "#99999999#"
      );

      cubit.login(params);
    }

    return ReactiveForm(
      formGroup: loginForm,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AppReactiveTextField(
            formControl: loginForm.email,
            label: 'Email',
          ),
          16.verticalSpace,
          AppReactiveObsecureTextField(
            label: 'Password',
            formControl: loginForm.password,
          ),
          AuthPasswordValidation(
            margin: EdgeInsets.only(top: 16.h),
            passwordFormControl: loginForm.password,
          ),
          32.verticalSpace,
          AppFilledButton(
            onPressed: login,
            child: Text('Login'),
          ),
        ],
      ),
    );
  }
}
