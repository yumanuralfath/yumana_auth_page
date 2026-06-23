class ForgotPasswordResult {
  final bool success;
  final String? message;
  final String? errorMessage;

  const ForgotPasswordResult({
    required this.success,
    this.message,
    this.errorMessage,
  });

  /// Factory for a successful forgot password request.
  factory ForgotPasswordResult.success({String? message}) {
    return ForgotPasswordResult(
      success: true,
      message: message,
    );
  }

  /// Factory for a failed forgot password request.
  factory ForgotPasswordResult.failure(String errorMessage) {
    return ForgotPasswordResult(
      success: false,
      errorMessage: errorMessage,
    );
  }
}
