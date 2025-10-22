import 'dart:convert';
import 'package:flutter/services.dart' show rootBundle;

class AppConfig {
  static late String baseUrl;
  static late String environment;

  static Future<void> initialize({String? env, String? url}) async {
    // Check command-line arguments first
    final commandLineUrl = const String.fromEnvironment(
      'API_BASE_URL',
      defaultValue: '',
    );
    final commandLineEnv = const String.fromEnvironment(
      'FLUTTER_ENV',
      defaultValue: '',
    );

    // Initialize values
    baseUrl = commandLineUrl;
    environment = commandLineEnv;

    // If command-line values are empty, try config file
    if (baseUrl.isEmpty || environment.isEmpty) {
      try {
        final configEnv = env ?? 'development';
        final jsonString = await rootBundle.loadString(
          'config/env.$configEnv.json',
        );
        final Map<String, dynamic> jsonMap = json.decode(jsonString);

        if (environment.isEmpty) {
          environment = jsonMap['FLUTTER_ENV'] as String;
        }
        if (baseUrl.isEmpty) {
          baseUrl = jsonMap['API_BASE_URL'] as String;
        }
      } catch (e) {
        // Use defaults if needed
        if (environment.isEmpty) {
          environment = env ?? 'development';
        }
        if (baseUrl.isEmpty) {
          baseUrl = url ?? 'http://192.168.0.180:8080';
        }
      }
    }
  }

  static bool get isDevelopment => environment == 'development';
  static bool get isProduction => environment == 'production';
  static bool get isStaging => environment == 'staging';
}
