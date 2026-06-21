// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Indonesian (`id`).
class AppLocalizationsId extends AppLocalizations {
  AppLocalizationsId([String locale = 'id']) : super(locale);

  @override
  String get appTitle => 'Yumana SSO';

  @override
  String get welcomeBack => 'Selamat Datang Kembali';

  @override
  String get signInToContinue => 'Masuk ke akun Anda untuk melanjutkan';

  @override
  String get email => 'Email';

  @override
  String get emailHint => 'nama@example.com';

  @override
  String get emailEmpty => 'Email tidak boleh kosong';

  @override
  String get emailInvalid => 'Masukkan alamat email yang valid';

  @override
  String get password => 'Password';

  @override
  String get passwordHint => 'Masukkan password Anda';

  @override
  String get passwordEmpty => 'Password tidak boleh kosong';

  @override
  String get passwordTooShort => 'Password minimal harus 6 karakter';

  @override
  String get forgotPassword => 'Lupa Password?';

  @override
  String get forgotPasswordNotImplemented =>
      'Fitur Lupa Password belum diimplementasikan';

  @override
  String get login => 'Masuk';

  @override
  String get dontHaveAccount => 'Belum punya akun? ';

  @override
  String get registerNow => 'Daftar sekarang';

  @override
  String get registerNotAvailable => 'Halaman Daftar belum tersedia';

  @override
  String get lightMode => 'Mode Terang';

  @override
  String get darkMode => 'Mode Gelap';

  @override
  String loggingInWithEmail(String email) {
    return 'Mencoba masuk dengan email: $email';
  }
}
