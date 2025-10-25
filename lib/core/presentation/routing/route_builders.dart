import 'package:flutter/material.dart';
import 'package:page_transition/page_transition.dart';

class RouteBuilders {
  static Route<T> material<T>(
    Widget page, {
    RouteSettings? settings,
  }) {
    return MaterialPageRoute<T>(
      builder: (_) => page,
      settings: settings,
    );
  }

  static Route<T> animated<T>(
    Widget page, {
    RouteSettings? settings,
    PageTransitionType transition = PageTransitionType.rightToLeft,
    Duration duration = const Duration(milliseconds: 300),
    bool fullscreenDialog = false,
    Curve? curve,
    Alignment? alignment,
  }) {
    return PageTransition<T>(
      child: page,
      type: transition,
      settings: settings,
      duration: duration,
      fullscreenDialog: fullscreenDialog,
      curve: curve ?? Curves.linear,
      alignment: alignment,
    );
  }
}
