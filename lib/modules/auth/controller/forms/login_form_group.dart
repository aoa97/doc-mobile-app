import 'package:reactive_forms/reactive_forms.dart';

class LoginFormGroup extends FormGroup {
  final email = FormControl<String>(validators: [Validators.required, Validators.email]);
  final password = FormControl<String>(validators: [Validators.required]);

  late final group = {
    'email': email,
    'password': password,
  };

  LoginFormGroup() : super({}) {
    addAll(group);
    updateValue({
      'email': 'ahmed8@example.com',
      'password': '00000000',
    });
  }
}
