sealed class AppException implements Exception {
  final String message;
  final String? code;

  AppException(this.message, [this.code]);

  @override
  String toString() => message;
}

class NetworkException extends AppException {
  NetworkException([String message = 'No Internet Connection'])
    : super(message, 'NETWORK_ERROR');
}

class ApiException extends AppException {
  ApiException(String message, [String? code]) : super(message, code);
}

class RateLimitException extends ApiException {
  RateLimitException([
    String message = 'Github rate limit exceeded. Try again later',
  ]) : super(message, 'RATE_LIMIT');
}

class UserNotFoundException extends ApiException {
  UserNotFoundException([String message = 'User not found'])
    : super(message, 'NOT_FOUND');
}

class ValidationException extends AppException {
  ValidationException(String message) : super(message, 'VALIDATION_ERROR');
}

class UnknownException extends AppException {
  UnknownException([String message = 'An unexpected error occurred'])
    : super(message, 'UNKNOWN_ERROR');
}
