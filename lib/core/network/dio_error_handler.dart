import 'package:dio/dio.dart';
import '../error/exceptions.dart';

class DioErrorHandler {
  static Exception handleDioError(DioException error) {
    switch (error.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
        return ConnectionException(
          'Connection timeout. Please check your internet connection.',
        );

      case DioExceptionType.badResponse:
        final statusCode = error.response?.statusCode;
        final responseData = error.response?.data;

        switch (statusCode) {
          case 400:
            return ValidationException(
              _extractErrorMessage(responseData) ?? 'Bad request',
            );
          case 401:
            return AuthException(
              _extractErrorMessage(responseData) ?? 'Unauthorized access',
            );
          case 403:
            return AuthException(
              _extractErrorMessage(responseData) ?? 'Access forbidden',
            );
          case 404:
            return ServerException(
              _extractErrorMessage(responseData) ?? 'Resource not found',
            );
          case 422:
            return ValidationException(
              _extractErrorMessage(responseData) ?? 'Validation failed',
            );
          case 429:
            return ServerException(
              'Too many requests. Please try again later.',
            );
          case 500:
          case 502:
          case 503:
          case 504:
            return ServerException('Server error. Please try again later.');
          default:
            return ServerException(
              _extractErrorMessage(responseData) ?? 'Server error occurred',
            );
        }

      case DioExceptionType.cancel:
        return ServerException('Request was cancelled');

      case DioExceptionType.badCertificate:
        return ServerException('Certificate verification failed');

      case DioExceptionType.connectionError:
        return ConnectionException(
          'Connection failed. Please check your internet connection.',
        );

      case DioExceptionType.unknown:
        return ServerException(
          'An unexpected error occurred: ${error.message}',
        );
    }
  }

  static String? _extractErrorMessage(dynamic responseData) {
    if (responseData == null) return null;

    try {
      if (responseData is Map<String, dynamic>) {
        // Common API error response formats
        if (responseData.containsKey('message')) {
          return responseData['message'] as String?;
        }
        if (responseData.containsKey('error')) {
          final error = responseData['error'];
          if (error is String) return error;
          if (error is Map<String, dynamic> && error.containsKey('message')) {
            return error['message'] as String?;
          }
        }
        if (responseData.containsKey('errors')) {
          final errors = responseData['errors'];
          if (errors is List && errors.isNotEmpty) {
            return errors.first.toString();
          }
          if (errors is Map<String, dynamic>) {
            return errors.values.first?.toString();
          }
        }
      } else if (responseData is String) {
        return responseData;
      }
    } catch (e) {
      // If we can't parse the error message, return null
      return null;
    }

    return null;
  }

  // Helper method to create user-friendly error messages
  static String getUserFriendlyMessage(Exception exception) {
    if (exception is ConnectionException) {
      return 'Please check your internet connection and try again.';
    } else if (exception is AuthException) {
      return 'Authentication failed. Please check your credentials.';
    } else if (exception is ValidationException) {
      return 'Please check your input and try again.';
    } else if (exception is ServerException) {
      return 'Something went wrong on our end. Please try again later.';
    } else {
      return 'An unexpected error occurred. Please try again.';
    }
  }
}
