import 'package:flutter_riverpod/flutter_riverpod.dart';

class AppConfig {
  final bool demo;
  final String apiBaseUrl;
  const AppConfig({required this.demo, required this.apiBaseUrl});
}

final appConfigProvider = Provider((_) => const AppConfig(
    demo: bool.fromEnvironment('DEMO_MODE', defaultValue: true),
    apiBaseUrl: String.fromEnvironment('API_BASE_URL',
        defaultValue: 'http://10.0.2.2:3000/api/v1')));
