import 'package:dio/dio.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'env.dart';
import 'firebase_setup.dart';

part 'api_client.g.dart';

@Riverpod(keepAlive: true)
Dio apiClient(Ref ref) {
  final dio = Dio(BaseOptions(
    baseUrl: Env.apiBaseUrl,
    connectTimeout: const Duration(seconds: 20), // 20s for cold starts
    receiveTimeout: const Duration(seconds: 120),
  ));

  dio.interceptors.add(InterceptorsWrapper(
    onRequest: (options, handler) async {
      final user = FirebaseAuth.instance.currentUser;
      if (user != null) {
        final idToken = await user.getIdToken();
        if (idToken != null) {
          options.headers['Authorization'] = 'Bearer $idToken';
        }
      }
      final appCheck = await appCheckToken();
      if (appCheck != null) options.headers['X-Firebase-AppCheck'] = appCheck;
      return handler.next(options);
    },
    onError: (DioException e, handler) async {
      if (kDebugMode) debugPrint('API error ${e.response?.statusCode} ${e.requestOptions.path}');

      // Extract request options
      final options = e.requestOptions;

      // Check if it's eligible for retry (GET or has opId)
      final isGet = options.method.toUpperCase() == 'GET';
      final hasOpId = options.data is Map && (options.data as Map).containsKey('op_id');
      final isEligible = (isGet || hasOpId) && options.extra['noRetry'] != true;

      // Do not retry 429
      if (e.response?.statusCode == 429) {
        return handler.next(e);
      }

      if (isEligible) {
        int attempt = options.extra['retryAttempt'] ?? 0;
        if (attempt < 3) {
          attempt++;
          options.extra['retryAttempt'] = attempt;
          
          // Exponential backoff: 1s, 2s, 4s
          final delay = Duration(seconds: 1 << (attempt - 1));
          if (kDebugMode) debugPrint('Retrying ${options.path} (Attempt $attempt) after ${delay.inSeconds}s...');
          await Future.delayed(delay);
          
          try {
            final response = await dio.fetch(options);
            return handler.resolve(response);
          } catch (retryError) {
            if (retryError is DioException) {
              return handler.next(retryError);
            }
          }
        }
      }

      return handler.next(e);
    },
  ));

  return dio;
}
