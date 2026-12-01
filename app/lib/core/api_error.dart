import 'package:dio/dio.dart';

/// The backend's own message when there is one, otherwise [fallback].
String apiErrorMessage(Object error, {required String fallback}) {
  if (error is DioException) {
    final data = error.response?.data;
    if (data is Map && data['error'] is Map && data['error']['message'] is String) {
      return data['error']['message'] as String;
    }
  }
  return fallback;
}
