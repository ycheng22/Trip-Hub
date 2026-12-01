import 'package:freezed_annotation/freezed_annotation.dart';
import '../../../core/time/time_triplet.dart';
import '../../../domain/entities/checklist_item.dart';

part 'trip_dto.freezed.dart';
part 'trip_dto.g.dart';

@freezed
abstract class TripDto with _$TripDto {
  const factory TripDto({
    required String tripId,
    required String userId,
    required String cardType,
    required DateTime createdAt,
    required DateTime updatedAt,
    required int schemaVersion,
    required bool isDeleted,
    String? name,
    String? destination,
    TimeTriplet? departureTime,
    TimeTriplet? arrivalTime,
    List<ChecklistItem>? checklist,
  }) = _TripDto;

  factory TripDto.fromJson(Map<String, dynamic> json) => _$TripDtoFromJson(json);
}

@freezed
abstract class PaginatedTripDto with _$PaginatedTripDto {
  const factory PaginatedTripDto({
    required List<TripDto> data,
    required int count,
  }) = _PaginatedTripDto;

  factory PaginatedTripDto.fromJson(Map<String, dynamic> json) => _$PaginatedTripDtoFromJson(json);
}

@freezed
abstract class TripCreateDto with _$TripCreateDto {
  const factory TripCreateDto({
    String? name,
    String? destination,
    TimeTriplet? departureTime,
    TimeTriplet? arrivalTime,
  }) = _TripCreateDto;

  factory TripCreateDto.fromJson(Map<String, dynamic> json) => _$TripCreateDtoFromJson(json);
}

@freezed
abstract class TripUpdateDto with _$TripUpdateDto {
  const factory TripUpdateDto({
    String? name,
    String? destination,
    TimeTriplet? departureTime,
    TimeTriplet? arrivalTime,
    List<ChecklistItem>? checklist,
  }) = _TripUpdateDto;

  factory TripUpdateDto.fromJson(Map<String, dynamic> json) => _$TripUpdateDtoFromJson(json);
}

@freezed
abstract class ApiResponseDto with _$ApiResponseDto {
  const factory ApiResponseDto({
    required TripDto data,
  }) = _ApiResponseDto;

  factory ApiResponseDto.fromJson(Map<String, dynamic> json) => _$ApiResponseDtoFromJson(json);
}
