import 'package:dio/dio.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../core/api_client.dart';
import 'dto/external_dtos.dart';

part 'external_data_api.g.dart';

@Riverpod(keepAlive: true)
ExternalDataApi externalDataApi(Ref ref) {
  return ExternalDataApi(ref.watch(apiClientProvider));
}

/// Read-only airport, weather and FAA data served by the backend.
class ExternalDataApi {
  final Dio _dio;

  ExternalDataApi(this._dio);

  Future<List<AirportDto>> airports(List<String> codes) async {
    if (codes.isEmpty) return const [];
    final response = await _dio.get('/api/v1/airports', queryParameters: {'codes': codes.join(',')});
    return ((response.data['data'] as List?) ?? const [])
        .map((e) => AirportDto.fromJson(e as Map<String, dynamic>))
        .toList();
  }

  /// Weather and FAA: the backend already retries the outside service, so a failure is shown at once.
  static Options get _once => Options(extra: {'noRetry': true});

  Future<WeatherDto> weather(String iata, DateTime atUtc) async {
    final response = await _dio.get('/api/v1/weather', options: _once, queryParameters: {
      'iata': iata,
      'at': atUtc.toUtc().toIso8601String(),
    });
    return WeatherDto.fromJson(response.data['data'] as Map<String, dynamic>);
  }

  Future<FaaStatusDto> faa(String iata) async {
    final response = await _dio.get('/api/v1/faa/$iata', options: _once);
    return FaaStatusDto.fromJson(response.data['data'] as Map<String, dynamic>);
  }
}
