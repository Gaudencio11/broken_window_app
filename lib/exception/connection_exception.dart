class ConnectionException implements Exception {
  final String message;

  ConnectionException([this.message = "Erro de conxeão. Confira se os dados móveis estão ligados"]);

  @override
  String toString() => message;
}
