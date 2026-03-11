import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';

import 'package:news_app/news_app.dart';

class DioConfig {
  Dio getDio({bool tokenInterceptor = false}) {
    final Dio dio = Dio();
    dio.options.baseUrl = ApiConstants.baseUrl;
    dio.options.followRedirects = false;
    dio.options.receiveTimeout = const Duration(milliseconds: 30000);
    dio.options.connectTimeout = const Duration(milliseconds: 30000);
    dio.options.contentType = 'application/json';

    if (kDebugMode) {
      dio.interceptors.add(
        LogInterceptor(
          request: true,
          requestBody: true,
          requestHeader: true,
          responseBody: true,
          responseHeader: true,
          logPrint: (log) {
            setLogFunction("$log");
          },
        ),
      );
    }

    return dio;
  }
}
