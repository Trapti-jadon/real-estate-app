/// API-related constants. Wire base URLs per environment when integrating backend.
class ApiConstants {
  ApiConstants._();

  static const String baseUrl = String.fromEnvironment(
    'API_BASE_URL',
    defaultValue: 'https://api.example.com',
  );

  static const Duration connectTimeout = Duration(seconds: 30);
  static const Duration receiveTimeout = Duration(seconds: 30);

  // Endpoints — placeholders for future integration
  static const String properties = '/properties';
  static const String users = '/users';
  static const String auth = '/auth';
}
