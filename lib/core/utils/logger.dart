import 'package:flutter/foundation.dart';
import 'package:real_estate_app/config/app_config.dart';

/// Simple logger — replace with a structured logger in production if needed.
class AppLogger {
  AppLogger._();

  static void debug(String message, {String? tag}) {
    if (AppConfig.isDevelopment && kDebugMode) {
      debugPrint('[${tag ?? 'DEBUG'}] $message');
    }
  }

  static void info(String message, {String? tag}) {
    debugPrint('[${tag ?? 'INFO'}] $message');
  }

  static void error(String message, {Object? error, StackTrace? stackTrace}) {
    debugPrint('[ERROR] $message');
    if (error != null) debugPrint('  $error');
    if (stackTrace != null) debugPrint('  $stackTrace');
  }
}
