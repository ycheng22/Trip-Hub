import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../core/api_client.dart';
import 'dto/card_dtos.dart';
import 'dto/extraction_dto.dart';

part 'card_api.g.dart';

@Riverpod(keepAlive: true)
CardApi cardApi(Ref ref) {
  return CardApi(ref.watch(apiClientProvider));
}

class CardApi {
  final Dio _dio;

  CardApi(this._dio);

  // ---------------------------------------------------------------------------
  // Flights
  // ---------------------------------------------------------------------------
  Future<PaginatedFlightDto> listFlights(String tripId) async {
    final response = await _dio.get('/api/v1/trips/$tripId/flights');
    return PaginatedFlightDto.fromJson(response.data);
  }

  Future<FlightDto> createFlight(String tripId, FlightCreateDto card, String opId) async {
    final response = await _dio.post(
      '/api/v1/trips/$tripId/flights',
      data: card.toJson(),
      options: Options(headers: {'x-op-id': opId}),
    );
    return ApiFlightResponseDto.fromJson(response.data).data;
  }

  Future<FlightDto> updateFlight(String tripId, String cardId, FlightUpdateDto card, String opId) async {
    final response = await _dio.patch(
      '/api/v1/trips/$tripId/flights/$cardId',
      data: card.toJson(),
      options: Options(headers: {'x-op-id': opId}),
    );
    return ApiFlightResponseDto.fromJson(response.data).data;
  }

  Future<FlightDto> softDeleteFlight(String tripId, String cardId, String opId) async {
    final response = await _dio.post(
      '/api/v1/trips/$tripId/flights/$cardId/delete',
      options: Options(headers: {'x-op-id': opId}),
    );
    return ApiFlightResponseDto.fromJson(response.data).data;
  }

  // ---------------------------------------------------------------------------
  // AI Extraction
  // ---------------------------------------------------------------------------
  Future<FlightExtractionResultDto> extractFlight(
      String tripId, Uint8List imageBytes, String cardType, {String? direction, String? opId}) async {
    final map = <String, dynamic>{
      'card_type': cardType,
      'file': MultipartFile.fromBytes(
        imageBytes,
        filename: 'ticket.jpg',
        contentType: DioMediaType('image', 'jpeg'),
      ),
    };
    if (direction != null && direction.isNotEmpty) {
      map['direction'] = direction;
    }
    if (opId != null && opId.isNotEmpty) {
      map['op_id'] = opId;
    }
    final formData = FormData.fromMap(map);

    final response = await _dio.post(
      '/api/v1/trips/$tripId/flights/extract',
      data: formData,
      options: (opId != null && opId.isNotEmpty) ? Options(headers: {'x-op-id': opId}) : null,
    );
    return FlightExtractionResultDto.fromJson(response.data);
  }

  // ---------------------------------------------------------------------------
  // Parking
  // ---------------------------------------------------------------------------
  Future<PaginatedParkingDto> listParking(String tripId) async {
    final response = await _dio.get('/api/v1/trips/$tripId/parking');
    return PaginatedParkingDto.fromJson(response.data);
  }

  Future<ParkingDto> createParking(String tripId, ParkingCreateDto card, String opId) async {
    final response = await _dio.post(
      '/api/v1/trips/$tripId/parking',
      data: card.toJson(),
      options: Options(headers: {'x-op-id': opId}),
    );
    return ApiParkingResponseDto.fromJson(response.data).data;
  }

  Future<ParkingDto> updateParking(String tripId, String cardId, ParkingUpdateDto card, String opId) async {
    final response = await _dio.patch(
      '/api/v1/trips/$tripId/parking/$cardId',
      data: card.toJson(),
      options: Options(headers: {'x-op-id': opId}),
    );
    return ApiParkingResponseDto.fromJson(response.data).data;
  }

  Future<ParkingDto> softDeleteParking(String tripId, String cardId, String opId) async {
    final response = await _dio.post(
      '/api/v1/trips/$tripId/parking/$cardId/delete',
      options: Options(headers: {'x-op-id': opId}),
    );
    return ApiParkingResponseDto.fromJson(response.data).data;
  }

  // ---------------------------------------------------------------------------
  // Car Rentals
  // ---------------------------------------------------------------------------
  Future<PaginatedCarRentalDto> listRentals(String tripId) async {
    final response = await _dio.get('/api/v1/trips/$tripId/rentals');
    return PaginatedCarRentalDto.fromJson(response.data);
  }

  Future<CarRentalDto> createRental(String tripId, CarRentalCreateDto card, String opId) async {
    final response = await _dio.post(
      '/api/v1/trips/$tripId/rentals',
      data: card.toJson(),
      options: Options(headers: {'x-op-id': opId}),
    );
    return ApiCarRentalResponseDto.fromJson(response.data).data;
  }

  Future<CarRentalDto> updateRental(String tripId, String cardId, CarRentalUpdateDto card, String opId) async {
    final response = await _dio.patch(
      '/api/v1/trips/$tripId/rentals/$cardId',
      data: card.toJson(),
      options: Options(headers: {'x-op-id': opId}),
    );
    return ApiCarRentalResponseDto.fromJson(response.data).data;
  }

  Future<CarRentalDto> softDeleteRental(String tripId, String cardId, String opId) async {
    final response = await _dio.post(
      '/api/v1/trips/$tripId/rentals/$cardId/delete',
      options: Options(headers: {'x-op-id': opId}),
    );
    return ApiCarRentalResponseDto.fromJson(response.data).data;
  }

  // ---------------------------------------------------------------------------
  // Hotels
  // ---------------------------------------------------------------------------
  Future<PaginatedHotelDto> listHotels(String tripId) async {
    final response = await _dio.get('/api/v1/trips/$tripId/hotels');
    return PaginatedHotelDto.fromJson(response.data);
  }

  Future<HotelDto> createHotel(String tripId, HotelCreateDto card, String opId) async {
    final response = await _dio.post(
      '/api/v1/trips/$tripId/hotels',
      data: card.toJson(),
      options: Options(headers: {'x-op-id': opId}),
    );
    return ApiHotelResponseDto.fromJson(response.data).data;
  }

  Future<HotelDto> updateHotel(String tripId, String cardId, HotelUpdateDto card, String opId) async {
    final response = await _dio.patch(
      '/api/v1/trips/$tripId/hotels/$cardId',
      data: card.toJson(),
      options: Options(headers: {'x-op-id': opId}),
    );
    return ApiHotelResponseDto.fromJson(response.data).data;
  }

  Future<HotelDto> softDeleteHotel(String tripId, String cardId, String opId) async {
    final response = await _dio.post(
      '/api/v1/trips/$tripId/hotels/$cardId/delete',
      options: Options(headers: {'x-op-id': opId}),
    );
    return ApiHotelResponseDto.fromJson(response.data).data;
  }

  // ---------------------------------------------------------------------------
  // Spots
  // ---------------------------------------------------------------------------
  Future<PaginatedSpotDto> listSpots(String tripId) async {
    final response = await _dio.get('/api/v1/trips/$tripId/spots');
    return PaginatedSpotDto.fromJson(response.data);
  }

  Future<SpotDto> createSpot(String tripId, SpotCreateDto card, String opId) async {
    final response = await _dio.post(
      '/api/v1/trips/$tripId/spots',
      data: card.toJson(),
      options: Options(headers: {'x-op-id': opId}),
    );
    return ApiSpotResponseDto.fromJson(response.data).data;
  }

  Future<SpotDto> updateSpot(String tripId, String cardId, SpotUpdateDto card, String opId) async {
    final response = await _dio.patch(
      '/api/v1/trips/$tripId/spots/$cardId',
      data: card.toJson(),
      options: Options(headers: {'x-op-id': opId}),
    );
    return ApiSpotResponseDto.fromJson(response.data).data;
  }

  Future<SpotDto> softDeleteSpot(String tripId, String cardId, String opId) async {
    final response = await _dio.post(
      '/api/v1/trips/$tripId/spots/$cardId/delete',
      options: Options(headers: {'x-op-id': opId}),
    );
    return ApiSpotResponseDto.fromJson(response.data).data;
  }
}
