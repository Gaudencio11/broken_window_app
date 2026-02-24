class BadRequestException implements Exception {
  final String message;

  BadRequestException([this.message = "Erro do sistema. Por favor Reportar"]);

  @override
  String toString() => message;
}
