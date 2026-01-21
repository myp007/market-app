import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:nexus_market_app/core/constants/api_endpoints.dart';
import 'package:nexus_market_app/core/network/api_client.dart';
import 'package:nexus_market_app/core/network/token_storage.dart';
import 'package:nexus_market_app/features/auth/domain/models/user.dart';

final authRepositoryProvider = Provider<AuthRepository>((ref) {
  return AuthRepository(
    dio: ref.watch(apiClientProvider),
    tokenStorage: ref.watch(tokenStorageProvider),
  );
});

class AuthRepository {
  final Dio dio;
  final TokenStorage tokenStorage;

  AuthRepository({required this.dio, required this.tokenStorage});

  Future<User> login(String identifier, String password) async {
    try {
      final isEmail = identifier.contains('@');
      final response = await dio.post(ApiEndpoints.login, data: {
        'username': !isEmail ? identifier : null,
        'email': isEmail ? identifier : null,
        'password': password,
      });

      final data = response.data;
      if (data['success'] == true) {
        final token = data['data']['token'];
        if (token != null) {
          await tokenStorage.saveToken(token);
        }
        return User.fromJson(data['data']);
      } else {
        throw Exception(data['message'] ?? 'Login failed');
      }
    } catch (e) {
      throw Exception(e.toString());
    }
  }

  Future<User> register(String username, String? email, String password) async {
    try {
      final response = await dio.post(ApiEndpoints.register, data: {
        'username': username,
        'email': email,
        'password': password,
      });

      final data = response.data;
      if (data['success'] == true) {
        final token = data['data']['token'];
         if (token != null) {
          await tokenStorage.saveToken(token);
        }
        return User.fromJson(data['data']);
      } else {
        throw Exception(data['message'] ?? 'Register failed');
      }
    } catch (e) {
      throw Exception(e.toString());
    }
  }
  
  Future<User?> getUserInfo() async {
    try {
      final token = await tokenStorage.getToken();
      if (token == null) return null;

      final response = await dio.get(ApiEndpoints.userInfo);
      final data = response.data;
      
      if (data['success'] == true) {
        return User.fromJson(data['data']);
      }
      return null;
    } catch (e) {
      print('Get user info failed: $e');
      return null;
    }
  }

  Future<void> logout() async {
    try {
      await dio.post(ApiEndpoints.logout);
    } catch (e) {
      // Ignore logout errors
    } finally {
      await tokenStorage.clearToken();
    }
  }
}
