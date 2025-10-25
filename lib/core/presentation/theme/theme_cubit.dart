import 'package:flutter/material.dart';
import 'package:hydrated_bloc/hydrated_bloc.dart';

import 'app_theme.dart';

class ThemeCubit extends HydratedCubit<ThemeData> {
  static final _lightTheme = AppTheme.light;
  static final _darkTheme = AppTheme.dark;

  ThemeCubit() : super(_lightTheme);

  void toggleTheme() => emit(state == _lightTheme ? _darkTheme : _lightTheme);

  @override
  ThemeData? fromJson(Map<String, dynamic> json) {
    return json['isDark'] ? _darkTheme : _lightTheme;
  }

  @override
  Map<String, dynamic>? toJson(ThemeData state) {
    return {'isDark': state.brightness == Brightness.dark};
  }
}
