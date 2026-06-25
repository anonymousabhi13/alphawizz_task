import 'package:dio/dio.dart';

class ApiException implements Exception {
  final String message;
  final int? statusCode;

  ApiException({required this.message, this.statusCode});

  factory ApiException.fromDioError(DioException dioException) {
    String message = "Something went wrong";
    int? statusCode = dioException.response?.statusCode;

    switch (dioException.type) {
      case DioExceptionType.cancel:
        message = "Request to API server was cancelled";
        break;
      case DioExceptionType.connectionTimeout:
        message = "Connection timeout with API server";
        break;
      case DioExceptionType.receiveTimeout:
        message = "Receive timeout in connection with API server";
        break;
      case DioExceptionType.sendTimeout:
        message = "Send timeout in connection with API server";
        break;
      case DioExceptionType.connectionError:
        message = "No internet connection detected";
        break;
      case DioExceptionType.badResponse:
        final responseData = dioException.response?.data;
        if (responseData != null && responseData is Map) {
          message = responseData['message'] ?? responseData['error'] ?? "Bad response from server";
        } else {
          message = "Received invalid status code: ${dioException.response?.statusCode}";
        }
        break;
      default:
        message = "Unexpected error occurred";
        break;
    }

    return ApiException(message: message, statusCode: statusCode);
  }

  @override
  String toString() => message;
}
