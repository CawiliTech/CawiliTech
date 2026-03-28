class Env {
  Env._();

  static const String apiBaseUrl = String.fromEnvironment(
    'API_BASE_URL',
    defaultValue: 'https://api.rasimisha.com/v1',
  );
  static const Duration networkTimeout = Duration(seconds: 25);
}
