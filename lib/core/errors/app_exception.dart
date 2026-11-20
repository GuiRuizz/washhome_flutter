class AppException implements Exception {
  const AppException(this.message, {this.code});

  final String message;
  final String? code;

  @override
  String toString() => message;
}

class NotFoundException extends AppException {
  const NotFoundException(super.message) : super(code: 'not_found');
}

class ValidationException extends AppException {
  const ValidationException(super.message) : super(code: 'validation');
}
