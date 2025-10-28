import 'package:reactive_forms/reactive_forms.dart';

extension FormGroupExtension on FormGroup {
  void patchSeverErrors(Map<String, dynamic> errors) {
    for (final e in errors.keys) {
      final list = (errors[e] ?? []) as List<String>;
      controls[e]?.setErrors({list.first: list.first});
    }
    markAllAsTouched();
  }
}

extension FormControlExtension on FormControl {
  void patchServerError(String error) {
    setErrors({error: error});
    markAsTouched();
  }
}
