import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';

import 'token_storage.dart';

class AuthInterceptor extends Interceptor {
  @override
  Future<void> onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    final token = await TokenStorage.read();

    if (token != null) {
      options.headers['Authorization'] = 'Bearer $token';
      debugPrint('INTERCEPTOR: token attached to ${options.path}');
    } else {
      debugPrint('INTERCEPTOR: no token found for ${options.path}');
    }

    handler.next(options);
  }
}
