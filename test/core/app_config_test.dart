import 'package:cardapio_flutter/core/app_config.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('accepts a configured development API and auth origin', () {
    final config = AppConfig.parse(
      environment: 'development',
      apiBaseUrl: 'http://10.0.2.2:3000',
      authOrigin: 'http://localhost:3000',
    );

    expect(config.environment, AppEnvironment.development);
    expect(config.apiBaseUrl.toString(), 'http://10.0.2.2:3000/');
    expect(config.authOrigin, 'http://localhost:3000');
  });

  test('requires an explicit environment and API URL', () {
    expect(
      () => AppConfig.parse(environment: '', apiBaseUrl: '', authOrigin: ''),
      throwsA(isA<ConfigurationException>()),
    );
    expect(
      () => AppConfig.parse(
        environment: 'development',
        apiBaseUrl: '',
        authOrigin: 'http://localhost:3000',
      ),
      throwsA(isA<ConfigurationException>()),
    );
  });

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
  });
}
