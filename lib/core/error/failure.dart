import 'dart:io';

import 'package:dio/dio.dart';

/// A user-facing error.
///
/// Data sources translate low-level exceptions (Dio, parsing) into a [Failure]
/// so that presentation code never has to know about the networking library.
class Failure {
  const Failure(this.message, {this.statusCode});

  const Failure.unexpectedResponse()
      : message = 'Unexpected response from server',
        statusCode = null;

  final String message;
  final int? statusCode;

  factory Failure.fromDioError(DioError error) {
    switch (error.type) {
      case DioErrorType.connectTimeout:
      case DioErrorType.sendTimeout:
      case DioErrorType.receiveTimeout:
        return const Failure('Connection timeout with API server');
      case DioErrorType.cancel:
        return const Failure('Request to API server was cancelled');
      case DioErrorType.response:
        return Failure._fromResponse(error.response);
      case DioErrorType.other:
        if (error.error is SocketException) {
          return const Failure('No Internet connection');
        }
        return const Failure('Unexpected error occurred');
      default:
        return const Failure('Something went wrong');
    }
  }

  factory Failure._fromResponse(Response<dynamic>? response) {
    final status = response?.statusCode;
    final data = response?.data;
    if (data is Map && data['message'] is String) {
      return Failure(data['message'] as String, statusCode: status);
    }
    return Failure(
      status == null ? 'Server error' : 'Server error ($status)',
      statusCode: status,
    );
  }
}
