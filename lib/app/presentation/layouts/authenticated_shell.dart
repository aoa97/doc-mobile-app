import 'package:doc_app/core/presentation/widgets/app_filled_button.dart';
import 'package:doc_app/modules/auth/controller/cubit/auth_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_hooks/flutter_hooks.dart';

import '../../../core/presentation/widgets/double_back_exit.dart';

class AuthenticatedShell extends HookWidget {
  const AuthenticatedShell({super.key, this.initialTab = 0});

  final int initialTab;

  @override
  Widget build(BuildContext context) {
    final currentPage = useState(initialTab);

    final screens = useMemoized(
      () => [
        (label: "Home", icon: Icons.home, widget: const HomeScreen()),
        (label: "Profile", icon: Icons.person, widget: const ProfileScreen()),
      ],
      [],
    );

    return DoubleBackExit(
      child: Scaffold(
        appBar: AppBar(title: Text(screens[currentPage.value].label)),
        bottomNavigationBar: BottomNavigationBar(
          currentIndex: currentPage.value,
          onTap: (index) => currentPage.value = index,
          items: [...screens.map((e) => BottomNavigationBarItem(label: e.label, icon: Icon(e.icon)))],
        ),
        body: IndexedStack(
          index: currentPage.value,
          children: [...screens.map((e) => e.widget)],
        ),
      ),
    );
  }
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});
  @override
  Widget build(BuildContext context) => ListView.builder(
    itemCount: 50,
    itemBuilder: (context, index) => ListTile(
      leading: const Icon(Icons.person),
      title: Text('User $index'),
    ),
  );
}

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});
  @override
  Widget build(BuildContext context) => Center(
    child: AppFilledButton(
      onPressed: context.read<AuthCubit>().logout,
      child: const Text('Logout'),
    ),
  );
}
