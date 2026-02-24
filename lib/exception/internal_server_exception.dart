class InternalServerException implements Exception {
  final String message;

  InternalServerException([this.message = "Erro do sistema. Tente mais tarde"]);

  @override
  String toString() => message;
}
