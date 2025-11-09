import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../app/presentation/layouts/authenticated_shell.dart';
import '../../controller/cubit/auth_cubit.dart';
import '../../controller/cubit/auth_state.dart';
import '../screen/login_screen.dart';

/// A widget that renders either the home screen or the login screen
/// based on the authentication state of the user.
class AuthGate extends StatelessWidget {
  const AuthGate({super.key});

  @override
  Widget build(BuildContext context) {
    final authState = context.select((AuthCubit c) => c.state);

    return authState.maybeWhen(
      authenticated: () => AuthenticatedShell(),
      orElse: () => const LoginScreen(),
    );
  }
}
