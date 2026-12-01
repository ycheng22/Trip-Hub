import 'package:freezed_annotation/freezed_annotation.dart';
import '../../../core/time/time_triplet.dart';

part 'card_dtos.freezed.dart';
part 'card_dtos.g.dart';

// -----------------------------------------------------------------------------
// Flight
// -----------------------------------------------------------------------------
@freezed
abstract class FlightDto with _$FlightDto {
  const factory FlightDto({
    required String id,
    required String tripId,
    required String userId,
    required String cardType,
    required DateTime createdAt,
    required DateTime updatedAt,
    required int schemaVersion,
    required bool isDeleted,
    
    String? direction,
    String? airline,
    String? flightNumber,
    String? confirmationCode,
    String? departureAirport,
    String? terminal,
    String? gate,
    TimeTriplet? scheduledDeparture,
    String? arrivalAirport,
    TimeTriplet? scheduledArrival,
    String? seat,
    String? boardingGroup,
    bool? hasCheckedBag,
    List<String>? passengerNames,
  }) = _FlightDto;

  factory FlightDto.fromJson(Map<String, dynamic> json) => _$FlightDtoFromJson(json);
}

@freezed
abstract class PaginatedFlightDto with _$PaginatedFlightDto {
  const factory PaginatedFlightDto({
    required List<FlightDto> data,
    required int count,
  }) = _PaginatedFlightDto;

  factory PaginatedFlightDto.fromJson(Map<String, dynamic> json) => _$PaginatedFlightDtoFromJson(json);
}

@freezed
abstract class FlightCreateDto with _$FlightCreateDto {
  const factory FlightCreateDto({
    String? direction,
    String? airline,
    String? flightNumber,
    String? confirmationCode,
    String? departureAirport,
    String? terminal,
    String? gate,
    TimeTriplet? scheduledDeparture,
    String? arrivalAirport,
    TimeTriplet? scheduledArrival,
    String? seat,
    String? boardingGroup,
    bool? hasCheckedBag,
    List<String>? passengerNames,
  }) = _FlightCreateDto;

  factory FlightCreateDto.fromJson(Map<String, dynamic> json) => _$FlightCreateDtoFromJson(json);
}

@freezed
abstract class FlightUpdateDto with _$FlightUpdateDto {
  const factory FlightUpdateDto({
    String? direction,
    String? airline,
    String? flightNumber,
    String? confirmationCode,
    String? departureAirport,
    String? terminal,
    String? gate,
    TimeTriplet? scheduledDeparture,
    String? arrivalAirport,
    TimeTriplet? scheduledArrival,
    String? seat,
    String? boardingGroup,
    bool? hasCheckedBag,
    List<String>? passengerNames,
  }) = _FlightUpdateDto;

  factory FlightUpdateDto.fromJson(Map<String, dynamic> json) => _$FlightUpdateDtoFromJson(json);
}

@freezed
abstract class ApiFlightResponseDto with _$ApiFlightResponseDto {
  const factory ApiFlightResponseDto({
    required FlightDto data,
  }) = _ApiFlightResponseDto;

  factory ApiFlightResponseDto.fromJson(Map<String, dynamic> json) => _$ApiFlightResponseDtoFromJson(json);
}

// -----------------------------------------------------------------------------
// Parking
// -----------------------------------------------------------------------------
@freezed
abstract class ParkingDto with _$ParkingDto {
  const factory ParkingDto({
    required String id,
    required String tripId,
    required String userId,
    required String cardType,
    required DateTime createdAt,
    required DateTime updatedAt,
    required int schemaVersion,
    required bool isDeleted,
    
    String? lotName,
    String? address,
    String? spotNumber,
    String? landmark,
    TimeTriplet? entryTime,
    TimeTriplet? exitTime,
    double? dailyRate,
    bool? hasShuttle,
    String? shuttleFrequency,
    bool? needsPhoneReservation,
    String? shuttlePhone,
  }) = _ParkingDto;

  factory ParkingDto.fromJson(Map<String, dynamic> json) => _$ParkingDtoFromJson(json);
}

@freezed
abstract class PaginatedParkingDto with _$PaginatedParkingDto {
  const factory PaginatedParkingDto({
    required List<ParkingDto> data,
    required int count,
  }) = _PaginatedParkingDto;

  factory PaginatedParkingDto.fromJson(Map<String, dynamic> json) => _$PaginatedParkingDtoFromJson(json);
}

@freezed
abstract class ParkingCreateDto with _$ParkingCreateDto {
  const factory ParkingCreateDto({
    String? lotName,
    String? address,
    String? spotNumber,
    String? landmark,
    TimeTriplet? entryTime,
    TimeTriplet? exitTime,
    double? dailyRate,
    bool? hasShuttle,
    String? shuttleFrequency,
    bool? needsPhoneReservation,
    String? shuttlePhone,
  }) = _ParkingCreateDto;

  factory ParkingCreateDto.fromJson(Map<String, dynamic> json) => _$ParkingCreateDtoFromJson(json);
}

@freezed
abstract class ParkingUpdateDto with _$ParkingUpdateDto {
  const factory ParkingUpdateDto({
    String? lotName,
    String? address,
    String? spotNumber,
    String? landmark,
    TimeTriplet? entryTime,
    TimeTriplet? exitTime,
    double? dailyRate,
    bool? hasShuttle,
    String? shuttleFrequency,
    bool? needsPhoneReservation,
    String? shuttlePhone,
  }) = _ParkingUpdateDto;

  factory ParkingUpdateDto.fromJson(Map<String, dynamic> json) => _$ParkingUpdateDtoFromJson(json);
}

@freezed
abstract class ApiParkingResponseDto with _$ApiParkingResponseDto {
  const factory ApiParkingResponseDto({
    required ParkingDto data,
  }) = _ApiParkingResponseDto;

  factory ApiParkingResponseDto.fromJson(Map<String, dynamic> json) => _$ApiParkingResponseDtoFromJson(json);
}

// -----------------------------------------------------------------------------
// Car Rental
// -----------------------------------------------------------------------------
@freezed
abstract class CarRentalDto with _$CarRentalDto {
  const factory CarRentalDto({
    required String id,
    required String tripId,
    required String userId,
    required String cardType,
    required DateTime createdAt,
    required DateTime updatedAt,
    required int schemaVersion,
    required bool isDeleted,
    
    String? company,
    String? confirmationCode,
    TimeTriplet? pickupTime,
    String? pickupAddress,
    TimeTriplet? returnTime,
    String? returnAddress,
    String? carType,
    bool? isAirportLocation,
    String? phone,
  }) = _CarRentalDto;

  factory CarRentalDto.fromJson(Map<String, dynamic> json) => _$CarRentalDtoFromJson(json);
}

@freezed
abstract class PaginatedCarRentalDto with _$PaginatedCarRentalDto {
  const factory PaginatedCarRentalDto({
    required List<CarRentalDto> data,
    required int count,
  }) = _PaginatedCarRentalDto;

  factory PaginatedCarRentalDto.fromJson(Map<String, dynamic> json) => _$PaginatedCarRentalDtoFromJson(json);
}

@freezed
abstract class CarRentalCreateDto with _$CarRentalCreateDto {
  const factory CarRentalCreateDto({
    String? company,
    String? confirmationCode,
    TimeTriplet? pickupTime,
    String? pickupAddress,
    TimeTriplet? returnTime,
    String? returnAddress,
    String? carType,
    bool? isAirportLocation,
    String? phone,
  }) = _CarRentalCreateDto;

  factory CarRentalCreateDto.fromJson(Map<String, dynamic> json) => _$CarRentalCreateDtoFromJson(json);
}

@freezed
abstract class CarRentalUpdateDto with _$CarRentalUpdateDto {
  const factory CarRentalUpdateDto({
    String? company,
    String? confirmationCode,
    TimeTriplet? pickupTime,
    String? pickupAddress,
    TimeTriplet? returnTime,
    String? returnAddress,
    String? carType,
    bool? isAirportLocation,
    String? phone,
  }) = _CarRentalUpdateDto;

  factory CarRentalUpdateDto.fromJson(Map<String, dynamic> json) => _$CarRentalUpdateDtoFromJson(json);
}

@freezed
abstract class ApiCarRentalResponseDto with _$ApiCarRentalResponseDto {
  const factory ApiCarRentalResponseDto({
    required CarRentalDto data,
  }) = _ApiCarRentalResponseDto;

  factory ApiCarRentalResponseDto.fromJson(Map<String, dynamic> json) => _$ApiCarRentalResponseDtoFromJson(json);
}

// -----------------------------------------------------------------------------
// Hotel
// -----------------------------------------------------------------------------
@freezed
abstract class HotelDto with _$HotelDto {
  const factory HotelDto({
    required String id,
    required String tripId,
    required String userId,
    required String cardType,
    required DateTime createdAt,
    required DateTime updatedAt,
    required int schemaVersion,
    required bool isDeleted,
    
    String? hotelName,
    String? address,
    TimeTriplet? checkInTime,
    TimeTriplet? checkOutTime,
    String? phone,
    String? confirmationCode,
    bool? includesBreakfast,
    bool? includesParking,
  }) = _HotelDto;

  factory HotelDto.fromJson(Map<String, dynamic> json) => _$HotelDtoFromJson(json);
}

@freezed
abstract class PaginatedHotelDto with _$PaginatedHotelDto {
  const factory PaginatedHotelDto({
    required List<HotelDto> data,
    required int count,
  }) = _PaginatedHotelDto;

  factory PaginatedHotelDto.fromJson(Map<String, dynamic> json) => _$PaginatedHotelDtoFromJson(json);
}

@freezed
abstract class HotelCreateDto with _$HotelCreateDto {
  const factory HotelCreateDto({
    String? hotelName,
    String? address,
    TimeTriplet? checkInTime,
    TimeTriplet? checkOutTime,
    String? phone,
    String? confirmationCode,
    bool? includesBreakfast,
    bool? includesParking,
  }) = _HotelCreateDto;

  factory HotelCreateDto.fromJson(Map<String, dynamic> json) => _$HotelCreateDtoFromJson(json);
}

@freezed
abstract class HotelUpdateDto with _$HotelUpdateDto {
  const factory HotelUpdateDto({
    String? hotelName,
    String? address,
    TimeTriplet? checkInTime,
    TimeTriplet? checkOutTime,
    String? phone,
    String? confirmationCode,
    bool? includesBreakfast,
    bool? includesParking,
  }) = _HotelUpdateDto;

  factory HotelUpdateDto.fromJson(Map<String, dynamic> json) => _$HotelUpdateDtoFromJson(json);
}

@freezed
abstract class ApiHotelResponseDto with _$ApiHotelResponseDto {
  const factory ApiHotelResponseDto({
    required HotelDto data,
  }) = _ApiHotelResponseDto;

  factory ApiHotelResponseDto.fromJson(Map<String, dynamic> json) => _$ApiHotelResponseDtoFromJson(json);
}

// -----------------------------------------------------------------------------
// Spot
// -----------------------------------------------------------------------------
@freezed
abstract class SpotDto with _$SpotDto {
  const factory SpotDto({
    required String id,
    required String tripId,
    required String userId,
    required String cardType,
    required DateTime createdAt,
    required DateTime updatedAt,
    required int schemaVersion,
    required bool isDeleted,
    
    String? spotName,
    String? address,
    String? category,
    String? notes,
    bool? hasVisited,
  }) = _SpotDto;

  factory SpotDto.fromJson(Map<String, dynamic> json) => _$SpotDtoFromJson(json);
}

@freezed
abstract class PaginatedSpotDto with _$PaginatedSpotDto {
  const factory PaginatedSpotDto({
    required List<SpotDto> data,
    required int count,
  }) = _PaginatedSpotDto;

  factory PaginatedSpotDto.fromJson(Map<String, dynamic> json) => _$PaginatedSpotDtoFromJson(json);
}

@freezed
abstract class SpotCreateDto with _$SpotCreateDto {
  const factory SpotCreateDto({
    String? spotName,
    String? address,
    String? category,
    String? notes,
    bool? hasVisited,
  }) = _SpotCreateDto;

  factory SpotCreateDto.fromJson(Map<String, dynamic> json) => _$SpotCreateDtoFromJson(json);
}

@freezed
abstract class SpotUpdateDto with _$SpotUpdateDto {
  const factory SpotUpdateDto({
    String? spotName,
    String? address,
    String? category,
    String? notes,
    bool? hasVisited,
  }) = _SpotUpdateDto;

  factory SpotUpdateDto.fromJson(Map<String, dynamic> json) => _$SpotUpdateDtoFromJson(json);
}

@freezed
abstract class ApiSpotResponseDto with _$ApiSpotResponseDto {
  const factory ApiSpotResponseDto({
    required SpotDto data,
  }) = _ApiSpotResponseDto;

  factory ApiSpotResponseDto.fromJson(Map<String, dynamic> json) => _$ApiSpotResponseDtoFromJson(json);
}
