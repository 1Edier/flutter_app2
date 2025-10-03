// lib/core/error/exception.dart
class ServerException implements Exception {
  final String message;
  ServerException([this.message = "Error en el servidor"]);
}

class NetworkException implements Exception {
  final String message;
  NetworkException([this.message = "Error de red"]);
}

class NotFoundException implements Exception {
  final String message;
  NotFoundException([this.message = "Recurso no encontrado"]);
}