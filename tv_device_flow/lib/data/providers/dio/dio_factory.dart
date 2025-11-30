import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';

import 'api_constants.dart';

class DioFactory {
  DioFactory();

  Future<Dio> getDio() async {
    Dio dio = Dio();

    Map<String, String> headers = {
      HttpHeaders.accessControlAllowOriginHeader: '*',
      HttpHeaders.acceptHeader: ContentType.json.value,
      HttpHeaders.contentTypeHeader: ContentType.json.value,
      HttpHeaders.accessControlAllowHeadersHeader: 'Origin,Content-Type,Authorization,locale',
      HttpHeaders.accessControlAllowMethodsHeader: 'POST, OPTIONS, HEAD, GET, PUT, DELETE',
    };

    dio.options = BaseOptions(
        baseUrl: ApiConstants.baseUrl,
      headers: headers,
      receiveTimeout: const Duration(seconds: ApiConstants.receiveTimeout),
      connectTimeout: const Duration(seconds: ApiConstants.connectionTimeout),
      responseType: ResponseType.json,
      sendTimeout: const Duration(seconds: ApiConstants.connectionTimeout)
    );

    if (!kReleaseMode) {
      dio.interceptors.add(PrettyDioLogger(
        requestHeader: true,
        requestBody: true,
        responseHeader: true,
      ));
    }

    return dio;
  }
}
