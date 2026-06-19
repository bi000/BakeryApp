class Verification {
  final String message;
  final bool isValid;
  Verification({required this.message, required this.isValid});
  Verification copyWith({final String? message, final bool? isValid}) {
    return Verification(
      message: message ?? this.message,
      isValid: isValid ?? this.isValid,
    );
  }
}
