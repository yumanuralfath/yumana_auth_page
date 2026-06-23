class AuthResult {
  final bool success;
  final String? accessToken;
  final String? refreshToken;
  final String? errorMessage;

  const AuthResult({
    required this.success,
    this.accessToken,
    this.refreshToken,
    this.errorMessage,
  });

  /// Factory for a successful authentication result.
  factory AuthResult.success({
    required String accessToken,
    required String refreshToken,
  }) {
    return AuthResult(
      success: true,
      accessToken: accessToken,
      refreshToken: refreshToken,
    );
  }

  /// Factory for a failed authentication result.
  factory AuthResult.failure(String errorMessage) {
    return AuthResult(
      success: false,
      errorMessage: errorMessage,
    );
  }
}
