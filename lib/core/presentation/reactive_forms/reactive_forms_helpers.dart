import 'package:flutter/material.dart';
import 'package:reactive_forms/reactive_forms.dart';

abstract final class ReactiveFormHelper {
  static Map<String, String Function(Object)> setDefaultValidationMessages(BuildContext context) {
    return {
      ValidationMessage.required: (_) => 'This field is required',
      ValidationMessage.email: (_) => 'Invalid email',
      ValidationMessage.minLength: (_) => 'Too short',
      ValidationMessage.maxLength: (_) => 'Too long',
      ValidationMessage.mustMatch: (_) => 'Passwords don\'t match',
      ValidationMessage.requiredTrue: (_) => 'This field must be checked',
    };
  }
}
