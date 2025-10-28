import 'package:flutter/material.dart';

import 'app_dialogs.dart';

extension Navigation on BuildContext {
  Future<dynamic> pushNamed(String routeName, {Object? arguments}) {
    return Navigator.of(this).pushNamed(routeName, arguments: arguments);
  }

  Future<dynamic> pushReplacementNamed(String routeName, {Object? arguments}) {
    return Navigator.of(this).pushReplacementNamed(routeName, arguments: arguments);
  }

  Future<dynamic> pushNamedAndRemoveUntil(
    String routeName, {
    Object? arguments,
    required RoutePredicate predicate,
  }) {
    return Navigator.of(this).pushNamedAndRemoveUntil(routeName, predicate, arguments: arguments);
  }

  void pop() => Navigator.of(this).pop();
}

extension Theming on BuildContext {
  ThemeData get theme => Theme.of(this);
}

extension Dialogs on BuildContext {
  Future<void> showErrorDialog(String message) => AppDialogs.showErrorDialog(this, message: message);

  Future<void> showLoadingOverlay({String? message}) => AppDialogs.showLoadingDialog(this, message: message);

  void hideLoadingOverlay() => AppDialogs.hideLoading(this);
}
