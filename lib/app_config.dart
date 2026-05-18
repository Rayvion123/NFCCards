import 'enums/app_environment.dart';

class AppConfig {
  static AppEnvironment environment = AppEnvironment.dev;

  static String webAppUrl = 'https://nfc-project-5d6d1.web.app/';
  static String contentType = 'Content-Type';
  static String applicationJson = 'application/json';
  static String authorization = 'Authorization';
  static String bearer = 'Bearer ';

  static String get baseUrl {
    switch (environment) {
      case AppEnvironment.prod:
        return '';
      case AppEnvironment.dev:
        return '';
    }
  }
}
