import '../../data/model/auth_user_model.dart';

abstract class AuthRepository {
  Future<AuthTokenResponse?> login(Map<String, dynamic> request);
  Future<AuthTokenResponse?> register(Map<String, dynamic> request);
  Future<AuthTokenResponse?> loginWithGoogle(String idToken);
  Future<AuthTokenResponse?> refreshToken(String refreshToken);
  Future<AuthUserModel?> fetchMe();
  Future<AuthUserModel?> updateMe(Map<String, dynamic> body);
  Future<bool> logout();
  Future<Map<String, dynamic>?> forgotPassword(
    Map<String, dynamic> request,
  );
  Future<Map<String, dynamic>?> resetPassword(
    Map<String, dynamic> request,
  );
}
