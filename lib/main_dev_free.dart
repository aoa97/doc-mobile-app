import 'package:flutter/material.dart';

import 'app/doc_app.dart';
import 'core/infrastructure/config/app_config.dart';
import 'core/infrastructure/config/app_initializer.dart';

void main() async {
  // Configure: Development + Free
  AppConfig.configure(environment: Environment.development, plan: Plan.free);

  // Initialize app
  await AppInitializer.setup();

  runApp(DocApp());
}
