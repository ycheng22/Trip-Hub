// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'extraction_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ExtractedField _$ExtractedFieldFromJson(Map<String, dynamic> json) =>
    _ExtractedField(
      value: json['value'] as String?,
      confidence: (json['confidence'] as num?)?.toDouble(),
    );

Map<String, dynamic> _$ExtractedFieldToJson(_ExtractedField instance) =>
    <String, dynamic>{
      'value': instance.value,
      'confidence': instance.confidence,
    };

_ResolvedTimeDto _$ResolvedTimeDtoFromJson(Map<String, dynamic> json) =>
    _ResolvedTimeDto(
      utcInstant: json['utcInstant'] == null
          ? null
          : DateTime.parse(json['utcInstant'] as String),
      ianaTimeZone: json['ianaTimeZone'] as String?,
      rawLocalText: json['rawLocalText'] as String?,
      needsUserConfirmation: json['needsUserConfirmation'] as bool? ?? true,
    );

Map<String, dynamic> _$ResolvedTimeDtoToJson(_ResolvedTimeDto instance) =>
    <String, dynamic>{
      'utcInstant': instance.utcInstant?.toIso8601String(),
      'ianaTimeZone': instance.ianaTimeZone,
      'rawLocalText': instance.rawLocalText,
      'needsUserConfirmation': instance.needsUserConfirmation,
    };

_FlightExtractionResultDto _$FlightExtractionResultDtoFromJson(
  Map<String, dynamic> json,
) => _FlightExtractionResultDto(
  direction: json['direction'] == null
      ? null
      : ExtractedField.fromJson(json['direction'] as Map<String, dynamic>),
  airline: json['airline'] == null
      ? null
      : ExtractedField.fromJson(json['airline'] as Map<String, dynamic>),
  flightNumber: json['flightNumber'] == null
      ? null
      : ExtractedField.fromJson(json['flightNumber'] as Map<String, dynamic>),
  departureAirportIata: json['departureAirportIata'] == null
      ? null
      : ExtractedField.fromJson(
          json['departureAirportIata'] as Map<String, dynamic>,
        ),
  departureTerminal: json['departureTerminal'] == null
      ? null
      : ExtractedField.fromJson(
          json['departureTerminal'] as Map<String, dynamic>,
        ),
  departureGate: json['departureGate'] == null
      ? null
      : ExtractedField.fromJson(json['departureGate'] as Map<String, dynamic>),
  scheduledDepartLocalText: json['scheduledDepartLocalText'] == null
      ? null
      : ExtractedField.fromJson(
          json['scheduledDepartLocalText'] as Map<String, dynamic>,
        ),
  arrivalAirportIata: json['arrivalAirportIata'] == null
      ? null
      : ExtractedField.fromJson(
          json['arrivalAirportIata'] as Map<String, dynamic>,
        ),
  arrivalTerminal: json['arrivalTerminal'] == null
      ? null
      : ExtractedField.fromJson(
          json['arrivalTerminal'] as Map<String, dynamic>,
        ),
  arrivalGate: json['arrivalGate'] == null
      ? null
      : ExtractedField.fromJson(json['arrivalGate'] as Map<String, dynamic>),
  scheduledArriveLocalText: json['scheduledArriveLocalText'] == null
      ? null
      : ExtractedField.fromJson(
          json['scheduledArriveLocalText'] as Map<String, dynamic>,
        ),
  seatNumber: json['seatNumber'] == null
      ? null
      : ExtractedField.fromJson(json['seatNumber'] as Map<String, dynamic>),
  boardingGroup: json['boardingGroup'] == null
      ? null
      : ExtractedField.fromJson(json['boardingGroup'] as Map<String, dynamic>),
  confirmationCode: json['confirmationCode'] == null
      ? null
      : ExtractedField.fromJson(
          json['confirmationCode'] as Map<String, dynamic>,
        ),
  flights: (json['flights'] as List<dynamic>?)
      ?.map(
        (e) => FlightExtractionResultDto.fromJson(e as Map<String, dynamic>),
      )
      .toList(),
  extractionRunId: json['extractionRunId'] as String?,
  rawText: json['rawText'] as String?,
  resolvedDepartureTime: json['resolvedDepartureTime'] == null
      ? null
      : ResolvedTimeDto.fromJson(
          json['resolvedDepartureTime'] as Map<String, dynamic>,
        ),
  resolvedArrivalTime: json['resolvedArrivalTime'] == null
      ? null
      : ResolvedTimeDto.fromJson(
          json['resolvedArrivalTime'] as Map<String, dynamic>,
        ),
);

Map<String, dynamic> _$FlightExtractionResultDtoToJson(
  _FlightExtractionResultDto instance,
) => <String, dynamic>{
  'direction': instance.direction,
  'airline': instance.airline,
  'flightNumber': instance.flightNumber,
  'departureAirportIata': instance.departureAirportIata,
  'departureTerminal': instance.departureTerminal,
  'departureGate': instance.departureGate,
  'scheduledDepartLocalText': instance.scheduledDepartLocalText,
  'arrivalAirportIata': instance.arrivalAirportIata,
  'arrivalTerminal': instance.arrivalTerminal,
  'arrivalGate': instance.arrivalGate,
  'scheduledArriveLocalText': instance.scheduledArriveLocalText,
  'seatNumber': instance.seatNumber,
  'boardingGroup': instance.boardingGroup,
  'confirmationCode': instance.confirmationCode,
  'flights': instance.flights,
  'extractionRunId': instance.extractionRunId,
  'rawText': instance.rawText,
  'resolvedDepartureTime': instance.resolvedDepartureTime,
  'resolvedArrivalTime': instance.resolvedArrivalTime,
};
