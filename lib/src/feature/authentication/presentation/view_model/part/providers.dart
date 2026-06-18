part of '../login_view_model.dart';

final authNotifierProvider =
    StateNotifierProvider<AuthNotifier, AuthState>((ref) {
  final authRepository = ref.watch(authRepositoryProvider);
  final cacheService = ref.watch(cacheServiceProvider);
  final secureTokenStore = ref.watch(secureTokenStoreProvider);
  return AuthNotifier(authRepository, cacheService, secureTokenStore);
});

// Async-style shim used by legacy login form code that expects an
// AsyncValue<AuthUserModel?>-shaped provider with .login(LoginModel).
final loginViewModelProvider =
    StateNotifierProvider<AuthNotifier, AuthState>((ref) {
  return ref.watch(authNotifierProvider.notifier);
});

// UI State Providers for Login Form
final loginObscurePasswordProvider = StateProvider.autoDispose<bool>(
  (ref) => true,
);
final loginRememberMeProvider = StateProvider.autoDispose<bool>(
  (ref) => false,
);
