class Config {
  static const String apiBaseUrl = String.fromEnvironment(
    'API_BASE_URL',
    defaultValue: 'http://localhost:8001',
  );
  
  static const bool isProduction = bool.fromEnvironment('dart.vm.product');
}
