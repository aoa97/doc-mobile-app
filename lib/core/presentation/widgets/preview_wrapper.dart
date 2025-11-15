import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class PreviewWrapper extends StatelessWidget {
  final Widget child;
  final Size? designSize;

  const PreviewWrapper({
    super.key,
    required this.child,
    this.designSize = const Size(375, 812),
  });

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: designSize!,
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, _) => MaterialApp(
        home: Scaffold(
          body: Center(child: child),
        ),
      ),
    );
  }
}
