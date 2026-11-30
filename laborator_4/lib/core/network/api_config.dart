abstract final class ApiConfig {
  static const baseUrl = String.fromEnvironment(
    'API_BASE_URL',
    defaultValue: 'https://test-api-jlbn.onrender.com/lab2026/v1',
  );
  static const feedPath = '/feed';
  static const feedDetailsPath = '/feed/details';
  static const requestTimeout = Duration(seconds: 60);
}
