import 'package:dio/dio.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../core/api_client.dart';

part 'demo_api.g.dart';

@Riverpod(keepAlive: true)
DemoApi demoApi(Ref ref) => DemoApi(ref.watch(apiClientProvider));

class DemoApi {
  final Dio _dio;

  DemoApi(this._dio);

  /// Makes sure this visitor has a sample trip; safe to repeat. Returns its id.
  Future<String> start() async {
    final response = await _dio.post<Map<String, dynamic>>('/api/v1/demo/start');
    return (response.data!['data'] as Map<String, dynamic>)['tripId'] as String;
  }
}
