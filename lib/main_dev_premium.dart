import 'package:flutter/material.dart';

import 'app/doc_app.dart';
import 'core/infrastructure/config/app_config.dart';
import 'core/infrastructure/config/app_initializer.dart';

void main() async {
  // Configure: Development + Premium
  AppConfig.configure(environment: Environment.development, plan: Plan.premium);

  // Initialize app
  await AppInitializer.setup();

  runApp(DocApp());
}
