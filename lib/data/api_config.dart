/// API Configuration & Project Identification
class ApiConfig {
  ApiConfig._();

  /// Google Cloud / Generative AI Project ID
  static const String projectId = 'gen-lang-client-0560787455';

  /// Optional OpenWeatherMap or custom API Key (if provided)
  static const String apiKey = '';

  /// Custom User-Agent header for API requests
  static Map<String, String> get headers => {
        'X-Goog-User-Project': projectId,
        'Accept': 'application/json',
      };
}
