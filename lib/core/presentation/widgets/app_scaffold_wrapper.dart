import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../theme/theme_cubit.dart';

class AppScaffoldWrapper extends StatelessWidget {
  final Widget? child;

  const AppScaffoldWrapper({super.key, this.child});

  @override
  Widget build(BuildContext context) {
    final themeCubit = context.read<ThemeCubit>();

    return Scaffold(
      floatingActionButton: FloatingActionButton(
        shape: const CircleBorder(),
        tooltip: 'Toggle theme',
        onPressed: themeCubit.toggleTheme,
        child: const Icon(Icons.brightness_6),
      ),
      body: child,
    );
  }
}
