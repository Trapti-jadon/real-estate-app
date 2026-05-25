/// Application-wide configuration (environment, feature flags, etc.).
class AppConfig {
  AppConfig._();

  static const String appName = 'Real Estate';
  static const String appVersion = '1.0.0';

  /// Set via build flavors or --dart-define in production.
  static const String environment = String.fromEnvironment(
    'ENV',
    defaultValue: 'development',
  );

  static bool get isDevelopment => environment == 'development';
  static bool get isProduction => environment == 'production';
}
