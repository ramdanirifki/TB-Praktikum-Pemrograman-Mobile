import 'package:dio/dio.dart';

sealed class ApiException implements Exception {
  final String message;

  const ApiException(this.message);
}

class BadRequestException extends ApiException {
  const BadRequestException(super.message);
}

class UnauthorizedException extends ApiException {
  const UnauthorizedException(super.message);
}

class NotFoundException extends ApiException {
  const NotFoundException(super.message);
}

class ConflictException extends ApiException {
  const ConflictException(super.message);
}

class ValidationException extends ApiException {
  final Map<String, List<String>>? errors;

  const ValidationException(super.message, {this.errors});
}

class ServerException extends ApiException {
  const ServerException(super.message);
}

class NetworkException extends ApiException {
  const NetworkException(super.message);
}

ApiException mapDioError(DioException error) {
  switch (error.type) {
    case DioExceptionType.connectionTimeout:
    case DioExceptionType.sendTimeout:
    case DioExceptionType.receiveTimeout:
    case DioExceptionType.connectionError:
      return NetworkException('Connection failed. Please check your internet.');
    case DioExceptionType.badResponse:
      final statusCode = error.response?.statusCode;
      final message = error.response?.data?['message'] as String? ??
          'An error occurred';

      switch (statusCode) {
        case 400:
          return BadRequestException(message);
        case 401:
          return UnauthorizedException(message);
        case 404:
          return NotFoundException(message);
        case 409:
          return ConflictException(message);
        case 422:
          return ValidationException(
            message,
            errors: (error.response?.data?['errors'] as Map<String, dynamic>?)
                ?.map(
                  (key, value) => MapEntry(
                    key,
                    List<String>.from(value as List),
                  ),
                ),
          );
        default:
          return ServerException(message);
      }
    default:
      return NetworkException('Unexpected error occurred');
  }
}
