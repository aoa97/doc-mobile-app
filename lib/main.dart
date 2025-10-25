import 'core/infrastructure/config/app_initializer.dart';
import 'core/infrastructure/config/app_runner.dart';

void main() async {
  await AppInitializer.setup();
  AppRunner.run();
}
