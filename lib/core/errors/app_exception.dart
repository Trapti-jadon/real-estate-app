/// Base application exception for data/domain layers.
class AppException implements Exception {
  const AppException({
    required this.message,
    this.code,
  });

  final String message;
  final String? code;

  @override
  String toString() => 'AppException: $message${code != null ? ' ($code)' : ''}';
}
