class UnauthorizedException implements Exception {
  final String message;

  UnauthorizedException([this.message = "Token Inválido ou expirado"]);

  @override
  String toString() => message;
}
