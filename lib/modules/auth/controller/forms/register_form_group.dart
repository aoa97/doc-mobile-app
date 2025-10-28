import 'package:reactive_forms/reactive_forms.dart';

class RegisterFormGroup extends FormGroup {
  final name = FormControl<String>(validators: [Validators.required]);
  final email = FormControl<String>(validators: [Validators.required, Validators.email]);
  final phone = FormControl<String>(validators: [Validators.required]);
  final password = FormControl<String>(validators: [Validators.required]);
  final confirmPassword = FormControl<String>();

  late final group = {
    'name': name,
    'email': email,
    'phone': phone,
    'password': password,
    'password_confirmation': confirmPassword,
  };

  RegisterFormGroup() : super({}) {
    addAll(group);

    setValidators([
      Validators.mustMatch("password", "password_confirmation"),
    ]);
  }
}
