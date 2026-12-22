import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';

import '../core/dio_client.dart';
import '../core/token_storage.dart';
import '../models/login_response.dart';
import '../models/profile_model.dart';
import '../utils/constant.dart';

class AuthService {
  final Dio _dio = DioClient.dio;

  Future<LoginResponse> login(String username, String password) async {
    try {
      final response = await _dio.post(
        Constant.loginEndpoint,
        data: {'username': username, 'password': password, 'expiresInMins': 30},
      );

      final loginResponse = LoginResponse.fromJson(response.data);

      await TokenStorage.save(loginResponse.token);
      debugPrint('TOKEN SAVED: ${loginResponse.token}');

      return loginResponse;
    } on DioException catch (e) {
      throw Exception(_readError(e));
    }
  }

  Future<ProfileModel> getProfile() async {
    try {
      // no token passed here: AuthInterceptor adds it automatically
      final response = await _dio.get(Constant.profileEndpoint);
      return ProfileModel.fromJson(response.data);
    } on DioException catch (e) {
      throw Exception(_readError(e));
    }
  }

  Future<void> logout() async {
    await TokenStorage.clear();
    debugPrint('TOKEN CLEARED');
  }

  String _readError(DioException e) {
    final data = e.response?.data;
    if (data is Map && data['message'] != null) {
      return data['message'].toString(); // e.g. "Invalid credentials"
    }
    if (e.type == DioExceptionType.connectionError) {
      return 'No internet connection.';
    }
    return e.message ?? 'Something went wrong.';
  }
}
