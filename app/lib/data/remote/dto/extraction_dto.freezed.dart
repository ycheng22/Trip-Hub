// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'extraction_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ExtractedField {

 String? get value; double? get confidence;
/// Create a copy of ExtractedField
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ExtractedFieldCopyWith<ExtractedField> get copyWith => _$ExtractedFieldCopyWithImpl<ExtractedField>(this as ExtractedField, _$identity);

  /// Serializes this ExtractedField to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ExtractedField&&(identical(other.value, value) || other.value == value)&&(identical(other.confidence, confidence) || other.confidence == confidence));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,value,confidence);

@override
String toString() {
  return 'ExtractedField(value: $value, confidence: $confidence)';
}


}

/// @nodoc
abstract mixin class $ExtractedFieldCopyWith<$Res>  {
  factory $ExtractedFieldCopyWith(ExtractedField value, $Res Function(ExtractedField) _then) = _$ExtractedFieldCopyWithImpl;
@useResult
$Res call({
 String? value, double? confidence
});




}
/// @nodoc
class _$ExtractedFieldCopyWithImpl<$Res>
    implements $ExtractedFieldCopyWith<$Res> {
  _$ExtractedFieldCopyWithImpl(this._self, this._then);

  final ExtractedField _self;
  final $Res Function(ExtractedField) _then;

/// Create a copy of ExtractedField
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? value = freezed,Object? confidence = freezed,}) {
  return _then(ExtractedField(
value: freezed == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as String?,confidence: freezed == confidence ? _self.confidence : confidence // ignore: cast_nullable_to_non_nullable
as double?,
  ));
}

}


/// Adds pattern-matching-related methods to [ExtractedField].
extension ExtractedFieldPatterns on ExtractedField {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ExtractedField value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ExtractedField() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ExtractedField value)  $default,){
final _that = this;
switch (_that) {
case _ExtractedField():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ExtractedField value)?  $default,){
final _that = this;
switch (_that) {
case _ExtractedField() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? value,  double? confidence)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ExtractedField() when $default != null:
return $default(_that.value,_that.confidence);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? value,  double? confidence)  $default,) {final _that = this;
switch (_that) {
case _ExtractedField():
return $default(_that.value,_that.confidence);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? value,  double? confidence)?  $default,) {final _that = this;
switch (_that) {
case _ExtractedField() when $default != null:
return $default(_that.value,_that.confidence);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ExtractedField implements ExtractedField {
  const _ExtractedField({this.value, this.confidence});
  factory _ExtractedField.fromJson(Map<String, dynamic> json) => _$ExtractedFieldFromJson(json);

@override final  String? value;
@override final  double? confidence;

/// Create a copy of ExtractedField
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ExtractedFieldCopyWith<_ExtractedField> get copyWith => __$ExtractedFieldCopyWithImpl<_ExtractedField>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ExtractedFieldToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ExtractedField&&(identical(other.value, value) || other.value == value)&&(identical(other.confidence, confidence) || other.confidence == confidence));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,value,confidence);

@override
String toString() {
  return 'ExtractedField(value: $value, confidence: $confidence)';
}


}

/// @nodoc
abstract mixin class _$ExtractedFieldCopyWith<$Res> implements $ExtractedFieldCopyWith<$Res> {
  factory _$ExtractedFieldCopyWith(_ExtractedField value, $Res Function(_ExtractedField) _then) = __$ExtractedFieldCopyWithImpl;
@override @useResult
$Res call({
 String? value, double? confidence
});




}
/// @nodoc
class __$ExtractedFieldCopyWithImpl<$Res>
    implements _$ExtractedFieldCopyWith<$Res> {
  __$ExtractedFieldCopyWithImpl(this._self, this._then);

  final _ExtractedField _self;
  final $Res Function(_ExtractedField) _then;

/// Create a copy of ExtractedField
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? value = freezed,Object? confidence = freezed,}) {
  return _then(_ExtractedField(
value: freezed == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as String?,confidence: freezed == confidence ? _self.confidence : confidence // ignore: cast_nullable_to_non_nullable
as double?,
  ));
}


}


/// @nodoc
mixin _$ResolvedTimeDto {

 DateTime? get utcInstant; String? get ianaTimeZone; String? get rawLocalText; bool get needsUserConfirmation;
/// Create a copy of ResolvedTimeDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ResolvedTimeDtoCopyWith<ResolvedTimeDto> get copyWith => _$ResolvedTimeDtoCopyWithImpl<ResolvedTimeDto>(this as ResolvedTimeDto, _$identity);

  /// Serializes this ResolvedTimeDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ResolvedTimeDto&&(identical(other.utcInstant, utcInstant) || other.utcInstant == utcInstant)&&(identical(other.ianaTimeZone, ianaTimeZone) || other.ianaTimeZone == ianaTimeZone)&&(identical(other.rawLocalText, rawLocalText) || other.rawLocalText == rawLocalText)&&(identical(other.needsUserConfirmation, needsUserConfirmation) || other.needsUserConfirmation == needsUserConfirmation));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,utcInstant,ianaTimeZone,rawLocalText,needsUserConfirmation);

@override
String toString() {
  return 'ResolvedTimeDto(utcInstant: $utcInstant, ianaTimeZone: $ianaTimeZone, rawLocalText: $rawLocalText, needsUserConfirmation: $needsUserConfirmation)';
}


}

/// @nodoc
abstract mixin class $ResolvedTimeDtoCopyWith<$Res>  {
  factory $ResolvedTimeDtoCopyWith(ResolvedTimeDto value, $Res Function(ResolvedTimeDto) _then) = _$ResolvedTimeDtoCopyWithImpl;
@useResult
$Res call({
 DateTime? utcInstant, String? ianaTimeZone, String? rawLocalText, bool needsUserConfirmation
});




}
/// @nodoc
class _$ResolvedTimeDtoCopyWithImpl<$Res>
    implements $ResolvedTimeDtoCopyWith<$Res> {
  _$ResolvedTimeDtoCopyWithImpl(this._self, this._then);

  final ResolvedTimeDto _self;
  final $Res Function(ResolvedTimeDto) _then;

/// Create a copy of ResolvedTimeDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? utcInstant = freezed,Object? ianaTimeZone = freezed,Object? rawLocalText = freezed,Object? needsUserConfirmation = null,}) {
  return _then(ResolvedTimeDto(
utcInstant: freezed == utcInstant ? _self.utcInstant : utcInstant // ignore: cast_nullable_to_non_nullable
as DateTime?,ianaTimeZone: freezed == ianaTimeZone ? _self.ianaTimeZone : ianaTimeZone // ignore: cast_nullable_to_non_nullable
as String?,rawLocalText: freezed == rawLocalText ? _self.rawLocalText : rawLocalText // ignore: cast_nullable_to_non_nullable
as String?,needsUserConfirmation: null == needsUserConfirmation ? _self.needsUserConfirmation : needsUserConfirmation // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [ResolvedTimeDto].
extension ResolvedTimeDtoPatterns on ResolvedTimeDto {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ResolvedTimeDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ResolvedTimeDto() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ResolvedTimeDto value)  $default,){
final _that = this;
switch (_that) {
case _ResolvedTimeDto():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ResolvedTimeDto value)?  $default,){
final _that = this;
switch (_that) {
case _ResolvedTimeDto() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( DateTime? utcInstant,  String? ianaTimeZone,  String? rawLocalText,  bool needsUserConfirmation)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ResolvedTimeDto() when $default != null:
return $default(_that.utcInstant,_that.ianaTimeZone,_that.rawLocalText,_that.needsUserConfirmation);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( DateTime? utcInstant,  String? ianaTimeZone,  String? rawLocalText,  bool needsUserConfirmation)  $default,) {final _that = this;
switch (_that) {
case _ResolvedTimeDto():
return $default(_that.utcInstant,_that.ianaTimeZone,_that.rawLocalText,_that.needsUserConfirmation);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( DateTime? utcInstant,  String? ianaTimeZone,  String? rawLocalText,  bool needsUserConfirmation)?  $default,) {final _that = this;
switch (_that) {
case _ResolvedTimeDto() when $default != null:
return $default(_that.utcInstant,_that.ianaTimeZone,_that.rawLocalText,_that.needsUserConfirmation);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ResolvedTimeDto implements ResolvedTimeDto {
  const _ResolvedTimeDto({this.utcInstant, this.ianaTimeZone, this.rawLocalText, this.needsUserConfirmation = true});
  factory _ResolvedTimeDto.fromJson(Map<String, dynamic> json) => _$ResolvedTimeDtoFromJson(json);

@override final  DateTime? utcInstant;
@override final  String? ianaTimeZone;
@override final  String? rawLocalText;
@override@JsonKey() final  bool needsUserConfirmation;

/// Create a copy of ResolvedTimeDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ResolvedTimeDtoCopyWith<_ResolvedTimeDto> get copyWith => __$ResolvedTimeDtoCopyWithImpl<_ResolvedTimeDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ResolvedTimeDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ResolvedTimeDto&&(identical(other.utcInstant, utcInstant) || other.utcInstant == utcInstant)&&(identical(other.ianaTimeZone, ianaTimeZone) || other.ianaTimeZone == ianaTimeZone)&&(identical(other.rawLocalText, rawLocalText) || other.rawLocalText == rawLocalText)&&(identical(other.needsUserConfirmation, needsUserConfirmation) || other.needsUserConfirmation == needsUserConfirmation));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,utcInstant,ianaTimeZone,rawLocalText,needsUserConfirmation);

@override
String toString() {
  return 'ResolvedTimeDto(utcInstant: $utcInstant, ianaTimeZone: $ianaTimeZone, rawLocalText: $rawLocalText, needsUserConfirmation: $needsUserConfirmation)';
}


}

/// @nodoc
abstract mixin class _$ResolvedTimeDtoCopyWith<$Res> implements $ResolvedTimeDtoCopyWith<$Res> {
  factory _$ResolvedTimeDtoCopyWith(_ResolvedTimeDto value, $Res Function(_ResolvedTimeDto) _then) = __$ResolvedTimeDtoCopyWithImpl;
@override @useResult
$Res call({
 DateTime? utcInstant, String? ianaTimeZone, String? rawLocalText, bool needsUserConfirmation
});




}
/// @nodoc
class __$ResolvedTimeDtoCopyWithImpl<$Res>
    implements _$ResolvedTimeDtoCopyWith<$Res> {
  __$ResolvedTimeDtoCopyWithImpl(this._self, this._then);

  final _ResolvedTimeDto _self;
  final $Res Function(_ResolvedTimeDto) _then;

/// Create a copy of ResolvedTimeDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? utcInstant = freezed,Object? ianaTimeZone = freezed,Object? rawLocalText = freezed,Object? needsUserConfirmation = null,}) {
  return _then(_ResolvedTimeDto(
utcInstant: freezed == utcInstant ? _self.utcInstant : utcInstant // ignore: cast_nullable_to_non_nullable
as DateTime?,ianaTimeZone: freezed == ianaTimeZone ? _self.ianaTimeZone : ianaTimeZone // ignore: cast_nullable_to_non_nullable
as String?,rawLocalText: freezed == rawLocalText ? _self.rawLocalText : rawLocalText // ignore: cast_nullable_to_non_nullable
as String?,needsUserConfirmation: null == needsUserConfirmation ? _self.needsUserConfirmation : needsUserConfirmation // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}


/// @nodoc
mixin _$FlightExtractionResultDto {

 ExtractedField? get direction; ExtractedField? get airline; ExtractedField? get flightNumber; ExtractedField? get departureAirportIata; ExtractedField? get departureTerminal; ExtractedField? get departureGate; ExtractedField? get scheduledDepartLocalText; ExtractedField? get arrivalAirportIata; ExtractedField? get arrivalTerminal; ExtractedField? get arrivalGate; ExtractedField? get scheduledArriveLocalText; ExtractedField? get seatNumber; ExtractedField? get boardingGroup; ExtractedField? get confirmationCode; List<FlightExtractionResultDto>? get flights; String? get extractionRunId; String? get rawText; ResolvedTimeDto? get resolvedDepartureTime; ResolvedTimeDto? get resolvedArrivalTime;
/// Create a copy of FlightExtractionResultDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FlightExtractionResultDtoCopyWith<FlightExtractionResultDto> get copyWith => _$FlightExtractionResultDtoCopyWithImpl<FlightExtractionResultDto>(this as FlightExtractionResultDto, _$identity);

  /// Serializes this FlightExtractionResultDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FlightExtractionResultDto&&(identical(other.direction, direction) || other.direction == direction)&&(identical(other.airline, airline) || other.airline == airline)&&(identical(other.flightNumber, flightNumber) || other.flightNumber == flightNumber)&&(identical(other.departureAirportIata, departureAirportIata) || other.departureAirportIata == departureAirportIata)&&(identical(other.departureTerminal, departureTerminal) || other.departureTerminal == departureTerminal)&&(identical(other.departureGate, departureGate) || other.departureGate == departureGate)&&(identical(other.scheduledDepartLocalText, scheduledDepartLocalText) || other.scheduledDepartLocalText == scheduledDepartLocalText)&&(identical(other.arrivalAirportIata, arrivalAirportIata) || other.arrivalAirportIata == arrivalAirportIata)&&(identical(other.arrivalTerminal, arrivalTerminal) || other.arrivalTerminal == arrivalTerminal)&&(identical(other.arrivalGate, arrivalGate) || other.arrivalGate == arrivalGate)&&(identical(other.scheduledArriveLocalText, scheduledArriveLocalText) || other.scheduledArriveLocalText == scheduledArriveLocalText)&&(identical(other.seatNumber, seatNumber) || other.seatNumber == seatNumber)&&(identical(other.boardingGroup, boardingGroup) || other.boardingGroup == boardingGroup)&&(identical(other.confirmationCode, confirmationCode) || other.confirmationCode == confirmationCode)&&const DeepCollectionEquality().equals(other.flights, flights)&&(identical(other.extractionRunId, extractionRunId) || other.extractionRunId == extractionRunId)&&(identical(other.rawText, rawText) || other.rawText == rawText)&&(identical(other.resolvedDepartureTime, resolvedDepartureTime) || other.resolvedDepartureTime == resolvedDepartureTime)&&(identical(other.resolvedArrivalTime, resolvedArrivalTime) || other.resolvedArrivalTime == resolvedArrivalTime));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hashAll([runtimeType,direction,airline,flightNumber,departureAirportIata,departureTerminal,departureGate,scheduledDepartLocalText,arrivalAirportIata,arrivalTerminal,arrivalGate,scheduledArriveLocalText,seatNumber,boardingGroup,confirmationCode,const DeepCollectionEquality().hash(flights),extractionRunId,rawText,resolvedDepartureTime,resolvedArrivalTime]);

@override
String toString() {
  return 'FlightExtractionResultDto(direction: $direction, airline: $airline, flightNumber: $flightNumber, departureAirportIata: $departureAirportIata, departureTerminal: $departureTerminal, departureGate: $departureGate, scheduledDepartLocalText: $scheduledDepartLocalText, arrivalAirportIata: $arrivalAirportIata, arrivalTerminal: $arrivalTerminal, arrivalGate: $arrivalGate, scheduledArriveLocalText: $scheduledArriveLocalText, seatNumber: $seatNumber, boardingGroup: $boardingGroup, confirmationCode: $confirmationCode, flights: $flights, extractionRunId: $extractionRunId, rawText: $rawText, resolvedDepartureTime: $resolvedDepartureTime, resolvedArrivalTime: $resolvedArrivalTime)';
}


}

/// @nodoc
abstract mixin class $FlightExtractionResultDtoCopyWith<$Res>  {
  factory $FlightExtractionResultDtoCopyWith(FlightExtractionResultDto value, $Res Function(FlightExtractionResultDto) _then) = _$FlightExtractionResultDtoCopyWithImpl;
@useResult
$Res call({
 ExtractedField? direction, ExtractedField? airline, ExtractedField? flightNumber, ExtractedField? departureAirportIata, ExtractedField? departureTerminal, ExtractedField? departureGate, ExtractedField? scheduledDepartLocalText, ExtractedField? arrivalAirportIata, ExtractedField? arrivalTerminal, ExtractedField? arrivalGate, ExtractedField? scheduledArriveLocalText, ExtractedField? seatNumber, ExtractedField? boardingGroup, ExtractedField? confirmationCode, List<FlightExtractionResultDto>? flights, String? extractionRunId, String? rawText, ResolvedTimeDto? resolvedDepartureTime, ResolvedTimeDto? resolvedArrivalTime
});


$ExtractedFieldCopyWith<$Res>? get direction;$ExtractedFieldCopyWith<$Res>? get airline;$ExtractedFieldCopyWith<$Res>? get flightNumber;$ExtractedFieldCopyWith<$Res>? get departureAirportIata;$ExtractedFieldCopyWith<$Res>? get departureTerminal;$ExtractedFieldCopyWith<$Res>? get departureGate;$ExtractedFieldCopyWith<$Res>? get scheduledDepartLocalText;$ExtractedFieldCopyWith<$Res>? get arrivalAirportIata;$ExtractedFieldCopyWith<$Res>? get arrivalTerminal;$ExtractedFieldCopyWith<$Res>? get arrivalGate;$ExtractedFieldCopyWith<$Res>? get scheduledArriveLocalText;$ExtractedFieldCopyWith<$Res>? get seatNumber;$ExtractedFieldCopyWith<$Res>? get boardingGroup;$ExtractedFieldCopyWith<$Res>? get confirmationCode;$ResolvedTimeDtoCopyWith<$Res>? get resolvedDepartureTime;$ResolvedTimeDtoCopyWith<$Res>? get resolvedArrivalTime;

}
/// @nodoc
class _$FlightExtractionResultDtoCopyWithImpl<$Res>
    implements $FlightExtractionResultDtoCopyWith<$Res> {
  _$FlightExtractionResultDtoCopyWithImpl(this._self, this._then);

  final FlightExtractionResultDto _self;
  final $Res Function(FlightExtractionResultDto) _then;

/// Create a copy of FlightExtractionResultDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? direction = freezed,Object? airline = freezed,Object? flightNumber = freezed,Object? departureAirportIata = freezed,Object? departureTerminal = freezed,Object? departureGate = freezed,Object? scheduledDepartLocalText = freezed,Object? arrivalAirportIata = freezed,Object? arrivalTerminal = freezed,Object? arrivalGate = freezed,Object? scheduledArriveLocalText = freezed,Object? seatNumber = freezed,Object? boardingGroup = freezed,Object? confirmationCode = freezed,Object? flights = freezed,Object? extractionRunId = freezed,Object? rawText = freezed,Object? resolvedDepartureTime = freezed,Object? resolvedArrivalTime = freezed,}) {
  return _then(FlightExtractionResultDto(
direction: freezed == direction ? _self.direction : direction // ignore: cast_nullable_to_non_nullable
as ExtractedField?,airline: freezed == airline ? _self.airline : airline // ignore: cast_nullable_to_non_nullable
as ExtractedField?,flightNumber: freezed == flightNumber ? _self.flightNumber : flightNumber // ignore: cast_nullable_to_non_nullable
as ExtractedField?,departureAirportIata: freezed == departureAirportIata ? _self.departureAirportIata : departureAirportIata // ignore: cast_nullable_to_non_nullable
as ExtractedField?,departureTerminal: freezed == departureTerminal ? _self.departureTerminal : departureTerminal // ignore: cast_nullable_to_non_nullable
as ExtractedField?,departureGate: freezed == departureGate ? _self.departureGate : departureGate // ignore: cast_nullable_to_non_nullable
as ExtractedField?,scheduledDepartLocalText: freezed == scheduledDepartLocalText ? _self.scheduledDepartLocalText : scheduledDepartLocalText // ignore: cast_nullable_to_non_nullable
as ExtractedField?,arrivalAirportIata: freezed == arrivalAirportIata ? _self.arrivalAirportIata : arrivalAirportIata // ignore: cast_nullable_to_non_nullable
as ExtractedField?,arrivalTerminal: freezed == arrivalTerminal ? _self.arrivalTerminal : arrivalTerminal // ignore: cast_nullable_to_non_nullable
as ExtractedField?,arrivalGate: freezed == arrivalGate ? _self.arrivalGate : arrivalGate // ignore: cast_nullable_to_non_nullable
as ExtractedField?,scheduledArriveLocalText: freezed == scheduledArriveLocalText ? _self.scheduledArriveLocalText : scheduledArriveLocalText // ignore: cast_nullable_to_non_nullable
as ExtractedField?,seatNumber: freezed == seatNumber ? _self.seatNumber : seatNumber // ignore: cast_nullable_to_non_nullable
as ExtractedField?,boardingGroup: freezed == boardingGroup ? _self.boardingGroup : boardingGroup // ignore: cast_nullable_to_non_nullable
as ExtractedField?,confirmationCode: freezed == confirmationCode ? _self.confirmationCode : confirmationCode // ignore: cast_nullable_to_non_nullable
as ExtractedField?,flights: freezed == flights ? _self.flights : flights // ignore: cast_nullable_to_non_nullable
as List<FlightExtractionResultDto>?,extractionRunId: freezed == extractionRunId ? _self.extractionRunId : extractionRunId // ignore: cast_nullable_to_non_nullable
as String?,rawText: freezed == rawText ? _self.rawText : rawText // ignore: cast_nullable_to_non_nullable
as String?,resolvedDepartureTime: freezed == resolvedDepartureTime ? _self.resolvedDepartureTime : resolvedDepartureTime // ignore: cast_nullable_to_non_nullable
as ResolvedTimeDto?,resolvedArrivalTime: freezed == resolvedArrivalTime ? _self.resolvedArrivalTime : resolvedArrivalTime // ignore: cast_nullable_to_non_nullable
as ResolvedTimeDto?,
  ));
}
/// Create a copy of FlightExtractionResultDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ExtractedFieldCopyWith<$Res>? get direction {
    if (_self.direction == null) {
    return null;
  }

  return $ExtractedFieldCopyWith<$Res>(_self.direction!, (value) {
    return _then(_self.copyWith(direction: value));
  });
}/// Create a copy of FlightExtractionResultDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ExtractedFieldCopyWith<$Res>? get airline {
    if (_self.airline == null) {
    return null;
  }

  return $ExtractedFieldCopyWith<$Res>(_self.airline!, (value) {
    return _then(_self.copyWith(airline: value));
  });
}/// Create a copy of FlightExtractionResultDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ExtractedFieldCopyWith<$Res>? get flightNumber {
    if (_self.flightNumber == null) {
    return null;
  }

  return $ExtractedFieldCopyWith<$Res>(_self.flightNumber!, (value) {
    return _then(_self.copyWith(flightNumber: value));
  });
}/// Create a copy of FlightExtractionResultDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ExtractedFieldCopyWith<$Res>? get departureAirportIata {
    if (_self.departureAirportIata == null) {
    return null;
  }

  return $ExtractedFieldCopyWith<$Res>(_self.departureAirportIata!, (value) {
    return _then(_self.copyWith(departureAirportIata: value));
  });
}/// Create a copy of FlightExtractionResultDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ExtractedFieldCopyWith<$Res>? get departureTerminal {
    if (_self.departureTerminal == null) {
    return null;
  }

  return $ExtractedFieldCopyWith<$Res>(_self.departureTerminal!, (value) {
    return _then(_self.copyWith(departureTerminal: value));
  });
}/// Create a copy of FlightExtractionResultDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ExtractedFieldCopyWith<$Res>? get departureGate {
    if (_self.departureGate == null) {
    return null;
  }

  return $ExtractedFieldCopyWith<$Res>(_self.departureGate!, (value) {
    return _then(_self.copyWith(departureGate: value));
  });
}/// Create a copy of FlightExtractionResultDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ExtractedFieldCopyWith<$Res>? get scheduledDepartLocalText {
    if (_self.scheduledDepartLocalText == null) {
    return null;
  }

  return $ExtractedFieldCopyWith<$Res>(_self.scheduledDepartLocalText!, (value) {
    return _then(_self.copyWith(scheduledDepartLocalText: value));
  });
}/// Create a copy of FlightExtractionResultDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ExtractedFieldCopyWith<$Res>? get arrivalAirportIata {
    if (_self.arrivalAirportIata == null) {
    return null;
  }

  return $ExtractedFieldCopyWith<$Res>(_self.arrivalAirportIata!, (value) {
    return _then(_self.copyWith(arrivalAirportIata: value));
  });
}/// Create a copy of FlightExtractionResultDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ExtractedFieldCopyWith<$Res>? get arrivalTerminal {
    if (_self.arrivalTerminal == null) {
    return null;
  }

  return $ExtractedFieldCopyWith<$Res>(_self.arrivalTerminal!, (value) {
    return _then(_self.copyWith(arrivalTerminal: value));
  });
}/// Create a copy of FlightExtractionResultDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ExtractedFieldCopyWith<$Res>? get arrivalGate {
    if (_self.arrivalGate == null) {
    return null;
  }

  return $ExtractedFieldCopyWith<$Res>(_self.arrivalGate!, (value) {
    return _then(_self.copyWith(arrivalGate: value));
  });
}/// Create a copy of FlightExtractionResultDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ExtractedFieldCopyWith<$Res>? get scheduledArriveLocalText {
    if (_self.scheduledArriveLocalText == null) {
    return null;
  }

  return $ExtractedFieldCopyWith<$Res>(_self.scheduledArriveLocalText!, (value) {
    return _then(_self.copyWith(scheduledArriveLocalText: value));
  });
}/// Create a copy of FlightExtractionResultDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ExtractedFieldCopyWith<$Res>? get seatNumber {
    if (_self.seatNumber == null) {
    return null;
  }

  return $ExtractedFieldCopyWith<$Res>(_self.seatNumber!, (value) {
    return _then(_self.copyWith(seatNumber: value));
  });
}/// Create a copy of FlightExtractionResultDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ExtractedFieldCopyWith<$Res>? get boardingGroup {
    if (_self.boardingGroup == null) {
    return null;
  }

  return $ExtractedFieldCopyWith<$Res>(_self.boardingGroup!, (value) {
    return _then(_self.copyWith(boardingGroup: value));
  });
}/// Create a copy of FlightExtractionResultDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ExtractedFieldCopyWith<$Res>? get confirmationCode {
    if (_self.confirmationCode == null) {
    return null;
  }

  return $ExtractedFieldCopyWith<$Res>(_self.confirmationCode!, (value) {
    return _then(_self.copyWith(confirmationCode: value));
  });
}/// Create a copy of FlightExtractionResultDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ResolvedTimeDtoCopyWith<$Res>? get resolvedDepartureTime {
    if (_self.resolvedDepartureTime == null) {
    return null;
  }

  return $ResolvedTimeDtoCopyWith<$Res>(_self.resolvedDepartureTime!, (value) {
    return _then(_self.copyWith(resolvedDepartureTime: value));
  });
}/// Create a copy of FlightExtractionResultDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ResolvedTimeDtoCopyWith<$Res>? get resolvedArrivalTime {
    if (_self.resolvedArrivalTime == null) {
    return null;
  }

  return $ResolvedTimeDtoCopyWith<$Res>(_self.resolvedArrivalTime!, (value) {
    return _then(_self.copyWith(resolvedArrivalTime: value));
  });
}
}


/// Adds pattern-matching-related methods to [FlightExtractionResultDto].
extension FlightExtractionResultDtoPatterns on FlightExtractionResultDto {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _FlightExtractionResultDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _FlightExtractionResultDto() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _FlightExtractionResultDto value)  $default,){
final _that = this;
switch (_that) {
case _FlightExtractionResultDto():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _FlightExtractionResultDto value)?  $default,){
final _that = this;
switch (_that) {
case _FlightExtractionResultDto() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( ExtractedField? direction,  ExtractedField? airline,  ExtractedField? flightNumber,  ExtractedField? departureAirportIata,  ExtractedField? departureTerminal,  ExtractedField? departureGate,  ExtractedField? scheduledDepartLocalText,  ExtractedField? arrivalAirportIata,  ExtractedField? arrivalTerminal,  ExtractedField? arrivalGate,  ExtractedField? scheduledArriveLocalText,  ExtractedField? seatNumber,  ExtractedField? boardingGroup,  ExtractedField? confirmationCode,  List<FlightExtractionResultDto>? flights,  String? extractionRunId,  String? rawText,  ResolvedTimeDto? resolvedDepartureTime,  ResolvedTimeDto? resolvedArrivalTime)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _FlightExtractionResultDto() when $default != null:
return $default(_that.direction,_that.airline,_that.flightNumber,_that.departureAirportIata,_that.departureTerminal,_that.departureGate,_that.scheduledDepartLocalText,_that.arrivalAirportIata,_that.arrivalTerminal,_that.arrivalGate,_that.scheduledArriveLocalText,_that.seatNumber,_that.boardingGroup,_that.confirmationCode,_that.flights,_that.extractionRunId,_that.rawText,_that.resolvedDepartureTime,_that.resolvedArrivalTime);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( ExtractedField? direction,  ExtractedField? airline,  ExtractedField? flightNumber,  ExtractedField? departureAirportIata,  ExtractedField? departureTerminal,  ExtractedField? departureGate,  ExtractedField? scheduledDepartLocalText,  ExtractedField? arrivalAirportIata,  ExtractedField? arrivalTerminal,  ExtractedField? arrivalGate,  ExtractedField? scheduledArriveLocalText,  ExtractedField? seatNumber,  ExtractedField? boardingGroup,  ExtractedField? confirmationCode,  List<FlightExtractionResultDto>? flights,  String? extractionRunId,  String? rawText,  ResolvedTimeDto? resolvedDepartureTime,  ResolvedTimeDto? resolvedArrivalTime)  $default,) {final _that = this;
switch (_that) {
case _FlightExtractionResultDto():
return $default(_that.direction,_that.airline,_that.flightNumber,_that.departureAirportIata,_that.departureTerminal,_that.departureGate,_that.scheduledDepartLocalText,_that.arrivalAirportIata,_that.arrivalTerminal,_that.arrivalGate,_that.scheduledArriveLocalText,_that.seatNumber,_that.boardingGroup,_that.confirmationCode,_that.flights,_that.extractionRunId,_that.rawText,_that.resolvedDepartureTime,_that.resolvedArrivalTime);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( ExtractedField? direction,  ExtractedField? airline,  ExtractedField? flightNumber,  ExtractedField? departureAirportIata,  ExtractedField? departureTerminal,  ExtractedField? departureGate,  ExtractedField? scheduledDepartLocalText,  ExtractedField? arrivalAirportIata,  ExtractedField? arrivalTerminal,  ExtractedField? arrivalGate,  ExtractedField? scheduledArriveLocalText,  ExtractedField? seatNumber,  ExtractedField? boardingGroup,  ExtractedField? confirmationCode,  List<FlightExtractionResultDto>? flights,  String? extractionRunId,  String? rawText,  ResolvedTimeDto? resolvedDepartureTime,  ResolvedTimeDto? resolvedArrivalTime)?  $default,) {final _that = this;
switch (_that) {
case _FlightExtractionResultDto() when $default != null:
return $default(_that.direction,_that.airline,_that.flightNumber,_that.departureAirportIata,_that.departureTerminal,_that.departureGate,_that.scheduledDepartLocalText,_that.arrivalAirportIata,_that.arrivalTerminal,_that.arrivalGate,_that.scheduledArriveLocalText,_that.seatNumber,_that.boardingGroup,_that.confirmationCode,_that.flights,_that.extractionRunId,_that.rawText,_that.resolvedDepartureTime,_that.resolvedArrivalTime);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _FlightExtractionResultDto implements FlightExtractionResultDto {
  const _FlightExtractionResultDto({this.direction, this.airline, this.flightNumber, this.departureAirportIata, this.departureTerminal, this.departureGate, this.scheduledDepartLocalText, this.arrivalAirportIata, this.arrivalTerminal, this.arrivalGate, this.scheduledArriveLocalText, this.seatNumber, this.boardingGroup, this.confirmationCode,  List<FlightExtractionResultDto>? flights, this.extractionRunId, this.rawText, this.resolvedDepartureTime, this.resolvedArrivalTime}): _flights = flights;
  factory _FlightExtractionResultDto.fromJson(Map<String, dynamic> json) => _$FlightExtractionResultDtoFromJson(json);

@override final  ExtractedField? direction;
@override final  ExtractedField? airline;
@override final  ExtractedField? flightNumber;
@override final  ExtractedField? departureAirportIata;
@override final  ExtractedField? departureTerminal;
@override final  ExtractedField? departureGate;
@override final  ExtractedField? scheduledDepartLocalText;
@override final  ExtractedField? arrivalAirportIata;
@override final  ExtractedField? arrivalTerminal;
@override final  ExtractedField? arrivalGate;
@override final  ExtractedField? scheduledArriveLocalText;
@override final  ExtractedField? seatNumber;
@override final  ExtractedField? boardingGroup;
@override final  ExtractedField? confirmationCode;
 final  List<FlightExtractionResultDto>? _flights;
@override List<FlightExtractionResultDto>? get flights {
  final value = _flights;
  if (value == null) return null;
  if (_flights is EqualUnmodifiableListView) return _flights;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

@override final  String? extractionRunId;
@override final  String? rawText;
@override final  ResolvedTimeDto? resolvedDepartureTime;
@override final  ResolvedTimeDto? resolvedArrivalTime;

/// Create a copy of FlightExtractionResultDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FlightExtractionResultDtoCopyWith<_FlightExtractionResultDto> get copyWith => __$FlightExtractionResultDtoCopyWithImpl<_FlightExtractionResultDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$FlightExtractionResultDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _FlightExtractionResultDto&&(identical(other.direction, direction) || other.direction == direction)&&(identical(other.airline, airline) || other.airline == airline)&&(identical(other.flightNumber, flightNumber) || other.flightNumber == flightNumber)&&(identical(other.departureAirportIata, departureAirportIata) || other.departureAirportIata == departureAirportIata)&&(identical(other.departureTerminal, departureTerminal) || other.departureTerminal == departureTerminal)&&(identical(other.departureGate, departureGate) || other.departureGate == departureGate)&&(identical(other.scheduledDepartLocalText, scheduledDepartLocalText) || other.scheduledDepartLocalText == scheduledDepartLocalText)&&(identical(other.arrivalAirportIata, arrivalAirportIata) || other.arrivalAirportIata == arrivalAirportIata)&&(identical(other.arrivalTerminal, arrivalTerminal) || other.arrivalTerminal == arrivalTerminal)&&(identical(other.arrivalGate, arrivalGate) || other.arrivalGate == arrivalGate)&&(identical(other.scheduledArriveLocalText, scheduledArriveLocalText) || other.scheduledArriveLocalText == scheduledArriveLocalText)&&(identical(other.seatNumber, seatNumber) || other.seatNumber == seatNumber)&&(identical(other.boardingGroup, boardingGroup) || other.boardingGroup == boardingGroup)&&(identical(other.confirmationCode, confirmationCode) || other.confirmationCode == confirmationCode)&&const DeepCollectionEquality().equals(other._flights, _flights)&&(identical(other.extractionRunId, extractionRunId) || other.extractionRunId == extractionRunId)&&(identical(other.rawText, rawText) || other.rawText == rawText)&&(identical(other.resolvedDepartureTime, resolvedDepartureTime) || other.resolvedDepartureTime == resolvedDepartureTime)&&(identical(other.resolvedArrivalTime, resolvedArrivalTime) || other.resolvedArrivalTime == resolvedArrivalTime));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hashAll([runtimeType,direction,airline,flightNumber,departureAirportIata,departureTerminal,departureGate,scheduledDepartLocalText,arrivalAirportIata,arrivalTerminal,arrivalGate,scheduledArriveLocalText,seatNumber,boardingGroup,confirmationCode,const DeepCollectionEquality().hash(_flights),extractionRunId,rawText,resolvedDepartureTime,resolvedArrivalTime]);

@override
String toString() {
  return 'FlightExtractionResultDto(direction: $direction, airline: $airline, flightNumber: $flightNumber, departureAirportIata: $departureAirportIata, departureTerminal: $departureTerminal, departureGate: $departureGate, scheduledDepartLocalText: $scheduledDepartLocalText, arrivalAirportIata: $arrivalAirportIata, arrivalTerminal: $arrivalTerminal, arrivalGate: $arrivalGate, scheduledArriveLocalText: $scheduledArriveLocalText, seatNumber: $seatNumber, boardingGroup: $boardingGroup, confirmationCode: $confirmationCode, flights: $flights, extractionRunId: $extractionRunId, rawText: $rawText, resolvedDepartureTime: $resolvedDepartureTime, resolvedArrivalTime: $resolvedArrivalTime)';
}


}

/// @nodoc
abstract mixin class _$FlightExtractionResultDtoCopyWith<$Res> implements $FlightExtractionResultDtoCopyWith<$Res> {
  factory _$FlightExtractionResultDtoCopyWith(_FlightExtractionResultDto value, $Res Function(_FlightExtractionResultDto) _then) = __$FlightExtractionResultDtoCopyWithImpl;
@override @useResult
$Res call({
 ExtractedField? direction, ExtractedField? airline, ExtractedField? flightNumber, ExtractedField? departureAirportIata, ExtractedField? departureTerminal, ExtractedField? departureGate, ExtractedField? scheduledDepartLocalText, ExtractedField? arrivalAirportIata, ExtractedField? arrivalTerminal, ExtractedField? arrivalGate, ExtractedField? scheduledArriveLocalText, ExtractedField? seatNumber, ExtractedField? boardingGroup, ExtractedField? confirmationCode, List<FlightExtractionResultDto>? flights, String? extractionRunId, String? rawText, ResolvedTimeDto? resolvedDepartureTime, ResolvedTimeDto? resolvedArrivalTime
});


@override $ExtractedFieldCopyWith<$Res>? get direction;@override $ExtractedFieldCopyWith<$Res>? get airline;@override $ExtractedFieldCopyWith<$Res>? get flightNumber;@override $ExtractedFieldCopyWith<$Res>? get departureAirportIata;@override $ExtractedFieldCopyWith<$Res>? get departureTerminal;@override $ExtractedFieldCopyWith<$Res>? get departureGate;@override $ExtractedFieldCopyWith<$Res>? get scheduledDepartLocalText;@override $ExtractedFieldCopyWith<$Res>? get arrivalAirportIata;@override $ExtractedFieldCopyWith<$Res>? get arrivalTerminal;@override $ExtractedFieldCopyWith<$Res>? get arrivalGate;@override $ExtractedFieldCopyWith<$Res>? get scheduledArriveLocalText;@override $ExtractedFieldCopyWith<$Res>? get seatNumber;@override $ExtractedFieldCopyWith<$Res>? get boardingGroup;@override $ExtractedFieldCopyWith<$Res>? get confirmationCode;@override $ResolvedTimeDtoCopyWith<$Res>? get resolvedDepartureTime;@override $ResolvedTimeDtoCopyWith<$Res>? get resolvedArrivalTime;

}
/// @nodoc
class __$FlightExtractionResultDtoCopyWithImpl<$Res>
    implements _$FlightExtractionResultDtoCopyWith<$Res> {
  __$FlightExtractionResultDtoCopyWithImpl(this._self, this._then);

  final _FlightExtractionResultDto _self;
  final $Res Function(_FlightExtractionResultDto) _then;

/// Create a copy of FlightExtractionResultDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? direction = freezed,Object? airline = freezed,Object? flightNumber = freezed,Object? departureAirportIata = freezed,Object? departureTerminal = freezed,Object? departureGate = freezed,Object? scheduledDepartLocalText = freezed,Object? arrivalAirportIata = freezed,Object? arrivalTerminal = freezed,Object? arrivalGate = freezed,Object? scheduledArriveLocalText = freezed,Object? seatNumber = freezed,Object? boardingGroup = freezed,Object? confirmationCode = freezed,Object? flights = freezed,Object? extractionRunId = freezed,Object? rawText = freezed,Object? resolvedDepartureTime = freezed,Object? resolvedArrivalTime = freezed,}) {
  return _then(_FlightExtractionResultDto(
direction: freezed == direction ? _self.direction : direction // ignore: cast_nullable_to_non_nullable
as ExtractedField?,airline: freezed == airline ? _self.airline : airline // ignore: cast_nullable_to_non_nullable
as ExtractedField?,flightNumber: freezed == flightNumber ? _self.flightNumber : flightNumber // ignore: cast_nullable_to_non_nullable
as ExtractedField?,departureAirportIata: freezed == departureAirportIata ? _self.departureAirportIata : departureAirportIata // ignore: cast_nullable_to_non_nullable
as ExtractedField?,departureTerminal: freezed == departureTerminal ? _self.departureTerminal : departureTerminal // ignore: cast_nullable_to_non_nullable
as ExtractedField?,departureGate: freezed == departureGate ? _self.departureGate : departureGate // ignore: cast_nullable_to_non_nullable
as ExtractedField?,scheduledDepartLocalText: freezed == scheduledDepartLocalText ? _self.scheduledDepartLocalText : scheduledDepartLocalText // ignore: cast_nullable_to_non_nullable
as ExtractedField?,arrivalAirportIata: freezed == arrivalAirportIata ? _self.arrivalAirportIata : arrivalAirportIata // ignore: cast_nullable_to_non_nullable
as ExtractedField?,arrivalTerminal: freezed == arrivalTerminal ? _self.arrivalTerminal : arrivalTerminal // ignore: cast_nullable_to_non_nullable
as ExtractedField?,arrivalGate: freezed == arrivalGate ? _self.arrivalGate : arrivalGate // ignore: cast_nullable_to_non_nullable
as ExtractedField?,scheduledArriveLocalText: freezed == scheduledArriveLocalText ? _self.scheduledArriveLocalText : scheduledArriveLocalText // ignore: cast_nullable_to_non_nullable
as ExtractedField?,seatNumber: freezed == seatNumber ? _self.seatNumber : seatNumber // ignore: cast_nullable_to_non_nullable
as ExtractedField?,boardingGroup: freezed == boardingGroup ? _self.boardingGroup : boardingGroup // ignore: cast_nullable_to_non_nullable
as ExtractedField?,confirmationCode: freezed == confirmationCode ? _self.confirmationCode : confirmationCode // ignore: cast_nullable_to_non_nullable
as ExtractedField?,flights: freezed == flights ? _self._flights : flights // ignore: cast_nullable_to_non_nullable
as List<FlightExtractionResultDto>?,extractionRunId: freezed == extractionRunId ? _self.extractionRunId : extractionRunId // ignore: cast_nullable_to_non_nullable
as String?,rawText: freezed == rawText ? _self.rawText : rawText // ignore: cast_nullable_to_non_nullable
as String?,resolvedDepartureTime: freezed == resolvedDepartureTime ? _self.resolvedDepartureTime : resolvedDepartureTime // ignore: cast_nullable_to_non_nullable
as ResolvedTimeDto?,resolvedArrivalTime: freezed == resolvedArrivalTime ? _self.resolvedArrivalTime : resolvedArrivalTime // ignore: cast_nullable_to_non_nullable
as ResolvedTimeDto?,
  ));
}

/// Create a copy of FlightExtractionResultDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ExtractedFieldCopyWith<$Res>? get direction {
    if (_self.direction == null) {
    return null;
  }

  return $ExtractedFieldCopyWith<$Res>(_self.direction!, (value) {
    return _then(_self.copyWith(direction: value));
  });
}/// Create a copy of FlightExtractionResultDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ExtractedFieldCopyWith<$Res>? get airline {
    if (_self.airline == null) {
    return null;
  }

  return $ExtractedFieldCopyWith<$Res>(_self.airline!, (value) {
    return _then(_self.copyWith(airline: value));
  });
}/// Create a copy of FlightExtractionResultDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ExtractedFieldCopyWith<$Res>? get flightNumber {
    if (_self.flightNumber == null) {
    return null;
  }

  return $ExtractedFieldCopyWith<$Res>(_self.flightNumber!, (value) {
    return _then(_self.copyWith(flightNumber: value));
  });
}/// Create a copy of FlightExtractionResultDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ExtractedFieldCopyWith<$Res>? get departureAirportIata {
    if (_self.departureAirportIata == null) {
    return null;
  }

  return $ExtractedFieldCopyWith<$Res>(_self.departureAirportIata!, (value) {
    return _then(_self.copyWith(departureAirportIata: value));
  });
}/// Create a copy of FlightExtractionResultDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ExtractedFieldCopyWith<$Res>? get departureTerminal {
    if (_self.departureTerminal == null) {
    return null;
  }

  return $ExtractedFieldCopyWith<$Res>(_self.departureTerminal!, (value) {
    return _then(_self.copyWith(departureTerminal: value));
  });
}/// Create a copy of FlightExtractionResultDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ExtractedFieldCopyWith<$Res>? get departureGate {
    if (_self.departureGate == null) {
    return null;
  }

  return $ExtractedFieldCopyWith<$Res>(_self.departureGate!, (value) {
    return _then(_self.copyWith(departureGate: value));
  });
}/// Create a copy of FlightExtractionResultDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ExtractedFieldCopyWith<$Res>? get scheduledDepartLocalText {
    if (_self.scheduledDepartLocalText == null) {
    return null;
  }

  return $ExtractedFieldCopyWith<$Res>(_self.scheduledDepartLocalText!, (value) {
    return _then(_self.copyWith(scheduledDepartLocalText: value));
  });
}/// Create a copy of FlightExtractionResultDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ExtractedFieldCopyWith<$Res>? get arrivalAirportIata {
    if (_self.arrivalAirportIata == null) {
    return null;
  }

  return $ExtractedFieldCopyWith<$Res>(_self.arrivalAirportIata!, (value) {
    return _then(_self.copyWith(arrivalAirportIata: value));
  });
}/// Create a copy of FlightExtractionResultDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ExtractedFieldCopyWith<$Res>? get arrivalTerminal {
    if (_self.arrivalTerminal == null) {
    return null;
  }

  return $ExtractedFieldCopyWith<$Res>(_self.arrivalTerminal!, (value) {
    return _then(_self.copyWith(arrivalTerminal: value));
  });
}/// Create a copy of FlightExtractionResultDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ExtractedFieldCopyWith<$Res>? get arrivalGate {
    if (_self.arrivalGate == null) {
    return null;
  }

  return $ExtractedFieldCopyWith<$Res>(_self.arrivalGate!, (value) {
    return _then(_self.copyWith(arrivalGate: value));
  });
}/// Create a copy of FlightExtractionResultDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ExtractedFieldCopyWith<$Res>? get scheduledArriveLocalText {
    if (_self.scheduledArriveLocalText == null) {
    return null;
  }

  return $ExtractedFieldCopyWith<$Res>(_self.scheduledArriveLocalText!, (value) {
    return _then(_self.copyWith(scheduledArriveLocalText: value));
  });
}/// Create a copy of FlightExtractionResultDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ExtractedFieldCopyWith<$Res>? get seatNumber {
    if (_self.seatNumber == null) {
    return null;
  }

  return $ExtractedFieldCopyWith<$Res>(_self.seatNumber!, (value) {
    return _then(_self.copyWith(seatNumber: value));
  });
}/// Create a copy of FlightExtractionResultDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ExtractedFieldCopyWith<$Res>? get boardingGroup {
    if (_self.boardingGroup == null) {
    return null;
  }

  return $ExtractedFieldCopyWith<$Res>(_self.boardingGroup!, (value) {
    return _then(_self.copyWith(boardingGroup: value));
  });
}/// Create a copy of FlightExtractionResultDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ExtractedFieldCopyWith<$Res>? get confirmationCode {
    if (_self.confirmationCode == null) {
    return null;
  }

  return $ExtractedFieldCopyWith<$Res>(_self.confirmationCode!, (value) {
    return _then(_self.copyWith(confirmationCode: value));
  });
}/// Create a copy of FlightExtractionResultDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ResolvedTimeDtoCopyWith<$Res>? get resolvedDepartureTime {
    if (_self.resolvedDepartureTime == null) {
    return null;
  }

  return $ResolvedTimeDtoCopyWith<$Res>(_self.resolvedDepartureTime!, (value) {
    return _then(_self.copyWith(resolvedDepartureTime: value));
  });
}/// Create a copy of FlightExtractionResultDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ResolvedTimeDtoCopyWith<$Res>? get resolvedArrivalTime {
    if (_self.resolvedArrivalTime == null) {
    return null;
  }

  return $ResolvedTimeDtoCopyWith<$Res>(_self.resolvedArrivalTime!, (value) {
    return _then(_self.copyWith(resolvedArrivalTime: value));
  });
}
}

// dart format on
