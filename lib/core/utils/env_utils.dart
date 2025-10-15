import 'dart:developer';

import '../config/app_config.dart';

/// Utility class to help with environment configuration
class EnvUtils {
  /// Log current environment configuration (for debugging)
  static void logCurrentConfig() {
    if (AppConfig.isDebugMode) {
      log('=== Current Environment Configuration ===');
      log('Base URL: ${AppConfig.baseUrl}');
      log('API Version: ${AppConfig.apiVersion}');
      log('Debug Mode: ${AppConfig.isDebugMode}');
      log('Connect Timeout: ${AppConfig.connectTimeoutSeconds}s');
      log('Receive Timeout: ${AppConfig.receiveTimeoutSeconds}s');
      log('==========================================');
    }
  }

  /// Check if the app is running in development mode
  static bool get isDevelopment => AppConfig.baseUrl.contains('localhost');

  /// Check if the app is running in production mode
  static bool get isProduction => !isDevelopment && !AppConfig.isDebugMode;
}
