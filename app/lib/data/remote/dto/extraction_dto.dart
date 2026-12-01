import 'package:freezed_annotation/freezed_annotation.dart';

part 'extraction_dto.freezed.dart';
part 'extraction_dto.g.dart';

@freezed
abstract class ExtractedField with _$ExtractedField {
  const factory ExtractedField({
    String? value,
    double? confidence,
  }) = _ExtractedField;

  factory ExtractedField.fromJson(Map<String, dynamic> json) =>
      _$ExtractedFieldFromJson(json);
}

@freezed
abstract class ResolvedTimeDto with _$ResolvedTimeDto {
  const factory ResolvedTimeDto({
    DateTime? utcInstant,
    String? ianaTimeZone,
    String? rawLocalText,
    @Default(true) bool needsUserConfirmation,
  }) = _ResolvedTimeDto;

  factory ResolvedTimeDto.fromJson(Map<String, dynamic> json) =>
      _$ResolvedTimeDtoFromJson(json);
}

@freezed
abstract class FlightExtractionResultDto with _$FlightExtractionResultDto {
  const factory FlightExtractionResultDto({
    ExtractedField? direction,
    ExtractedField? airline,
    ExtractedField? flightNumber,
    ExtractedField? departureAirportIata,
    ExtractedField? departureTerminal,
    ExtractedField? departureGate,
    ExtractedField? scheduledDepartLocalText,
    ExtractedField? arrivalAirportIata,
    ExtractedField? arrivalTerminal,
    ExtractedField? arrivalGate,
    ExtractedField? scheduledArriveLocalText,
    ExtractedField? seatNumber,
    ExtractedField? boardingGroup,
    ExtractedField? confirmationCode,
    List<FlightExtractionResultDto>? flights,
    String? extractionRunId,
    String? rawText,
    ResolvedTimeDto? resolvedDepartureTime,
    ResolvedTimeDto? resolvedArrivalTime,
  }) = _FlightExtractionResultDto;

  factory FlightExtractionResultDto.fromJson(Map<String, dynamic> json) =>
      _$FlightExtractionResultDtoFromJson(json);
}
