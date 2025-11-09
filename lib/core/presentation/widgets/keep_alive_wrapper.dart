import 'package:flutter/material.dart';

/// A wrapper widget that keeps its child alive in scrollable widgets.
///
/// Useful with [PageView], [ListView], [GridView], and [TabBarView] to prevent
/// child widgets from being disposed when scrolled off-screen.
///
/// Example:
/// ```dart
/// PageView(
///   children: [
///     KeepAliveWrapper(child: MyScreen1()),
///     KeepAliveWrapper(child: MyScreen2()),
///   ],
/// )
/// ```
class KeepAliveWrapper extends StatefulWidget {
  const KeepAliveWrapper({
    required this.child,
    super.key,
  });

  final Widget child;

  @override
  State<KeepAliveWrapper> createState() => _KeepAliveWrapperState();
}

class _KeepAliveWrapperState extends State<KeepAliveWrapper> with AutomaticKeepAliveClientMixin {
  @override
  bool get wantKeepAlive => true;

  @override
  Widget build(BuildContext context) {
    super.build(context); // Required for AutomaticKeepAliveClientMixin
    return widget.child;
  }
}
