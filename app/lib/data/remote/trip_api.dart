import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../core/api_client.dart';
import 'dto/trip_dto.dart';

part 'trip_api.g.dart';

@Riverpod(keepAlive: true)
TripApi tripApi(Ref ref) {
  return TripApi(ref.watch(apiClientProvider));
}

class TripApi {
  final Dio _dio;

  TripApi(this._dio);

  Future<PaginatedTripDto> listTrips({String? updatedSince}) async {
    final response = await _dio.get('/api/v1/trips', queryParameters: {
      if (updatedSince != null) 'updatedSince': updatedSince,
    });
    return PaginatedTripDto.fromJson(response.data);
  }

  Future<TripDto> createTrip(TripCreateDto trip, String opId) async {
    final response = await _dio.post(
      '/api/v1/trips',
      data: trip.toJson(),
      options: Options(headers: {'x-op-id': opId}),
    );
    return ApiResponseDto.fromJson(response.data).data;
  }

  Future<TripDto> updateTrip(String tripId, TripUpdateDto trip, String opId) async {
    final response = await _dio.patch(
      '/api/v1/trips/$tripId',
      data: trip.toJson(),
      options: Options(headers: {'x-op-id': opId}),
    );
    return ApiResponseDto.fromJson(response.data).data;
  }

  Future<TripDto> softDeleteTrip(String tripId, String opId) async {
    final response = await _dio.post(
      '/api/v1/trips/$tripId/delete',
      options: Options(headers: {'x-op-id': opId}),
    );
    return ApiResponseDto.fromJson(response.data).data;
  }
}
