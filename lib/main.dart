import 'package:flutter/material.dart';

import 'app/doc_app.dart';
import 'core/routing/app_router.dart';

void main() {
  runApp(
    DocApp(
      appRouter: AppRouter(),
    ),
  );
}
