import 'package:doc_app/core/presentation/reactive_forms/reactive_forms_extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:reactive_forms/reactive_forms.dart';

import '../../../../core/presentation/widgets/app_filled_button.dart';
import '../../../../core/presentation/widgets/app_reactive_obsecure_text_field.dart';
import '../../../../core/presentation/widgets/app_reactive_text_field.dart';
import '../../controller/cubit/auth_cubit.dart';
import '../../controller/cubit/auth_state.dart';
import '../../controller/forms/register_form_group.dart';
import '../../data/models/register_request_body.dart';
import '../widgets/auth_password_validation.dart';

class RegisterForm extends HookWidget {
  const RegisterForm({super.key});

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<AuthCubit>();
    final registerForm = useMemoized(RegisterFormGroup.new);

    void register() {
      registerForm.unfocus();

      if (registerForm.invalid) {
        registerForm.markAllAsTouched();
        return;
      }

      final params = RegisterRequestBody(
        name: registerForm.name.value!,
        email: registerForm.email.value!,
        phone: registerForm.phone.value!,
        password: registerForm.password.value!,
        passwordConfirmation: registerForm.confirmPassword.value!,
        gender: "1",
      );

      cubit.register(params);
    }

    return BlocListener<AuthCubit, AuthState>(
      listener: (context, state) => state.whenOrNull(
        error: (_, fields) => fields != null ? registerForm.patchSeverErrors(fields) : null,
      ),
      child: ReactiveForm(
        formGroup: registerForm,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            AppReactiveTextField(
              formControl: registerForm.name,
              label: 'Name',
            ),
            16.verticalSpace,
            AppReactiveTextField(
              formControl: registerForm.email,
              label: 'Email',
            ),
            16.verticalSpace,
            AppReactiveTextField(
              formControl: registerForm.phone,
              keyboardType: TextInputType.phone,
              label: 'Phone',
            ),
            16.verticalSpace,
            AppReactiveObsecureTextField(
              label: 'Password',
              formControl: registerForm.password,
            ),
            16.verticalSpace,
            AppReactiveObsecureTextField(
              label: 'Confirm Password',
              formControl: registerForm.confirmPassword,
            ),
            AuthPasswordValidation(
              margin: EdgeInsets.only(top: 16.h),
              passwordFormControl: registerForm.password,
            ),
            AuthPasswordValidation(
              margin: EdgeInsets.only(top: 16.h),
              passwordFormControl: registerForm.confirmPassword,
            ),
            32.verticalSpace,
            AppFilledButton(
              onPressed: register,
              child: Text('Create Account'),
            ),
          ],
        ),
      ),
    );
  }
}
