class LoginResult {
  final bool isSuccess;
  final String? errorMessage;

  // OTP Generation fields
  final String? message;
  final String? otp;
  final String? userId;

  // OTP Verification fields (Login success)
  final String? token;

  // Error response fields
  final String? error;
  final int? statusCode;

  // Success constructor for OTP generation
  LoginResult.otpSuccess({required this.message, this.otp, this.userId})
    : isSuccess = true,
      errorMessage = null,
      token = null,
      error = null,
      statusCode = null;

  // Success constructor for OTP verification (Login)
  LoginResult.loginSuccess({required this.token})
    : isSuccess = true,
      errorMessage = null,
      message = null,
      otp = null,
      userId = null,
      error = null,
      statusCode = null;

  // Failure constructor
  LoginResult.failure({this.errorMessage, this.error, this.statusCode})
    : isSuccess = false,
      message = null,
      otp = null,
      userId = null,
      token = null;

  // Factory constructor to parse API response
  factory LoginResult.fromResponse(
    Map<String, dynamic> response, {
    bool isOtpGeneration = true,
  }) {
    if (isOtpGeneration) {
      // Handle OTP generation response
      if (response['success'] == true) {
        return LoginResult.otpSuccess(
          message: response['message'],
          otp: response['otp'],
          userId: response['userId'],
        );
      } else {
        return LoginResult.failure(
          errorMessage: response['message'],
          error: response['error'],
          statusCode: response['statusCode'],
        );
      }
    } else {
      // Handle OTP verification (login) response
      if (response.containsKey('token') && response['token'] != null) {
        return LoginResult.loginSuccess(token: response['token']);
      } else {
        return LoginResult.failure(
          errorMessage: response['message'],
          error: response['error'],
          statusCode: response['statusCode'],
        );
      }
    }
  }

  // Convenience getters
  bool get isOtpGenerated => isSuccess && otp != null;
  bool get isLoginSuccessful => isSuccess && token != null;

  @override
  String toString() {
    return 'LoginResult(isSuccess: $isSuccess, message: $message, token: $token, error: $error)';
  }
}
