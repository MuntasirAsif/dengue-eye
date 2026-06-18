import 'dart:developer' as developer;

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_sign_in/google_sign_in.dart';

class GoogleAuthService {
  GoogleAuthService();

  static const _androidClientId = String.fromEnvironment(
    'GOOGLE_ANDROID_CLIENT_ID',
  );
  static const _serverClientId = String.fromEnvironment(
    'GOOGLE_SERVER_CLIENT_ID',
  );

  Future<GoogleSignInAccount?> signIn() async {
    final signIn = GoogleSignIn(
      clientId: _androidClientId.isNotEmpty ? _androidClientId : null,
      serverClientId: _serverClientId.isNotEmpty ? _serverClientId : null,
    );
    try {
      return await signIn.signIn();
    } catch (e, st) {
      developer.log('Google sign-in failed: $e',
          name: 'GoogleAuthService', error: e, stackTrace: st);
      return null;
    }
  }

  Future<String?> getIdToken() async {
    final account = await signIn();
    if (account == null) return null;
    final auth = await account.authentication;
    final idToken = auth.idToken;
    if (idToken == null) {
      developer.log('Google sign-in returned no idToken',
          name: 'GoogleAuthService');
    }
    return idToken;
  }
}

final googleAuthServiceProvider = Provider<GoogleAuthService>((ref) {
  return GoogleAuthService();
});
