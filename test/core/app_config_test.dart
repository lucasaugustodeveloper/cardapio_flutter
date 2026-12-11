import 'package:cardapio_flutter/core/app_config.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('defaults non-production auth origin to the API origin', () {
    final config = AppConfig.parse(
      environment: 'development',
      apiBaseUrl: 'http://10.0.2.2:3000',
      authOrigin: '',
    );

    expect(config.environment, AppEnvironment.development);
    expect(config.apiBaseUrl.toString(), 'http://10.0.2.2:3000/');
    expect(config.authOrigin, 'http://10.0.2.2:3000');
  });

  test('allows overriding the auth origin outside production', () {
    final config = AppConfig.parse(
      environment: 'development',
      apiBaseUrl: 'http://10.0.2.2:3000',
      authOrigin: 'http://localhost:3000',
    );

    expect(config.authOrigin, 'http://localhost:3000');
  });

  test(
    'uses development by default while still requiring API configuration',
    () {
      expect(
        () => AppConfig.fromEnvironment(),
        throwsA(
          isA<ConfigurationException>().having(
            (error) => error.message,
            'message',
            contains('API_BASE_URL'),
          ),
        ),
      );
      expect(
        () => AppConfig.parse(
          environment: 'development',
          apiBaseUrl: '',
          authOrigin: 'http://localhost:3000',
        ),
        throwsA(isA<ConfigurationException>()),
      );
    },
  );

  test('requires HTTPS in production and a valid origin', () {
    expect(
      () => AppConfig.parse(
        environment: 'production',
        apiBaseUrl: 'http://api.example.com',
        authOrigin: 'https://app.example.com',
      ),
      throwsA(isA<ConfigurationException>()),
    );
    expect(
      () => AppConfig.parse(
        environment: 'staging',
        apiBaseUrl: 'https://api.example.com',
        authOrigin: 'https://app.example.com/path',
      ),
      throwsA(isA<ConfigurationException>()),
    );
    expect(
      () => AppConfig.parse(
        environment: 'production',
        apiBaseUrl: 'https://api.example.com',
        authOrigin: '',
      ),
      throwsA(
        isA<ConfigurationException>().having(
          (error) => error.message,
          'message',
          contains('AUTH_ORIGIN'),
        ),
      ),
    );
  });
}
