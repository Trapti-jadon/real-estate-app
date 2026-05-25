/// Represents a failure in the clean architecture flow (UI layer consumption).
class Failure {
  const Failure({
    required this.message,
    this.code,
  });

  final String message;
  final String? code;
}
