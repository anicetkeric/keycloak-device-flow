class ApiConstants {
  ApiConstants._();

  static const String baseUrl = "http://192.168.1.137:8081";

  static const int receiveTimeout = 20;
  static const int connectionTimeout = 20;
  static const int apiTimeOut = 20;
  static const String headerInterceptorKey = "requiresToken";
  static const String applicationJson = "application/json";


  // ENDPOINTS
  static const String users = '/users';
  static const String accountApiBaseUrl = "/v1/account";
  static const String success = "success";


}