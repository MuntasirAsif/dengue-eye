import 'package:dengue_eye/core/service/cache/cache_service.dart';
import 'package:dengue_eye/core/service/cache/secure_token_store.dart';
import 'package:dengue_eye/core/static/theme/theme.dart';
import 'package:dengue_eye/src/feature/authentication/data/model/auth_user_model.dart';
import 'package:dengue_eye/src/feature/authentication/domain/provider/auth_repository_provider.dart';
import 'package:dengue_eye/src/feature/authentication/domain/repository/auth_repository.dart';
import 'package:dengue_eye/src/feature/authentication/presentation/view/forgot_password/forgot_password_screen.dart';
import 'package:dengue_eye/src/feature/authentication/presentation/view/login/login_screen.dart';
import 'package:dengue_eye/src/feature/authentication/presentation/view/register/register_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  group('LoginScreen', () {
    setUp(() async {
      SharedPreferences.setMockInitialValues({});
    });

    testWidgets('renders the email + password form', (tester) async {
      final prefs = await SharedPreferences.getInstance();

      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            sharedPreferencesProvider.overrideWithValue(prefs),
            authRepositoryProvider.overrideWithValue(_FakeAuthRepository()),
            secureTokenStoreProvider.overrideWithValue(
              _FakeSecureTokenStore(),
            ),
          ],
          child: ScreenUtilInit(
            designSize: const Size(375, 812),
            builder: (context, _) {
              return MaterialApp(
                theme: context.lightTheme,
                darkTheme: context.darkTheme,
                themeMode: ThemeMode.dark,
                home: const LoginScreen(),
              );
            },
          ),
        ),
      );

      await tester.pumpAndSettle();

      expect(find.text('Sign in'), findsAtLeastNWidgets(1));
      expect(find.text('Email'), findsOneWidget);
      expect(find.text('Password'), findsOneWidget);
      expect(find.text('Continue with Google'), findsOneWidget);
      expect(find.text('Remember me'), findsOneWidget);
      expect(find.text('Forgot password?'), findsOneWidget);
    });
  });

  group('ForgotPasswordScreen', () {
    setUp(() {
      SharedPreferences.setMockInitialValues({});
    });

    testWidgets('renders the email + send-reset form', (tester) async {
      final prefs = await SharedPreferences.getInstance();

      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            sharedPreferencesProvider.overrideWithValue(prefs),
            authRepositoryProvider.overrideWithValue(_FakeAuthRepository()),
            secureTokenStoreProvider.overrideWithValue(
              _FakeSecureTokenStore(),
            ),
          ],
          child: ScreenUtilInit(
            designSize: const Size(375, 812),
            builder: (context, _) => MaterialApp(
              theme: context.lightTheme,
              darkTheme: context.darkTheme,
              themeMode: ThemeMode.dark,
              home: const ForgotPasswordScreen(),
            ),
          ),
        ),
      );

      await tester.pumpAndSettle();

      expect(find.text('Forgot Password'), findsOneWidget);
      expect(
        find.text("Forgot your password? We'll help you reset it."),
        findsOneWidget,
      );
      expect(find.text('Email'), findsOneWidget);
      expect(find.text('Send reset link'), findsOneWidget);
      expect(find.textContaining('Remembered your password?'), findsOneWidget);
      expect(find.text('Sign in'), findsOneWidget);
    });
  });

  group('RegisterScreen', () {
    setUp(() {
      SharedPreferences.setMockInitialValues({});
    });

    testWidgets('renders the sign-up form with all four fields', (
      tester,
    ) async {
      final prefs = await SharedPreferences.getInstance();

      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            sharedPreferencesProvider.overrideWithValue(prefs),
            authRepositoryProvider.overrideWithValue(_FakeAuthRepository()),
            secureTokenStoreProvider.overrideWithValue(
              _FakeSecureTokenStore(),
            ),
          ],
          child: ScreenUtilInit(
            designSize: const Size(375, 812),
            builder: (context, _) => MaterialApp(
              theme: context.lightTheme,
              darkTheme: context.darkTheme,
              themeMode: ThemeMode.dark,
              home: const RegisterScreen(),
            ),
          ),
        ),
      );

      await tester.pumpAndSettle();

      expect(find.text('Display name'), findsOneWidget);
      expect(find.text('Email'), findsOneWidget);
      expect(find.text('Password'), findsOneWidget);
      expect(find.text('Confirm password'), findsOneWidget);
      expect(find.text('Create account'), findsAtLeastNWidgets(1));
      expect(find.textContaining('Already have an account?'), findsOneWidget);
    });
  });
}

class _FakeAuthRepository implements AuthRepository {
  @override
  Future<AuthTokenResponse?> login(Map<String, dynamic> request) async =>
      null;

  @override
  Future<AuthTokenResponse?> register(Map<String, dynamic> request) async =>
      null;

  @override
  Future<AuthTokenResponse?> loginWithGoogle(String idToken) async => null;

  @override
  Future<AuthTokenResponse?> refreshToken(String refreshToken) async => null;

  @override
  Future<AuthUserModel?> fetchMe() async => null;

  @override
  Future<AuthUserModel?> updateMe(Map<String, dynamic> body) async => null;

  @override
  Future<bool> logout() async => true;

  @override
  Future<Map<String, dynamic>?> forgotPassword(
    Map<String, dynamic> request,
  ) async => null;

  @override
  Future<Map<String, dynamic>?> resetPassword(
    Map<String, dynamic> request,
  ) async => null;
}

class _FakeSecureTokenStore extends SecureTokenStore {
  _FakeSecureTokenStore() : super(const FlutterSecureStorage());

  @override
  Future<String?> getAccessToken() async => null;

  @override
  Future<String?> getRefreshToken() async => null;

  @override
  Future<void> setAccessToken(String value) async {}

  @override
  Future<void> setRefreshToken(String value) async {}

  @override
  Future<void> clear() async {}
}
