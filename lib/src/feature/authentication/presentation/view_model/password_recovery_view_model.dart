import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../../core/service/network/backend_error.dart';
import '../../domain/provider/auth_repository_provider.dart';
import '../../domain/repository/auth_repository.dart';

class PasswordRecoveryState {
  final bool isLoading;
  final String? error;
  final bool didSucceed;

  const PasswordRecoveryState({
    this.isLoading = false,
    this.error,
    this.didSucceed = false,
  });

  PasswordRecoveryState copyWith({
    bool? isLoading,
    String? error,
    bool? didSucceed,
    bool clearError = false,
    bool clearSuccess = false,
  }) {
    return PasswordRecoveryState(
      isLoading: isLoading ?? this.isLoading,
      error: clearError ? null : (error ?? this.error),
      didSucceed: clearSuccess ? false : (didSucceed ?? this.didSucceed),
    );
  }
}

class PasswordRecoveryNotifier extends StateNotifier<PasswordRecoveryState> {
  final AuthRepository _authRepository;

  PasswordRecoveryNotifier(this._authRepository)
      : super(const PasswordRecoveryState());

  Future<bool> requestReset(String email) async {
    state = state.copyWith(
      isLoading: true,
      clearError: true,
      clearSuccess: true,
    );
    try {
      final response = await _authRepository.forgotPassword({'email': email});
      if (response == null) {
        state = state.copyWith(
          isLoading: false,
          error: 'Could not reach the server. Please try again.',
        );
        return false;
      }
      state = state.copyWith(isLoading: false, didSucceed: true);
      return true;
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        error: BackendError.fromException(e).message,
      );
      return false;
    }
  }

  Future<bool> submitReset({
    required String token,
    required String newPassword,
  }) async {
    state = state.copyWith(
      isLoading: true,
      clearError: true,
      clearSuccess: true,
    );
    try {
      final response = await _authRepository.resetPassword({
        'token': token,
        'new_password': newPassword,
      });
      if (response == null) {
        state = state.copyWith(
          isLoading: false,
          error: 'Reset link is invalid or has expired.',
        );
        return false;
      }
      state = state.copyWith(isLoading: false, didSucceed: true);
      return true;
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        error: BackendError.fromException(e).message,
      );
      return false;
    }
  }

  void reset() {
    state = const PasswordRecoveryState();
  }
}

final passwordRecoveryProvider =
    StateNotifierProvider<PasswordRecoveryNotifier, PasswordRecoveryState>((
  ref,
) {
  final repo = ref.watch(authRepositoryProvider);
  return PasswordRecoveryNotifier(repo);
});
