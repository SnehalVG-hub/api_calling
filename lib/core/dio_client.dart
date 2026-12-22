import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';

import '../utils/constant.dart';
import 'auth_interceptor.dart';

class DioClient {
  DioClient._();

  static final Dio dio =
      Dio(
          BaseOptions(
            baseUrl: Constant.baseUrl,
            connectTimeout: const Duration(seconds: 10),
            receiveTimeout: const Duration(seconds: 10),
            headers: {'Content-Type': 'application/json'},
          ),
        )
        ..interceptors.addAll([
          AuthInterceptor(), // first: adds the token
          if (kDebugMode)
            LogInterceptor(
              requestHeader: true,
              requestBody: true,
              responseBody: true,
            ), // last: logs the final request
        ]);
}
