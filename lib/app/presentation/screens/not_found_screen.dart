import 'package:flutter/material.dart';

class NotFoundScreen extends StatelessWidget {
  final String? routePath;

  const NotFoundScreen({super.key, required this.routePath});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Center(
        child: Text("Page not found for '${routePath ?? "this path"}'."),
      ),
    );
  }
}
