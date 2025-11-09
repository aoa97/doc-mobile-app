import 'package:flutter/material.dart';

import 'app/doc_app.dart';
import 'core/infrastructure/config/app_config.dart';
import 'core/infrastructure/config/app_initializer.dart';

void main() async {
  // Configure: Production + Free
  AppConfig.configure(environment: Environment.production, plan: Plan.free);

  // Initialize app
  await AppInitializer.setup();

  runApp(DocApp());
}
