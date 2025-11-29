// lib/core/network/network_exception.dart
import 'package:dio/dio.dart';

sealed class NetworkException implements Exception {
  const NetworkException();

  factory NetworkException.fromDioError(DioException e) {
    switch (e.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.receiveTimeout:
      case DioExceptionType.sendTimeout:
        return const TimeoutException();
      case DioExceptionType.badResponse:
        return BadResponseException(
          statusCode: e.response?.statusCode,
          message: e.message,
        );
      default:
        return UnknownException(message: e.message);
    }
  }
}

class TimeoutException extends NetworkException {
  const TimeoutException();
}

class BadResponseException extends NetworkException {
  final int? statusCode;
  final String? message;
  const BadResponseException({this.statusCode, this.message});
}

class UnknownException extends NetworkException {
  final String? message;
  const UnknownException({this.message});
}