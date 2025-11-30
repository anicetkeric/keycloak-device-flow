import 'package:dio/dio.dart';

import 'api_constants.dart';

class ApiService {
  final Dio _dio;

  ApiService(this._dio);

  Future<Response> get(
      {required String endPoint,
      dynamic data,
      dynamic params,
      bool tokenRequired = true}) async {

    var response = await _dio.get('${ApiConstants.baseUrl}$endPoint',
        data: data, queryParameters: params);
    return response;
  }

  Future<Response> post(
      {required String endPoint, dynamic data, dynamic params,
        bool tokenRequired = true}) async {

    var response = await _dio.post('${ApiConstants.baseUrl}$endPoint',
        data: data, queryParameters: params);
    return response;
  }

  Future<Response> put({required String endPoint,
    bool tokenRequired = true}) async {

    var response = await _dio.put('${ApiConstants.baseUrl}$endPoint');
    return response;
  }

  Future<Response> delete({required String endPoint,
    bool tokenRequired = true}) async {

    var response = await _dio.delete('${ApiConstants.baseUrl}$endPoint');
    return response;
  }
}
