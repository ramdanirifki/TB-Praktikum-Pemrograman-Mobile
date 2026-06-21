// ignore_for_file: prefer_initializing_formals

import 'package:dio/dio.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import '../../core/network/api_exceptions.dart';
import '../../services/auth_service.dart';
import '../models/auth_request.dart';
import '../models/user.dart';

class AuthRepository {
  final AuthService _authService;
  final FlutterSecureStorage _storage;
  final Dio _dio;

  static const _accessTokenKey = 'access_token';

  AuthRepository({
    required AuthService authService,
    required FlutterSecureStorage storage,
    required Dio dio,
  })  : _authService = authService,
        _storage = storage,
        _dio = dio;

  Future<String?> getStoredToken() async {
    return await _storage.read(key: _accessTokenKey);
  }

  Future<User> login(String email, String password) async {
    try {
      final response = await _authService.login(
        LoginRequest(email: email, password: password),
      );
      await _storage.write(
        key: _accessTokenKey,
        value: response.data.accessToken,
      );
      return response.data.user;
    } on DioException catch (e) {
      throw mapDioError(e);
    }
  }

  Future<User> register(
    String name,
    String email,
    String password,
  ) async {
    try {
      final response = await _authService.register(
        RegisterRequest(name: name, email: email, password: password),
      );
      await _storage.write(
        key: _accessTokenKey,
        value: response.data.accessToken,
      );
      return response.data.user;
    } on DioException catch (e) {
      throw mapDioError(e);
    }
  }

  Future<void> logout() async {
    try {
      await _authService.logout();
    } on DioException {
      // Ignore logout failures on server side
    } finally {
      await _storage.delete(key: _accessTokenKey);
    }
  }

  Future<User?> getCurrentUser() async {
    try {
      final response = await _dio.get('/api/v1/me');
      return User.fromJson(response.data['data']);
    } on DioException {
      return null;
    }
  }
}
