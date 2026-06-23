import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

/// A simplified localization class that holds all translations in a single file
/// without relying on ARB code-generation.
class AppLocalizations {
  final Locale locale;

  AppLocalizations(this.locale);

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  static const List<Locale> supportedLocales = [
    Locale('en'),
    Locale('id'),
  ];

  static final Map<String, Map<String, String>> _localizedValues = {
    'en': {
      'appTitle': 'Yumana SSO',
      'welcomeBack': 'Welcome Back',
      'signInToContinue': 'Log in to your account to continue',
      'email': 'Email',
      'emailHint': 'name@example.com',
      'emailEmpty': 'Email cannot be empty',
      'emailInvalid': 'Enter a valid email address',
      'password': 'Password',
      'passwordHint': 'Enter your password',
      'passwordEmpty': 'Password cannot be empty',
      'passwordTooShort': 'Password must be at least 6 characters',
      'forgotPassword': 'Forgot Password?',
      'forgotPasswordNotImplemented': 'Forgot password feature is not implemented yet',
      'login': 'Login',
      'dontHaveAccount': "Don't have an account? ",
      'registerNow': 'Register now',
      'registerNotAvailable': 'Registration page is not available yet',
      'lightMode': 'Light Mode',
      'darkMode': 'Dark Mode',
      'loggingInWithEmail': 'Logging in with email: {email}',
      'registerTitle': 'Create New Account',
      'registerSubtitle': 'Complete the form to register your account',
      'username': 'Username',
      'usernameHint': 'Enter your username',
      'usernameEmpty': 'Username cannot be empty',
      'usernameTooShort': 'Username must be at least 3 characters',
      'register': 'Register',
      'alreadyHaveAccount': 'Already have an account? ',
      'loginNow': 'Login now',
      'registerSuccessDefault': 'Registration successful. Please check your email.',
      'forgotPasswordTitle': 'Forgot Password',
      'forgotPasswordSubtitle': 'Enter your email to receive a password reset link',
      'sendResetLink': 'Send Reset Link',
      'backToLogin': 'Back to Login',
      'resetLinkSentDefault': 'Password reset link has been sent to your email. Please check your email.',
      'confirmPassword': 'Confirm Password',
      'confirmPasswordHint': 'Re-enter your password',
      'confirmPasswordEmpty': 'Confirm Password cannot be empty',
      'passwordsDoNotMatch': 'Passwords do not match',
    },
    'id': {
      'appTitle': 'Yumana SSO',
      'welcomeBack': 'Selamat Datang Kembali',
      'signInToContinue': 'Masuk ke akun Anda untuk melanjutkan',
      'email': 'Email',
      'emailHint': 'nama@example.com',
      'emailEmpty': 'Email tidak boleh kosong',
      'emailInvalid': 'Masukkan alamat email yang valid',
      'password': 'Password',
      'passwordHint': 'Masukkan password Anda',
      'passwordEmpty': 'Password tidak boleh kosong',
      'passwordTooShort': 'Password minimal harus 6 karakter',
      'forgotPassword': 'Lupa Password?',
      'forgotPasswordNotImplemented': 'Fitur Lupa Password belum diimplementasikan',
      'login': 'Masuk',
      'dontHaveAccount': 'Belum punya akun? ',
      'registerNow': 'Daftar sekarang',
      'registerNotAvailable': 'Halaman Daftar belum tersedia',
      'lightMode': 'Mode Terang',
      'darkMode': 'Mode Gelap',
      'loggingInWithEmail': 'Mencoba masuk dengan email: {email}',
      'registerTitle': 'Buat Akun Baru',
      'registerSubtitle': 'Lengkapi form untuk mendaftar akun',
      'username': 'Username',
      'usernameHint': 'Masukkan username Anda',
      'usernameEmpty': 'Username tidak boleh kosong',
      'usernameTooShort': 'Username minimal harus 3 karakter',
      'register': 'Daftar',
      'alreadyHaveAccount': 'Sudah punya akun? ',
      'loginNow': 'Masuk sekarang',
      'registerSuccessDefault': 'Pendaftaran berhasil. Silakan periksa email Anda.',
      'forgotPasswordTitle': 'Lupa Password',
      'forgotPasswordSubtitle': 'Masukkan email Anda untuk menerima tautan reset password',
      'sendResetLink': 'Kirim Link Reset',
      'backToLogin': 'Kembali ke Halaman Masuk',
      'resetLinkSentDefault': 'Tautan reset password telah dikirim ke email Anda. Silakan periksa email Anda.',
      'confirmPassword': 'Konfirmasi Password',
      'confirmPasswordHint': 'Masukkan ulang password Anda',
      'confirmPasswordEmpty': 'Konfirmasi Password tidak boleh kosong',
      'passwordsDoNotMatch': 'Password tidak cocok',
    },
  };

  String _getValue(String key) {
    final values = _localizedValues[locale.languageCode] ?? _localizedValues['en']!;
    return values[key] ?? '';
  }

  String get appTitle => _getValue('appTitle');
  String get welcomeBack => _getValue('welcomeBack');
  String get signInToContinue => _getValue('signInToContinue');
  String get email => _getValue('email');
  String get emailHint => _getValue('emailHint');
  String get emailEmpty => _getValue('emailEmpty');
  String get emailInvalid => _getValue('emailInvalid');
  String get password => _getValue('password');
  String get passwordHint => _getValue('passwordHint');
  String get passwordEmpty => _getValue('passwordEmpty');
  String get passwordTooShort => _getValue('passwordTooShort');
  String get forgotPassword => _getValue('forgotPassword');
  String get forgotPasswordNotImplemented => _getValue('forgotPasswordNotImplemented');
  String get login => _getValue('login');
  String get dontHaveAccount => _getValue('dontHaveAccount');
  String get registerNow => _getValue('registerNow');
  String get registerNotAvailable => _getValue('registerNotAvailable');
  String get lightMode => _getValue('lightMode');
  String get darkMode => _getValue('darkMode');
  String get registerTitle => _getValue('registerTitle');
  String get registerSubtitle => _getValue('registerSubtitle');
  String get username => _getValue('username');
  String get usernameHint => _getValue('usernameHint');
  String get usernameEmpty => _getValue('usernameEmpty');
  String get usernameTooShort => _getValue('usernameTooShort');
  String get register => _getValue('register');
  String get alreadyHaveAccount => _getValue('alreadyHaveAccount');
  String get loginNow => _getValue('loginNow');
  String get registerSuccessDefault => _getValue('registerSuccessDefault');
  String get forgotPasswordTitle => _getValue('forgotPasswordTitle');
  String get forgotPasswordSubtitle => _getValue('forgotPasswordSubtitle');
  String get sendResetLink => _getValue('sendResetLink');
  String get backToLogin => _getValue('backToLogin');
  String get resetLinkSentDefault => _getValue('resetLinkSentDefault');
  String get confirmPassword => _getValue('confirmPassword');
  String get confirmPasswordHint => _getValue('confirmPasswordHint');
  String get confirmPasswordEmpty => _getValue('confirmPasswordEmpty');
  String get passwordsDoNotMatch => _getValue('passwordsDoNotMatch');

  String loggingInWithEmail(String email) {
    return _getValue('loggingInWithEmail').replaceAll('{email}', email);
  }
}

class _AppLocalizationsDelegate extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  bool isSupported(Locale locale) => ['en', 'id'].contains(locale.languageCode);

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(AppLocalizations(locale));
  }

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}
