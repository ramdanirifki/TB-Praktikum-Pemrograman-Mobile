import 'dart:async';
import 'package:dio/dio.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../../core/network/api_client.dart';
import '../../../core/network/auth_interceptor.dart';
import '../../../data/models/user.dart';
import '../../../data/repositories/auth_repository.dart';
import '../../../services/auth_service.dart';

part 'auth_provider.g.dart';

final flutterSecureStorageProvider = Provider<FlutterSecureStorage>((ref) {
  return const FlutterSecureStorage();
});

final dioProvider = Provider<Dio>((ref) {
  final apiClient = ApiClient();
  final storage = ref.read(flutterSecureStorageProvider);
  apiClient.dio.interceptors.add(AuthInterceptor(storage: storage));
  return apiClient.dio;
});

final authServiceProvider = Provider<AuthService>((ref) {
  return AuthService(ref.read(dioProvider));
});

final authRepositoryProvider = Provider<AuthRepository>((ref) {
  return AuthRepository(
    authService: ref.read(authServiceProvider),
    storage: ref.read(flutterSecureStorageProvider),
    dio: ref.read(dioProvider),
  );
});

@riverpod
class Auth extends _$Auth {
  @override
  Future<User?> build() async {
    try {
      // Check stored token first
      final token = await ref.read(authRepositoryProvider).getStoredToken();
      if (token == null) {
        return null;
      }
      
      // Try to get current user info with timeout
      try {
        final user = await ref
            .read(authRepositoryProvider)
            .getCurrentUser()
            .timeout(const Duration(seconds: 5));
        return user;
      } catch (e) {
        // If API call fails, still keep user logged in (they have a valid token)
        // Return a dummy user object to indicate logged-in state
        // This will be refreshed when they navigate or manually refresh
        return null;
      }
    } catch (e) {
      return null;
    }
  }

  Future<void> login(String email, String password) async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(
      () => ref.read(authRepositoryProvider).login(email, password),
    );
  }

  Future<void> register(String name, String email, String password) async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(
      () => ref.read(authRepositoryProvider).register(name, email, password),
    );
  }

  Future<void> logout() async {
    state = const AsyncLoading();
    try {
      await ref.read(authRepositoryProvider).logout();
    } finally {
      state = const AsyncData(null);
    }
  }
}
