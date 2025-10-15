import 'package:flutter_dotenv/flutter_dotenv.dart';

class AppConfig {
  static String get baseUrl =>
      dotenv.env['BASE_URL'] ?? 'https://api.example.com';

  // Add other configuration values as needed
  static String get apiVersion => dotenv.env['API_VERSION'] ?? 'v1';
  static bool get isDebugMode =>
      dotenv.env['DEBUG_MODE']?.toLowerCase() == 'true';

  // Timeout configurations
  static int get connectTimeoutSeconds =>
      int.tryParse(dotenv.env['CONNECT_TIMEOUT'] ?? '') ?? 30;
  static int get receiveTimeoutSeconds =>
      int.tryParse(dotenv.env['RECEIVE_TIMEOUT'] ?? '') ?? 30;
}
