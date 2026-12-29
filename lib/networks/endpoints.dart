// ignore_for_file: constant_identifier_names

// const String url = String.fromEnvironment("BASE_URL");

const String url = "https://jobs-task-api.bornocode.com/api/v1";

final class NetworkConstants {
  NetworkConstants._();
  static const ACCEPT = "Accept";
  static const APP_KEY = "App-Key";
  static const ACCEPT_LANGUAGE = "Accept-Language";
  static const ACCEPT_LANGUAGE_VALUE = "pt";
  static const APP_KEY_VALUE = String.fromEnvironment("APP_KEY_VALUE");
  static const ACCEPT_TYPE = "application/json";
  static const AUTHORIZATION = "Authorization";
  static const CONTENT_TYPE = "content-Type";
}

final class Endpoints {
  Endpoints._();
  //backend_url
  static String login() => "/auth/login";
    static String logout() => "/auth/logout";

  static String register() => "/auth/register";
  static String forgotEmail() => "/auth/forgot-password";

  static String courses() => "/courses";
  static String coursesDetails(String id) => "/courses/$id";
  //Dashboard
  static String dashboard() => "/dashboard";

  static String profile() => "/me";
}
