import 'package:doc_app/core/infrastructure/network/api_constants.dart';

enum Environment {
  development,
  production,
}

enum Plan {
  free,
  premium,
}

class AppConfig {
  static Environment _environment = Environment.development;
  static Plan _plan = Plan.free;

  static Environment get environment => _environment;
  static Plan get plan => _plan;

  static void setEnvironment(Environment env) {
    _environment = env;
  }

  static void setPlan(Plan planType) {
    _plan = planType;
  }

  static void configure({required Environment environment, required Plan plan}) {
    _environment = environment;
    _plan = plan;
  }

  // Environment checks
  static bool get isDevelopment => _environment == Environment.development;
  static bool get isProduction => _environment == Environment.production;

  // Plan checks
  static bool get isFree => _plan == Plan.free;
  static bool get isPremium => _plan == Plan.premium;

  // Environment-specific configurations
  static String get apiBaseUrl {
    switch (_environment) {
      case Environment.development:
        return ApiConstants.apiBaseUrl;
      case Environment.production:
        return ApiConstants.apiBaseUrl;
    }
  }

  static bool get enableLogging => isDevelopment;

  static String get appName {
    final envSuffix = isDevelopment ? ' (Dev)' : '';
    final planSuffix = isPremium ? ' Premium' : '';
    return 'DocApp$envSuffix$planSuffix';
  }

  // Plan-specific features
  static bool get hasAdvancedFeatures => isPremium;
  static bool get hasAds => isFree;
  static int get maxDocuments => isPremium ? -1 : 10; // -1 = unlimited
  static bool get canExportPDF => isPremium;
}
