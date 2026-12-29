import 'package:dio/dio.dart';

/// Readable message for an API error, also when there is no response.

String errorMessage(Object? error) {
  if (error is DioException) {
    final data = error.response?.data;
    if (data is Map) {
      final message = data['error'] is Map
          ? data['error']['message']
          : data['message'];
      if (message is String) return message;
    }
    if (error.response == null) return 'Please check your internet connection';
  }
  return 'Something went wrong';
}
