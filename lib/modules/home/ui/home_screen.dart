import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/presentation/widgets/app_filled_button.dart';
import '../../auth/controller/cubit/auth_cubit.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Center(
        child: AppFilledButton(
          onPressed: context.read<AuthCubit>().logout,
          child: Text('Logout'),
        ),
      ),
    );
  }
}
