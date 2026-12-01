// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'time_triplet.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_TimeTriplet _$TimeTripletFromJson(Map<String, dynamic> json) => _TimeTriplet(
  utcInstant: DateTime.parse(json['utcInstant'] as String),
  ianaTimeZone: json['ianaTimeZone'] as String,
  rawLocalText: json['rawLocalText'] as String,
  confirmedByUser: json['confirmedByUser'] as bool? ?? false,
);

Map<String, dynamic> _$TimeTripletToJson(_TimeTriplet instance) =>
    <String, dynamic>{
      'utcInstant': instance.utcInstant.toIso8601String(),
      'ianaTimeZone': instance.ianaTimeZone,
      'rawLocalText': instance.rawLocalText,
      'confirmedByUser': instance.confirmedByUser,
    };
