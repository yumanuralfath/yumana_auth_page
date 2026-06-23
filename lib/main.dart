import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'yumana_auth_page.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatefulWidget {
  const MainApp({super.key});

  @override
  State<MainApp> createState() => _MainAppState();
}

class _MainAppState extends State<MainApp> {
  ThemeMode _themeMode = ThemeMode.system;
  Locale? _locale;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      onGenerateTitle: (context) => AppLocalizations.of(context)!.appTitle,
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: Colors.greenAccent,
        brightness: Brightness.light,
      ),
      darkTheme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: Colors.green,
        brightness: Brightness.dark,
      ),
      themeMode: _themeMode,
      locale: _locale,
      localizationsDelegates: const [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: const [Locale('en'), Locale('id')],
      home: LoginScreen(
        themeMode: _themeMode,
        onThemeModeChanged: (mode) {
          setState(() {
            _themeMode = mode;
          });
        },
        locale: _locale,
        onLocaleChanged: (locale) {
          setState(() {
            _locale = locale;
          });
        },
        // Mock authentication login handler for previewing the package
        onLogin: (email, password) async {
          // Simulate dynamic API response delay
          await Future.delayed(const Duration(seconds: 1));
          if (email == 'user@example.com' && password == 'password123') {
            return AuthResult.success(
              accessToken: 'mock_access_token_xyz123',
              refreshToken: 'mock_refresh_token_abc789',
            );
          } else {
            return AuthResult.failure(
              'Kredensial salah / Invalid credentials. Use: user@example.com & password123',
            );
          }
        },
        onLoginSuccess: (accessToken, refreshToken) {
          debugPrint(
            'Login Success! Access Token: $accessToken, Refresh Token: $refreshToken',
          );
        },
        onRegister: (username, email, password) async {
          // Simulate dynamic API response delay
          await Future.delayed(const Duration(seconds: 1));
          final currentLocale = _locale ?? WidgetsBinding.instance.platformDispatcher.locale;
          if (currentLocale.languageCode == 'id') {
            return RegisterResult.success(
              message: 'Pendaftaran berhasil! Silakan periksa email Anda.',
            );
          } else {
            return RegisterResult.success(
              message: 'Registration successful! Please check your email.',
            );
          }
        },
        onRegisterSuccess: (message) {
          debugPrint('Register Success! Message: $message');
        },
        onForgotPassword: (email) async {
          // Simulate dynamic API response delay
          await Future.delayed(const Duration(seconds: 1));
          final currentLocale = _locale ?? WidgetsBinding.instance.platformDispatcher.locale;
          if (currentLocale.languageCode == 'id') {
            return ForgotPasswordResult.success(
              message: 'Tautan reset kata sandi telah dikirim! Silakan periksa email Anda.',
            );
          } else {
            return ForgotPasswordResult.success(
              message: 'Password reset link has been sent! Please check your email.',
            );
          }
        },
        onForgotPasswordSuccess: (message) {
          debugPrint('Forgot Password Success! Message: $message');
        },
      ),
    );
  }
}
