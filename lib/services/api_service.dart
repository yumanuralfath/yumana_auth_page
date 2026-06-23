import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/auth_result.dart';
import '../models/register_result.dart';
import '../models/forgot_password_result.dart';

/// Helper service to perform authentication requests to a REST API.
class ApiService {
  /// Sends a POST request to [apiUrl] with [email] and [password].
  ///
  /// The request body is encoded as JSON: `{"email": email, "password": password}`.
  /// Expects a JSON response containing `accessToken` (or `access_token`) and
  /// `refreshToken` (or `refresh_token`).
  static Future<AuthResult> loginWithApi({
    required String apiUrl,
    required String email,
    required String password,
    Map<String, String>? headers,
  }) async {
    try {
      final uri = Uri.parse(apiUrl);
      final response = await http.post(
        uri,
        headers: headers ?? {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
        body: jsonEncode({
          'email': email,
          'password': password,
        }),
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        final data = jsonDecode(response.body);
        if (data is Map<String, dynamic>) {
          final accessToken = data['accessToken'] ?? data['access_token'];
          final refreshToken = data['refreshToken'] ?? data['refresh_token'];

          if (accessToken != null && refreshToken != null) {
            return AuthResult.success(
              accessToken: accessToken.toString(),
              refreshToken: refreshToken.toString(),
            );
          } else {
            return AuthResult.failure(
              'Tokens not found in API response. Expected keys: accessToken/access_token and refreshToken/refresh_token',
            );
          }
        } else {
          return AuthResult.failure('Invalid JSON response format from server');
        }
      } else {
        try {
          final data = jsonDecode(response.body);
          final errorMsg = data['message'] ?? data['error'] ?? 'Authentication failed';
          return AuthResult.failure(errorMsg.toString());
        } catch (_) {
          return AuthResult.failure(
            'Server error (Status ${response.statusCode}): ${response.reasonPhrase}',
          );
        }
      }
    } catch (e) {
      return AuthResult.failure('Connection error: $e');
    }
  }

  /// Sends a POST request to [apiUrl] to register a new user.
  ///
  /// The request body is encoded as JSON: `{"username": username, "email": email, "password": password}`.
  static Future<RegisterResult> registerWithApi({
    required String apiUrl,
    required String username,
    required String email,
    required String password,
    Map<String, String>? headers,
  }) async {
    try {
      final uri = Uri.parse(apiUrl);
      final response = await http.post(
        uri,
        headers: headers ?? {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
        body: jsonEncode({
          'username': username,
          'email': email,
          'password': password,
        }),
      );

      final data = jsonDecode(response.body);
      if (response.statusCode == 200 || response.statusCode == 201) {
        String? message;
        if (data is Map<String, dynamic>) {
          message = data['message']?.toString();
        }
        return RegisterResult.success(message: message);
      } else {
        String errorMsg = 'Registration failed';
        if (data is Map<String, dynamic>) {
          errorMsg = data['message'] ?? data['error'] ?? errorMsg;
        }
        return RegisterResult.failure(errorMsg);
      }
    } catch (e) {
      return RegisterResult.failure('Connection error: $e');
    }
  }

  /// Sends a POST request to [apiUrl] to trigger a forgot password action.
  ///
  /// The request body is encoded as JSON: `{"email": email}`.
  static Future<ForgotPasswordResult> forgotPasswordWithApi({
    required String apiUrl,
    required String email,
    Map<String, String>? headers,
  }) async {
    try {
      final uri = Uri.parse(apiUrl);
      final response = await http.post(
        uri,
        headers: headers ?? {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
        body: jsonEncode({
          'email': email,
        }),
      );

      final data = jsonDecode(response.body);
      if (response.statusCode == 200 || response.statusCode == 201) {
        String? message;
        if (data is Map<String, dynamic>) {
          message = data['message']?.toString();
        }
        return ForgotPasswordResult.success(message: message);
      } else {
        String errorMsg = 'Password reset request failed';
        if (data is Map<String, dynamic>) {
          errorMsg = data['message'] ?? data['error'] ?? errorMsg;
        }
        return ForgotPasswordResult.failure(errorMsg);
      }
    } catch (e) {
      return ForgotPasswordResult.failure('Connection error: $e');
    }
  }
}
