import 'package:flutter_test/flutter_test.dart';
import 'package:yumana_auth_page/models/register_result.dart';
import 'package:yumana_auth_page/models/forgot_password_result.dart';

void main() {
  group('RegisterResult Tests', () {
    test('success factory sets success to true and carries message', () {
      final result = RegisterResult.success(message: 'Silakan periksa email Anda');
      expect(result.success, isTrue);
      expect(result.message, equals('Silakan periksa email Anda'));
      expect(result.errorMessage, isNull);
    });

    test('failure factory sets success to false and carries error message', () {
      final result = RegisterResult.failure('Koneksi terputus');
      expect(result.success, isFalse);
      expect(result.errorMessage, equals('Koneksi terputus'));
      expect(result.message, isNull);
    });
  });

  group('ForgotPasswordResult Tests', () {
    test('success factory sets success to true and carries message', () {
      final result = ForgotPasswordResult.success(message: 'Tautan reset terkirim');
      expect(result.success, isTrue);
      expect(result.message, equals('Tautan reset terkirim'));
      expect(result.errorMessage, isNull);
    });

    test('failure factory sets success to false and carries error message', () {
      final result = ForgotPasswordResult.failure('Email tidak terdaftar');
      expect(result.success, isFalse);
      expect(result.errorMessage, equals('Email tidak terdaftar'));
      expect(result.message, isNull);
    });
  });
}
