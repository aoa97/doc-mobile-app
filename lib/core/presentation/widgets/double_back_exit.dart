import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_hooks/flutter_hooks.dart';

class DoubleBackExit extends HookWidget {
  final Widget child;

  const DoubleBackExit({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    final lastBackPress = useState<DateTime?>(null);

    return PopScope(
      canPop: false, // We will handle pop manually
      onPopInvokedWithResult: (didPop, result) {
        if (didPop) return; // Pop already happened (no need to handle)

        final now = DateTime.now();
        final isPressedRecently =
            lastBackPress.value != null && now.difference(lastBackPress.value!) < const Duration(seconds: 2);

        if (isPressedRecently) {
          SystemNavigator.pop();
        } else {
          // 🕐 Save timestamp and show Snackbar
          lastBackPress.value = now;
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Press back again to exit'),
              duration: Duration(seconds: 2),
            ),
          );
        }
      },
      child: child,
    );
  }
}
