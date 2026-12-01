// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'trip_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_TripDto _$TripDtoFromJson(Map<String, dynamic> json) => _TripDto(
  tripId: json['tripId'] as String,
  userId: json['userId'] as String,
  cardType: json['cardType'] as String,
  createdAt: DateTime.parse(json['createdAt'] as String),
  updatedAt: DateTime.parse(json['updatedAt'] as String),
  schemaVersion: (json['schemaVersion'] as num).toInt(),
  isDeleted: json['isDeleted'] as bool,
  name: json['name'] as String?,
  destination: json['destination'] as String?,
  departureTime: json['departureTime'] == null
      ? null
      : TimeTriplet.fromJson(json['departureTime'] as Map<String, dynamic>),
  arrivalTime: json['arrivalTime'] == null
      ? null
      : TimeTriplet.fromJson(json['arrivalTime'] as Map<String, dynamic>),
  checklist: (json['checklist'] as List<dynamic>?)
      ?.map((e) => ChecklistItem.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$TripDtoToJson(_TripDto instance) => <String, dynamic>{
  'tripId': instance.tripId,
  'userId': instance.userId,
  'cardType': instance.cardType,
  'createdAt': instance.createdAt.toIso8601String(),
  'updatedAt': instance.updatedAt.toIso8601String(),
  'schemaVersion': instance.schemaVersion,
  'isDeleted': instance.isDeleted,
  'name': instance.name,
  'destination': instance.destination,
  'departureTime': instance.departureTime,
  'arrivalTime': instance.arrivalTime,
  'checklist': instance.checklist,
};

_PaginatedTripDto _$PaginatedTripDtoFromJson(Map<String, dynamic> json) =>
    _PaginatedTripDto(
      data: (json['data'] as List<dynamic>)
          .map((e) => TripDto.fromJson(e as Map<String, dynamic>))
          .toList(),
      count: (json['count'] as num).toInt(),
    );

Map<String, dynamic> _$PaginatedTripDtoToJson(_PaginatedTripDto instance) =>
    <String, dynamic>{'data': instance.data, 'count': instance.count};

_TripCreateDto _$TripCreateDtoFromJson(Map<String, dynamic> json) =>
    _TripCreateDto(
      name: json['name'] as String?,
      destination: json['destination'] as String?,
      departureTime: json['departureTime'] == null
          ? null
          : TimeTriplet.fromJson(json['departureTime'] as Map<String, dynamic>),
      arrivalTime: json['arrivalTime'] == null
          ? null
          : TimeTriplet.fromJson(json['arrivalTime'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$TripCreateDtoToJson(_TripCreateDto instance) =>
    <String, dynamic>{
      'name': instance.name,
      'destination': instance.destination,
      'departureTime': instance.departureTime,
      'arrivalTime': instance.arrivalTime,
    };

_TripUpdateDto _$TripUpdateDtoFromJson(Map<String, dynamic> json) =>
    _TripUpdateDto(
      name: json['name'] as String?,
      destination: json['destination'] as String?,
      departureTime: json['departureTime'] == null
          ? null
          : TimeTriplet.fromJson(json['departureTime'] as Map<String, dynamic>),
      arrivalTime: json['arrivalTime'] == null
          ? null
          : TimeTriplet.fromJson(json['arrivalTime'] as Map<String, dynamic>),
      checklist: (json['checklist'] as List<dynamic>?)
          ?.map((e) => ChecklistItem.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$TripUpdateDtoToJson(_TripUpdateDto instance) =>
    <String, dynamic>{
      'name': instance.name,
      'destination': instance.destination,
      'departureTime': instance.departureTime,
      'arrivalTime': instance.arrivalTime,
      'checklist': instance.checklist,
    };

_ApiResponseDto _$ApiResponseDtoFromJson(Map<String, dynamic> json) =>
    _ApiResponseDto(
      data: TripDto.fromJson(json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$ApiResponseDtoToJson(_ApiResponseDto instance) =>
    <String, dynamic>{'data': instance.data};
