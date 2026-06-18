import 'dart:async';
import 'dart:convert';
import 'dart:developer' as developer;

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../../core/service/cache/cache_service.dart';
import '../../../../../core/service/cache/secure_token_store.dart';
import '../../../../../core/service/network/backend_error.dart';
import '../../data/model/auth_user_model.dart';
import '../../data/model/login_model.dart';
import '../../domain/repository/auth_repository.dart';
import '../../domain/provider/auth_repository_provider.dart';

part 'part/auth_state.dart';
part 'part/providers.dart';

class AuthNotifier extends StateNotifier<AuthState> {
  final AuthRepository _authRepository;
  final CacheService _cacheService;
  final SecureTokenStore _secureTokenStore;

  AuthNotifier(this._authRepository, this._cacheService, this._secureTokenStore)
      : super(const AuthState());

  Future<bool> login(String email, String password) async {
    state = state.copyWith(isLoading: true, error: null);
    try {
      final response = await _authRepository.login(
        LoginModel(email: email, password: password).toJson(),
      );
      if (response == null) {
        state = state.copyWith(isLoading: false, error: 'Login failed');
        return false;
      }
      await _persistTokens(
        access: response.accessToken,
        refresh: response.refreshToken,
        user: response.user,
      );
      state = AuthState(isLoading: false, user: response.user);
      return true;
    } catch (e) {
      developer.log('login error: $e', name: 'AuthNotifier');
      state = state.copyWith(
        isLoading: false,
        error: BackendError.fromException(e).message,
      );
      return false;
    }
  }

  Future<bool> loginWithLoginModel(
    LoginModel model, {
    bool rememberMe = false,
  }) async {
    return login(model.email, model.password);
  }

  Future<bool> register(
    String email,
    String password,
    String displayName,
  ) async {
    state = state.copyWith(isLoading: true, error: null);
    try {
      final response = await _authRepository.register({
        'email': email,
        'password': password,
        'display_name': displayName,
      });
      if (response == null) {
        state = state.copyWith(isLoading: false, error: 'Register failed');
        return false;
      }
      await _persistTokens(
        access: response.accessToken,
        refresh: response.refreshToken,
        user: response.user,
      );
      state = AuthState(isLoading: false, user: response.user);
      return true;
    } catch (e) {
      developer.log('register error: $e', name: 'AuthNotifier');
      state = state.copyWith(
        isLoading: false,
        error: BackendError.fromException(e).message,
      );
      return false;
    }
  }

  Future<bool> loginWithGoogle(String idToken) async {
    state = state.copyWith(isLoading: true, error: null);
    try {
      final response = await _authRepository.loginWithGoogle(idToken);
      if (response == null) {
        state = state.copyWith(
          isLoading: false,
          error: 'Google sign-in failed',
        );
        return false;
      }
      await _persistTokens(
        access: response.accessToken,
        refresh: response.refreshToken,
        user: response.user,
      );
      state = AuthState(isLoading: false, user: response.user);
      return true;
    } catch (e) {
      developer.log('google login error: $e', name: 'AuthNotifier');
      state = state.copyWith(
        isLoading: false,
        error: BackendError.fromException(e).message,
      );
      return false;
    }
  }

  Future<void> logout() async {
    state = state.copyWith(isLoading: true);
    try {
      await _authRepository.logout();
    } catch (_) {}
    await _clearLocalAuth();
    state = const AuthState();
  }

  Future<void> restoreSession() async {
    final access = await _secureTokenStore.getAccessToken();
    if (access == null || access.isEmpty) {
      return;
    }
    try {
      final user = await _authRepository.fetchMe();
      if (user != null) {
        await _cacheService.save(CacheKey.userData, jsonEncode(user.toJson()));
        await _cacheService.save(CacheKey.userId, user.id);
        state = AuthState(user: user);
      }
    } catch (e) {
      developer.log('restoreSession error: $e', name: 'AuthNotifier');
    }
  }

  Future<bool> updateProfile(Map<String, dynamic> body) async {
    state = state.copyWith(isLoading: true, error: null);
    try {
      final updated = await _authRepository.updateMe(body);
      if (updated == null) {
        state = state.copyWith(
          isLoading: false,
          error: 'Update failed',
        );
        return false;
      }
      await _cacheService.save(CacheKey.userData, jsonEncode(updated.toJson()));
      await _cacheService.save(CacheKey.userId, updated.id);
      state = AuthState(isLoading: false, user: updated);
      return true;
    } catch (e) {
      developer.log('updateProfile error: $e', name: 'AuthNotifier');
      state = state.copyWith(
        isLoading: false,
        error: BackendError.fromException(e).message,
      );
      return false;
    }
  }

  Future<void> _persistTokens({
    required String access,
    String? refresh,
    AuthUserModel? user,
  }) async {
    await _secureTokenStore.setAccessToken(access);
    if (refresh != null && refresh.isNotEmpty) {
      await _secureTokenStore.setRefreshToken(refresh);
    }
    await _cacheService.save(CacheKey.isLoggedIn, true);
    if (user != null) {
      await _cacheService.save(CacheKey.userId, user.id);
      await _cacheService.save(CacheKey.userData, jsonEncode(user.toJson()));
      await _cacheService.save(CacheKey.role, user.role ?? 'user');
    }
  }

  Future<void> _clearLocalAuth() async {
    await _secureTokenStore.clear();
    await _cacheService.remove([
      CacheKey.userId,
      CacheKey.userData,
      CacheKey.isLoggedIn,
      CacheKey.role,
    ]);
  }
}
