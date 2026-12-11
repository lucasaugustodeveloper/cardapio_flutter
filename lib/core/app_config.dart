enum AppEnvironment { development, staging, production }

class ConfigurationException implements Exception {
  const ConfigurationException(this.message);

  final String message;

  @override
  String toString() => message;
}

class AppConfig {
  const AppConfig._({
    required this.environment,
    required this.apiBaseUrl,
    required this.authOrigin,
  });

  final AppEnvironment environment;
  final Uri apiBaseUrl;
  final String authOrigin;

  factory AppConfig.fromEnvironment() => AppConfig.parse(
    environment: const String.fromEnvironment(
      'APP_ENV',
      defaultValue: 'development',
    ),
    apiBaseUrl: const String.fromEnvironment('API_BASE_URL'),
    authOrigin: const String.fromEnvironment('AUTH_ORIGIN'),
  );

  factory AppConfig.parse({
    required String environment,
    required String apiBaseUrl,
    required String authOrigin,
  }) {
    final appEnvironment = switch (environment) {
      'development' => AppEnvironment.development,
      'staging' => AppEnvironment.staging,
      'production' => AppEnvironment.production,
      _ => throw const ConfigurationException(
        'APP_ENV deve ser development, staging ou production.',
      ),
    };
    final api = Uri.tryParse(apiBaseUrl);
    if (api == null ||
        !api.hasAuthority ||
        !{'http', 'https'}.contains(api.scheme) ||
        api.userInfo.isNotEmpty ||
        api.hasQuery ||
        api.hasFragment ||
        api.pathSegments.where((segment) => segment.isNotEmpty).isNotEmpty) {
      throw const ConfigurationException(
        'API_BASE_URL deve ser uma URL HTTP(S) válida, sem caminho.',
      );
    }
    final configuredAuthOrigin = authOrigin.trim();
    if (appEnvironment == AppEnvironment.production &&
        configuredAuthOrigin.isEmpty) {
      throw const ConfigurationException(
        'AUTH_ORIGIN é obrigatório em production.',
      );
    }
    final origin = configuredAuthOrigin.isEmpty
        ? api
        : Uri.tryParse(configuredAuthOrigin);
    if (origin == null ||
        !origin.hasAuthority ||
        !{'http', 'https'}.contains(origin.scheme) ||
        origin.userInfo.isNotEmpty ||
        origin.path.isNotEmpty ||
        origin.hasQuery ||
        origin.hasFragment) {
      throw const ConfigurationException(
        'AUTH_ORIGIN deve ser uma origem HTTP(S) válida.',
      );
    }
    if (appEnvironment != AppEnvironment.development &&
        (api.scheme != 'https' || origin.scheme != 'https')) {
      throw const ConfigurationException(
        'HTTPS é obrigatório em staging e production.',
      );
    }
    return AppConfig._(
      environment: appEnvironment,
      apiBaseUrl: api.replace(path: '/'),
      authOrigin: origin.origin,
    );
  }
}
