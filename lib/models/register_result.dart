class RegisterResult {
  final bool success;
  final String? message;
  final String? errorMessage;

  const RegisterResult({
    required this.success,
    this.message,
    this.errorMessage,
  });

  /// Factory for a successful registration result.
  factory RegisterResult.success({String? message}) {
    return RegisterResult(
      success: true,
      message: message,
    );
  }

  /// Factory for a failed registration result.
  factory RegisterResult.failure(String errorMessage) {
    return RegisterResult(
      success: false,
      errorMessage: errorMessage,
    );
  }
}
