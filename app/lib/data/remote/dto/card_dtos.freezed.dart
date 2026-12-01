// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'card_dtos.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$FlightDto {

 String get id; String get tripId; String get userId; String get cardType; DateTime get createdAt; DateTime get updatedAt; int get schemaVersion; bool get isDeleted; String? get direction; String? get airline; String? get flightNumber; String? get confirmationCode; String? get departureAirport; String? get terminal; String? get gate; TimeTriplet? get scheduledDeparture; String? get arrivalAirport; TimeTriplet? get scheduledArrival; String? get seat; String? get boardingGroup; bool? get hasCheckedBag; List<String>? get passengerNames;
/// Create a copy of FlightDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FlightDtoCopyWith<FlightDto> get copyWith => _$FlightDtoCopyWithImpl<FlightDto>(this as FlightDto, _$identity);

  /// Serializes this FlightDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FlightDto&&(identical(other.id, id) || other.id == id)&&(identical(other.tripId, tripId) || other.tripId == tripId)&&(identical(other.userId, userId) || other.userId == userId)&&(identical(other.cardType, cardType) || other.cardType == cardType)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.schemaVersion, schemaVersion) || other.schemaVersion == schemaVersion)&&(identical(other.isDeleted, isDeleted) || other.isDeleted == isDeleted)&&(identical(other.direction, direction) || other.direction == direction)&&(identical(other.airline, airline) || other.airline == airline)&&(identical(other.flightNumber, flightNumber) || other.flightNumber == flightNumber)&&(identical(other.confirmationCode, confirmationCode) || other.confirmationCode == confirmationCode)&&(identical(other.departureAirport, departureAirport) || other.departureAirport == departureAirport)&&(identical(other.terminal, terminal) || other.terminal == terminal)&&(identical(other.gate, gate) || other.gate == gate)&&(identical(other.scheduledDeparture, scheduledDeparture) || other.scheduledDeparture == scheduledDeparture)&&(identical(other.arrivalAirport, arrivalAirport) || other.arrivalAirport == arrivalAirport)&&(identical(other.scheduledArrival, scheduledArrival) || other.scheduledArrival == scheduledArrival)&&(identical(other.seat, seat) || other.seat == seat)&&(identical(other.boardingGroup, boardingGroup) || other.boardingGroup == boardingGroup)&&(identical(other.hasCheckedBag, hasCheckedBag) || other.hasCheckedBag == hasCheckedBag)&&const DeepCollectionEquality().equals(other.passengerNames, passengerNames));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hashAll([runtimeType,id,tripId,userId,cardType,createdAt,updatedAt,schemaVersion,isDeleted,direction,airline,flightNumber,confirmationCode,departureAirport,terminal,gate,scheduledDeparture,arrivalAirport,scheduledArrival,seat,boardingGroup,hasCheckedBag,const DeepCollectionEquality().hash(passengerNames)]);

@override
String toString() {
  return 'FlightDto(id: $id, tripId: $tripId, userId: $userId, cardType: $cardType, createdAt: $createdAt, updatedAt: $updatedAt, schemaVersion: $schemaVersion, isDeleted: $isDeleted, direction: $direction, airline: $airline, flightNumber: $flightNumber, confirmationCode: $confirmationCode, departureAirport: $departureAirport, terminal: $terminal, gate: $gate, scheduledDeparture: $scheduledDeparture, arrivalAirport: $arrivalAirport, scheduledArrival: $scheduledArrival, seat: $seat, boardingGroup: $boardingGroup, hasCheckedBag: $hasCheckedBag, passengerNames: $passengerNames)';
}


}

/// @nodoc
abstract mixin class $FlightDtoCopyWith<$Res>  {
  factory $FlightDtoCopyWith(FlightDto value, $Res Function(FlightDto) _then) = _$FlightDtoCopyWithImpl;
@useResult
$Res call({
 String id, String tripId, String userId, String cardType, DateTime createdAt, DateTime updatedAt, int schemaVersion, bool isDeleted, String? direction, String? airline, String? flightNumber, String? confirmationCode, String? departureAirport, String? terminal, String? gate, TimeTriplet? scheduledDeparture, String? arrivalAirport, TimeTriplet? scheduledArrival, String? seat, String? boardingGroup, bool? hasCheckedBag, List<String>? passengerNames
});


$TimeTripletCopyWith<$Res>? get scheduledDeparture;$TimeTripletCopyWith<$Res>? get scheduledArrival;

}
/// @nodoc
class _$FlightDtoCopyWithImpl<$Res>
    implements $FlightDtoCopyWith<$Res> {
  _$FlightDtoCopyWithImpl(this._self, this._then);

  final FlightDto _self;
  final $Res Function(FlightDto) _then;

/// Create a copy of FlightDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? tripId = null,Object? userId = null,Object? cardType = null,Object? createdAt = null,Object? updatedAt = null,Object? schemaVersion = null,Object? isDeleted = null,Object? direction = freezed,Object? airline = freezed,Object? flightNumber = freezed,Object? confirmationCode = freezed,Object? departureAirport = freezed,Object? terminal = freezed,Object? gate = freezed,Object? scheduledDeparture = freezed,Object? arrivalAirport = freezed,Object? scheduledArrival = freezed,Object? seat = freezed,Object? boardingGroup = freezed,Object? hasCheckedBag = freezed,Object? passengerNames = freezed,}) {
  return _then(FlightDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,tripId: null == tripId ? _self.tripId : tripId // ignore: cast_nullable_to_non_nullable
as String,userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String,cardType: null == cardType ? _self.cardType : cardType // ignore: cast_nullable_to_non_nullable
as String,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,schemaVersion: null == schemaVersion ? _self.schemaVersion : schemaVersion // ignore: cast_nullable_to_non_nullable
as int,isDeleted: null == isDeleted ? _self.isDeleted : isDeleted // ignore: cast_nullable_to_non_nullable
as bool,direction: freezed == direction ? _self.direction : direction // ignore: cast_nullable_to_non_nullable
as String?,airline: freezed == airline ? _self.airline : airline // ignore: cast_nullable_to_non_nullable
as String?,flightNumber: freezed == flightNumber ? _self.flightNumber : flightNumber // ignore: cast_nullable_to_non_nullable
as String?,confirmationCode: freezed == confirmationCode ? _self.confirmationCode : confirmationCode // ignore: cast_nullable_to_non_nullable
as String?,departureAirport: freezed == departureAirport ? _self.departureAirport : departureAirport // ignore: cast_nullable_to_non_nullable
as String?,terminal: freezed == terminal ? _self.terminal : terminal // ignore: cast_nullable_to_non_nullable
as String?,gate: freezed == gate ? _self.gate : gate // ignore: cast_nullable_to_non_nullable
as String?,scheduledDeparture: freezed == scheduledDeparture ? _self.scheduledDeparture : scheduledDeparture // ignore: cast_nullable_to_non_nullable
as TimeTriplet?,arrivalAirport: freezed == arrivalAirport ? _self.arrivalAirport : arrivalAirport // ignore: cast_nullable_to_non_nullable
as String?,scheduledArrival: freezed == scheduledArrival ? _self.scheduledArrival : scheduledArrival // ignore: cast_nullable_to_non_nullable
as TimeTriplet?,seat: freezed == seat ? _self.seat : seat // ignore: cast_nullable_to_non_nullable
as String?,boardingGroup: freezed == boardingGroup ? _self.boardingGroup : boardingGroup // ignore: cast_nullable_to_non_nullable
as String?,hasCheckedBag: freezed == hasCheckedBag ? _self.hasCheckedBag : hasCheckedBag // ignore: cast_nullable_to_non_nullable
as bool?,passengerNames: freezed == passengerNames ? _self.passengerNames : passengerNames // ignore: cast_nullable_to_non_nullable
as List<String>?,
  ));
}
/// Create a copy of FlightDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TimeTripletCopyWith<$Res>? get scheduledDeparture {
    if (_self.scheduledDeparture == null) {
    return null;
  }

  return $TimeTripletCopyWith<$Res>(_self.scheduledDeparture!, (value) {
    return _then(_self.copyWith(scheduledDeparture: value));
  });
}/// Create a copy of FlightDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TimeTripletCopyWith<$Res>? get scheduledArrival {
    if (_self.scheduledArrival == null) {
    return null;
  }

  return $TimeTripletCopyWith<$Res>(_self.scheduledArrival!, (value) {
    return _then(_self.copyWith(scheduledArrival: value));
  });
}
}


/// Adds pattern-matching-related methods to [FlightDto].
extension FlightDtoPatterns on FlightDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _FlightDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _FlightDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _FlightDto value)  $default,){
final _that = this;
switch (_that) {
case _FlightDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _FlightDto value)?  $default,){
final _that = this;
switch (_that) {
case _FlightDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String tripId,  String userId,  String cardType,  DateTime createdAt,  DateTime updatedAt,  int schemaVersion,  bool isDeleted,  String? direction,  String? airline,  String? flightNumber,  String? confirmationCode,  String? departureAirport,  String? terminal,  String? gate,  TimeTriplet? scheduledDeparture,  String? arrivalAirport,  TimeTriplet? scheduledArrival,  String? seat,  String? boardingGroup,  bool? hasCheckedBag,  List<String>? passengerNames)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _FlightDto() when $default != null:
return $default(_that.id,_that.tripId,_that.userId,_that.cardType,_that.createdAt,_that.updatedAt,_that.schemaVersion,_that.isDeleted,_that.direction,_that.airline,_that.flightNumber,_that.confirmationCode,_that.departureAirport,_that.terminal,_that.gate,_that.scheduledDeparture,_that.arrivalAirport,_that.scheduledArrival,_that.seat,_that.boardingGroup,_that.hasCheckedBag,_that.passengerNames);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String tripId,  String userId,  String cardType,  DateTime createdAt,  DateTime updatedAt,  int schemaVersion,  bool isDeleted,  String? direction,  String? airline,  String? flightNumber,  String? confirmationCode,  String? departureAirport,  String? terminal,  String? gate,  TimeTriplet? scheduledDeparture,  String? arrivalAirport,  TimeTriplet? scheduledArrival,  String? seat,  String? boardingGroup,  bool? hasCheckedBag,  List<String>? passengerNames)  $default,) {final _that = this;
switch (_that) {
case _FlightDto():
return $default(_that.id,_that.tripId,_that.userId,_that.cardType,_that.createdAt,_that.updatedAt,_that.schemaVersion,_that.isDeleted,_that.direction,_that.airline,_that.flightNumber,_that.confirmationCode,_that.departureAirport,_that.terminal,_that.gate,_that.scheduledDeparture,_that.arrivalAirport,_that.scheduledArrival,_that.seat,_that.boardingGroup,_that.hasCheckedBag,_that.passengerNames);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String tripId,  String userId,  String cardType,  DateTime createdAt,  DateTime updatedAt,  int schemaVersion,  bool isDeleted,  String? direction,  String? airline,  String? flightNumber,  String? confirmationCode,  String? departureAirport,  String? terminal,  String? gate,  TimeTriplet? scheduledDeparture,  String? arrivalAirport,  TimeTriplet? scheduledArrival,  String? seat,  String? boardingGroup,  bool? hasCheckedBag,  List<String>? passengerNames)?  $default,) {final _that = this;
switch (_that) {
case _FlightDto() when $default != null:
return $default(_that.id,_that.tripId,_that.userId,_that.cardType,_that.createdAt,_that.updatedAt,_that.schemaVersion,_that.isDeleted,_that.direction,_that.airline,_that.flightNumber,_that.confirmationCode,_that.departureAirport,_that.terminal,_that.gate,_that.scheduledDeparture,_that.arrivalAirport,_that.scheduledArrival,_that.seat,_that.boardingGroup,_that.hasCheckedBag,_that.passengerNames);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _FlightDto implements FlightDto {
  const _FlightDto({required this.id, required this.tripId, required this.userId, required this.cardType, required this.createdAt, required this.updatedAt, required this.schemaVersion, required this.isDeleted, this.direction, this.airline, this.flightNumber, this.confirmationCode, this.departureAirport, this.terminal, this.gate, this.scheduledDeparture, this.arrivalAirport, this.scheduledArrival, this.seat, this.boardingGroup, this.hasCheckedBag,  List<String>? passengerNames}): _passengerNames = passengerNames;
  factory _FlightDto.fromJson(Map<String, dynamic> json) => _$FlightDtoFromJson(json);

@override final  String id;
@override final  String tripId;
@override final  String userId;
@override final  String cardType;
@override final  DateTime createdAt;
@override final  DateTime updatedAt;
@override final  int schemaVersion;
@override final  bool isDeleted;
@override final  String? direction;
@override final  String? airline;
@override final  String? flightNumber;
@override final  String? confirmationCode;
@override final  String? departureAirport;
@override final  String? terminal;
@override final  String? gate;
@override final  TimeTriplet? scheduledDeparture;
@override final  String? arrivalAirport;
@override final  TimeTriplet? scheduledArrival;
@override final  String? seat;
@override final  String? boardingGroup;
@override final  bool? hasCheckedBag;
 final  List<String>? _passengerNames;
@override List<String>? get passengerNames {
  final value = _passengerNames;
  if (value == null) return null;
  if (_passengerNames is EqualUnmodifiableListView) return _passengerNames;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}


/// Create a copy of FlightDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FlightDtoCopyWith<_FlightDto> get copyWith => __$FlightDtoCopyWithImpl<_FlightDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$FlightDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _FlightDto&&(identical(other.id, id) || other.id == id)&&(identical(other.tripId, tripId) || other.tripId == tripId)&&(identical(other.userId, userId) || other.userId == userId)&&(identical(other.cardType, cardType) || other.cardType == cardType)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.schemaVersion, schemaVersion) || other.schemaVersion == schemaVersion)&&(identical(other.isDeleted, isDeleted) || other.isDeleted == isDeleted)&&(identical(other.direction, direction) || other.direction == direction)&&(identical(other.airline, airline) || other.airline == airline)&&(identical(other.flightNumber, flightNumber) || other.flightNumber == flightNumber)&&(identical(other.confirmationCode, confirmationCode) || other.confirmationCode == confirmationCode)&&(identical(other.departureAirport, departureAirport) || other.departureAirport == departureAirport)&&(identical(other.terminal, terminal) || other.terminal == terminal)&&(identical(other.gate, gate) || other.gate == gate)&&(identical(other.scheduledDeparture, scheduledDeparture) || other.scheduledDeparture == scheduledDeparture)&&(identical(other.arrivalAirport, arrivalAirport) || other.arrivalAirport == arrivalAirport)&&(identical(other.scheduledArrival, scheduledArrival) || other.scheduledArrival == scheduledArrival)&&(identical(other.seat, seat) || other.seat == seat)&&(identical(other.boardingGroup, boardingGroup) || other.boardingGroup == boardingGroup)&&(identical(other.hasCheckedBag, hasCheckedBag) || other.hasCheckedBag == hasCheckedBag)&&const DeepCollectionEquality().equals(other._passengerNames, _passengerNames));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hashAll([runtimeType,id,tripId,userId,cardType,createdAt,updatedAt,schemaVersion,isDeleted,direction,airline,flightNumber,confirmationCode,departureAirport,terminal,gate,scheduledDeparture,arrivalAirport,scheduledArrival,seat,boardingGroup,hasCheckedBag,const DeepCollectionEquality().hash(_passengerNames)]);

@override
String toString() {
  return 'FlightDto(id: $id, tripId: $tripId, userId: $userId, cardType: $cardType, createdAt: $createdAt, updatedAt: $updatedAt, schemaVersion: $schemaVersion, isDeleted: $isDeleted, direction: $direction, airline: $airline, flightNumber: $flightNumber, confirmationCode: $confirmationCode, departureAirport: $departureAirport, terminal: $terminal, gate: $gate, scheduledDeparture: $scheduledDeparture, arrivalAirport: $arrivalAirport, scheduledArrival: $scheduledArrival, seat: $seat, boardingGroup: $boardingGroup, hasCheckedBag: $hasCheckedBag, passengerNames: $passengerNames)';
}


}

/// @nodoc
abstract mixin class _$FlightDtoCopyWith<$Res> implements $FlightDtoCopyWith<$Res> {
  factory _$FlightDtoCopyWith(_FlightDto value, $Res Function(_FlightDto) _then) = __$FlightDtoCopyWithImpl;
@override @useResult
$Res call({
 String id, String tripId, String userId, String cardType, DateTime createdAt, DateTime updatedAt, int schemaVersion, bool isDeleted, String? direction, String? airline, String? flightNumber, String? confirmationCode, String? departureAirport, String? terminal, String? gate, TimeTriplet? scheduledDeparture, String? arrivalAirport, TimeTriplet? scheduledArrival, String? seat, String? boardingGroup, bool? hasCheckedBag, List<String>? passengerNames
});


@override $TimeTripletCopyWith<$Res>? get scheduledDeparture;@override $TimeTripletCopyWith<$Res>? get scheduledArrival;

}
/// @nodoc
class __$FlightDtoCopyWithImpl<$Res>
    implements _$FlightDtoCopyWith<$Res> {
  __$FlightDtoCopyWithImpl(this._self, this._then);

  final _FlightDto _self;
  final $Res Function(_FlightDto) _then;

/// Create a copy of FlightDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? tripId = null,Object? userId = null,Object? cardType = null,Object? createdAt = null,Object? updatedAt = null,Object? schemaVersion = null,Object? isDeleted = null,Object? direction = freezed,Object? airline = freezed,Object? flightNumber = freezed,Object? confirmationCode = freezed,Object? departureAirport = freezed,Object? terminal = freezed,Object? gate = freezed,Object? scheduledDeparture = freezed,Object? arrivalAirport = freezed,Object? scheduledArrival = freezed,Object? seat = freezed,Object? boardingGroup = freezed,Object? hasCheckedBag = freezed,Object? passengerNames = freezed,}) {
  return _then(_FlightDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,tripId: null == tripId ? _self.tripId : tripId // ignore: cast_nullable_to_non_nullable
as String,userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String,cardType: null == cardType ? _self.cardType : cardType // ignore: cast_nullable_to_non_nullable
as String,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,schemaVersion: null == schemaVersion ? _self.schemaVersion : schemaVersion // ignore: cast_nullable_to_non_nullable
as int,isDeleted: null == isDeleted ? _self.isDeleted : isDeleted // ignore: cast_nullable_to_non_nullable
as bool,direction: freezed == direction ? _self.direction : direction // ignore: cast_nullable_to_non_nullable
as String?,airline: freezed == airline ? _self.airline : airline // ignore: cast_nullable_to_non_nullable
as String?,flightNumber: freezed == flightNumber ? _self.flightNumber : flightNumber // ignore: cast_nullable_to_non_nullable
as String?,confirmationCode: freezed == confirmationCode ? _self.confirmationCode : confirmationCode // ignore: cast_nullable_to_non_nullable
as String?,departureAirport: freezed == departureAirport ? _self.departureAirport : departureAirport // ignore: cast_nullable_to_non_nullable
as String?,terminal: freezed == terminal ? _self.terminal : terminal // ignore: cast_nullable_to_non_nullable
as String?,gate: freezed == gate ? _self.gate : gate // ignore: cast_nullable_to_non_nullable
as String?,scheduledDeparture: freezed == scheduledDeparture ? _self.scheduledDeparture : scheduledDeparture // ignore: cast_nullable_to_non_nullable
as TimeTriplet?,arrivalAirport: freezed == arrivalAirport ? _self.arrivalAirport : arrivalAirport // ignore: cast_nullable_to_non_nullable
as String?,scheduledArrival: freezed == scheduledArrival ? _self.scheduledArrival : scheduledArrival // ignore: cast_nullable_to_non_nullable
as TimeTriplet?,seat: freezed == seat ? _self.seat : seat // ignore: cast_nullable_to_non_nullable
as String?,boardingGroup: freezed == boardingGroup ? _self.boardingGroup : boardingGroup // ignore: cast_nullable_to_non_nullable
as String?,hasCheckedBag: freezed == hasCheckedBag ? _self.hasCheckedBag : hasCheckedBag // ignore: cast_nullable_to_non_nullable
as bool?,passengerNames: freezed == passengerNames ? _self._passengerNames : passengerNames // ignore: cast_nullable_to_non_nullable
as List<String>?,
  ));
}

/// Create a copy of FlightDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TimeTripletCopyWith<$Res>? get scheduledDeparture {
    if (_self.scheduledDeparture == null) {
    return null;
  }

  return $TimeTripletCopyWith<$Res>(_self.scheduledDeparture!, (value) {
    return _then(_self.copyWith(scheduledDeparture: value));
  });
}/// Create a copy of FlightDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TimeTripletCopyWith<$Res>? get scheduledArrival {
    if (_self.scheduledArrival == null) {
    return null;
  }

  return $TimeTripletCopyWith<$Res>(_self.scheduledArrival!, (value) {
    return _then(_self.copyWith(scheduledArrival: value));
  });
}
}


/// @nodoc
mixin _$PaginatedFlightDto {

 List<FlightDto> get data; int get count;
/// Create a copy of PaginatedFlightDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PaginatedFlightDtoCopyWith<PaginatedFlightDto> get copyWith => _$PaginatedFlightDtoCopyWithImpl<PaginatedFlightDto>(this as PaginatedFlightDto, _$identity);

  /// Serializes this PaginatedFlightDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PaginatedFlightDto&&const DeepCollectionEquality().equals(other.data, data)&&(identical(other.count, count) || other.count == count));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(data),count);

@override
String toString() {
  return 'PaginatedFlightDto(data: $data, count: $count)';
}


}

/// @nodoc
abstract mixin class $PaginatedFlightDtoCopyWith<$Res>  {
  factory $PaginatedFlightDtoCopyWith(PaginatedFlightDto value, $Res Function(PaginatedFlightDto) _then) = _$PaginatedFlightDtoCopyWithImpl;
@useResult
$Res call({
 List<FlightDto> data, int count
});




}
/// @nodoc
class _$PaginatedFlightDtoCopyWithImpl<$Res>
    implements $PaginatedFlightDtoCopyWith<$Res> {
  _$PaginatedFlightDtoCopyWithImpl(this._self, this._then);

  final PaginatedFlightDto _self;
  final $Res Function(PaginatedFlightDto) _then;

/// Create a copy of PaginatedFlightDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? data = null,Object? count = null,}) {
  return _then(PaginatedFlightDto(
data: null == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as List<FlightDto>,count: null == count ? _self.count : count // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [PaginatedFlightDto].
extension PaginatedFlightDtoPatterns on PaginatedFlightDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PaginatedFlightDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PaginatedFlightDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PaginatedFlightDto value)  $default,){
final _that = this;
switch (_that) {
case _PaginatedFlightDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PaginatedFlightDto value)?  $default,){
final _that = this;
switch (_that) {
case _PaginatedFlightDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<FlightDto> data,  int count)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PaginatedFlightDto() when $default != null:
return $default(_that.data,_that.count);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<FlightDto> data,  int count)  $default,) {final _that = this;
switch (_that) {
case _PaginatedFlightDto():
return $default(_that.data,_that.count);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<FlightDto> data,  int count)?  $default,) {final _that = this;
switch (_that) {
case _PaginatedFlightDto() when $default != null:
return $default(_that.data,_that.count);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PaginatedFlightDto implements PaginatedFlightDto {
  const _PaginatedFlightDto({required  List<FlightDto> data, required this.count}): _data = data;
  factory _PaginatedFlightDto.fromJson(Map<String, dynamic> json) => _$PaginatedFlightDtoFromJson(json);

 final  List<FlightDto> _data;
@override List<FlightDto> get data {
  if (_data is EqualUnmodifiableListView) return _data;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_data);
}

@override final  int count;

/// Create a copy of PaginatedFlightDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PaginatedFlightDtoCopyWith<_PaginatedFlightDto> get copyWith => __$PaginatedFlightDtoCopyWithImpl<_PaginatedFlightDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PaginatedFlightDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PaginatedFlightDto&&const DeepCollectionEquality().equals(other._data, _data)&&(identical(other.count, count) || other.count == count));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_data),count);

@override
String toString() {
  return 'PaginatedFlightDto(data: $data, count: $count)';
}


}

/// @nodoc
abstract mixin class _$PaginatedFlightDtoCopyWith<$Res> implements $PaginatedFlightDtoCopyWith<$Res> {
  factory _$PaginatedFlightDtoCopyWith(_PaginatedFlightDto value, $Res Function(_PaginatedFlightDto) _then) = __$PaginatedFlightDtoCopyWithImpl;
@override @useResult
$Res call({
 List<FlightDto> data, int count
});




}
/// @nodoc
class __$PaginatedFlightDtoCopyWithImpl<$Res>
    implements _$PaginatedFlightDtoCopyWith<$Res> {
  __$PaginatedFlightDtoCopyWithImpl(this._self, this._then);

  final _PaginatedFlightDto _self;
  final $Res Function(_PaginatedFlightDto) _then;

/// Create a copy of PaginatedFlightDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? data = null,Object? count = null,}) {
  return _then(_PaginatedFlightDto(
data: null == data ? _self._data : data // ignore: cast_nullable_to_non_nullable
as List<FlightDto>,count: null == count ? _self.count : count // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$FlightCreateDto {

 String? get direction; String? get airline; String? get flightNumber; String? get confirmationCode; String? get departureAirport; String? get terminal; String? get gate; TimeTriplet? get scheduledDeparture; String? get arrivalAirport; TimeTriplet? get scheduledArrival; String? get seat; String? get boardingGroup; bool? get hasCheckedBag; List<String>? get passengerNames;
/// Create a copy of FlightCreateDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FlightCreateDtoCopyWith<FlightCreateDto> get copyWith => _$FlightCreateDtoCopyWithImpl<FlightCreateDto>(this as FlightCreateDto, _$identity);

  /// Serializes this FlightCreateDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FlightCreateDto&&(identical(other.direction, direction) || other.direction == direction)&&(identical(other.airline, airline) || other.airline == airline)&&(identical(other.flightNumber, flightNumber) || other.flightNumber == flightNumber)&&(identical(other.confirmationCode, confirmationCode) || other.confirmationCode == confirmationCode)&&(identical(other.departureAirport, departureAirport) || other.departureAirport == departureAirport)&&(identical(other.terminal, terminal) || other.terminal == terminal)&&(identical(other.gate, gate) || other.gate == gate)&&(identical(other.scheduledDeparture, scheduledDeparture) || other.scheduledDeparture == scheduledDeparture)&&(identical(other.arrivalAirport, arrivalAirport) || other.arrivalAirport == arrivalAirport)&&(identical(other.scheduledArrival, scheduledArrival) || other.scheduledArrival == scheduledArrival)&&(identical(other.seat, seat) || other.seat == seat)&&(identical(other.boardingGroup, boardingGroup) || other.boardingGroup == boardingGroup)&&(identical(other.hasCheckedBag, hasCheckedBag) || other.hasCheckedBag == hasCheckedBag)&&const DeepCollectionEquality().equals(other.passengerNames, passengerNames));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,direction,airline,flightNumber,confirmationCode,departureAirport,terminal,gate,scheduledDeparture,arrivalAirport,scheduledArrival,seat,boardingGroup,hasCheckedBag,const DeepCollectionEquality().hash(passengerNames));

@override
String toString() {
  return 'FlightCreateDto(direction: $direction, airline: $airline, flightNumber: $flightNumber, confirmationCode: $confirmationCode, departureAirport: $departureAirport, terminal: $terminal, gate: $gate, scheduledDeparture: $scheduledDeparture, arrivalAirport: $arrivalAirport, scheduledArrival: $scheduledArrival, seat: $seat, boardingGroup: $boardingGroup, hasCheckedBag: $hasCheckedBag, passengerNames: $passengerNames)';
}


}

/// @nodoc
abstract mixin class $FlightCreateDtoCopyWith<$Res>  {
  factory $FlightCreateDtoCopyWith(FlightCreateDto value, $Res Function(FlightCreateDto) _then) = _$FlightCreateDtoCopyWithImpl;
@useResult
$Res call({
 String? direction, String? airline, String? flightNumber, String? confirmationCode, String? departureAirport, String? terminal, String? gate, TimeTriplet? scheduledDeparture, String? arrivalAirport, TimeTriplet? scheduledArrival, String? seat, String? boardingGroup, bool? hasCheckedBag, List<String>? passengerNames
});


$TimeTripletCopyWith<$Res>? get scheduledDeparture;$TimeTripletCopyWith<$Res>? get scheduledArrival;

}
/// @nodoc
class _$FlightCreateDtoCopyWithImpl<$Res>
    implements $FlightCreateDtoCopyWith<$Res> {
  _$FlightCreateDtoCopyWithImpl(this._self, this._then);

  final FlightCreateDto _self;
  final $Res Function(FlightCreateDto) _then;

/// Create a copy of FlightCreateDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? direction = freezed,Object? airline = freezed,Object? flightNumber = freezed,Object? confirmationCode = freezed,Object? departureAirport = freezed,Object? terminal = freezed,Object? gate = freezed,Object? scheduledDeparture = freezed,Object? arrivalAirport = freezed,Object? scheduledArrival = freezed,Object? seat = freezed,Object? boardingGroup = freezed,Object? hasCheckedBag = freezed,Object? passengerNames = freezed,}) {
  return _then(FlightCreateDto(
direction: freezed == direction ? _self.direction : direction // ignore: cast_nullable_to_non_nullable
as String?,airline: freezed == airline ? _self.airline : airline // ignore: cast_nullable_to_non_nullable
as String?,flightNumber: freezed == flightNumber ? _self.flightNumber : flightNumber // ignore: cast_nullable_to_non_nullable
as String?,confirmationCode: freezed == confirmationCode ? _self.confirmationCode : confirmationCode // ignore: cast_nullable_to_non_nullable
as String?,departureAirport: freezed == departureAirport ? _self.departureAirport : departureAirport // ignore: cast_nullable_to_non_nullable
as String?,terminal: freezed == terminal ? _self.terminal : terminal // ignore: cast_nullable_to_non_nullable
as String?,gate: freezed == gate ? _self.gate : gate // ignore: cast_nullable_to_non_nullable
as String?,scheduledDeparture: freezed == scheduledDeparture ? _self.scheduledDeparture : scheduledDeparture // ignore: cast_nullable_to_non_nullable
as TimeTriplet?,arrivalAirport: freezed == arrivalAirport ? _self.arrivalAirport : arrivalAirport // ignore: cast_nullable_to_non_nullable
as String?,scheduledArrival: freezed == scheduledArrival ? _self.scheduledArrival : scheduledArrival // ignore: cast_nullable_to_non_nullable
as TimeTriplet?,seat: freezed == seat ? _self.seat : seat // ignore: cast_nullable_to_non_nullable
as String?,boardingGroup: freezed == boardingGroup ? _self.boardingGroup : boardingGroup // ignore: cast_nullable_to_non_nullable
as String?,hasCheckedBag: freezed == hasCheckedBag ? _self.hasCheckedBag : hasCheckedBag // ignore: cast_nullable_to_non_nullable
as bool?,passengerNames: freezed == passengerNames ? _self.passengerNames : passengerNames // ignore: cast_nullable_to_non_nullable
as List<String>?,
  ));
}
/// Create a copy of FlightCreateDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TimeTripletCopyWith<$Res>? get scheduledDeparture {
    if (_self.scheduledDeparture == null) {
    return null;
  }

  return $TimeTripletCopyWith<$Res>(_self.scheduledDeparture!, (value) {
    return _then(_self.copyWith(scheduledDeparture: value));
  });
}/// Create a copy of FlightCreateDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TimeTripletCopyWith<$Res>? get scheduledArrival {
    if (_self.scheduledArrival == null) {
    return null;
  }

  return $TimeTripletCopyWith<$Res>(_self.scheduledArrival!, (value) {
    return _then(_self.copyWith(scheduledArrival: value));
  });
}
}


/// Adds pattern-matching-related methods to [FlightCreateDto].
extension FlightCreateDtoPatterns on FlightCreateDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _FlightCreateDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _FlightCreateDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _FlightCreateDto value)  $default,){
final _that = this;
switch (_that) {
case _FlightCreateDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _FlightCreateDto value)?  $default,){
final _that = this;
switch (_that) {
case _FlightCreateDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? direction,  String? airline,  String? flightNumber,  String? confirmationCode,  String? departureAirport,  String? terminal,  String? gate,  TimeTriplet? scheduledDeparture,  String? arrivalAirport,  TimeTriplet? scheduledArrival,  String? seat,  String? boardingGroup,  bool? hasCheckedBag,  List<String>? passengerNames)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _FlightCreateDto() when $default != null:
return $default(_that.direction,_that.airline,_that.flightNumber,_that.confirmationCode,_that.departureAirport,_that.terminal,_that.gate,_that.scheduledDeparture,_that.arrivalAirport,_that.scheduledArrival,_that.seat,_that.boardingGroup,_that.hasCheckedBag,_that.passengerNames);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? direction,  String? airline,  String? flightNumber,  String? confirmationCode,  String? departureAirport,  String? terminal,  String? gate,  TimeTriplet? scheduledDeparture,  String? arrivalAirport,  TimeTriplet? scheduledArrival,  String? seat,  String? boardingGroup,  bool? hasCheckedBag,  List<String>? passengerNames)  $default,) {final _that = this;
switch (_that) {
case _FlightCreateDto():
return $default(_that.direction,_that.airline,_that.flightNumber,_that.confirmationCode,_that.departureAirport,_that.terminal,_that.gate,_that.scheduledDeparture,_that.arrivalAirport,_that.scheduledArrival,_that.seat,_that.boardingGroup,_that.hasCheckedBag,_that.passengerNames);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? direction,  String? airline,  String? flightNumber,  String? confirmationCode,  String? departureAirport,  String? terminal,  String? gate,  TimeTriplet? scheduledDeparture,  String? arrivalAirport,  TimeTriplet? scheduledArrival,  String? seat,  String? boardingGroup,  bool? hasCheckedBag,  List<String>? passengerNames)?  $default,) {final _that = this;
switch (_that) {
case _FlightCreateDto() when $default != null:
return $default(_that.direction,_that.airline,_that.flightNumber,_that.confirmationCode,_that.departureAirport,_that.terminal,_that.gate,_that.scheduledDeparture,_that.arrivalAirport,_that.scheduledArrival,_that.seat,_that.boardingGroup,_that.hasCheckedBag,_that.passengerNames);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _FlightCreateDto implements FlightCreateDto {
  const _FlightCreateDto({this.direction, this.airline, this.flightNumber, this.confirmationCode, this.departureAirport, this.terminal, this.gate, this.scheduledDeparture, this.arrivalAirport, this.scheduledArrival, this.seat, this.boardingGroup, this.hasCheckedBag,  List<String>? passengerNames}): _passengerNames = passengerNames;
  factory _FlightCreateDto.fromJson(Map<String, dynamic> json) => _$FlightCreateDtoFromJson(json);

@override final  String? direction;
@override final  String? airline;
@override final  String? flightNumber;
@override final  String? confirmationCode;
@override final  String? departureAirport;
@override final  String? terminal;
@override final  String? gate;
@override final  TimeTriplet? scheduledDeparture;
@override final  String? arrivalAirport;
@override final  TimeTriplet? scheduledArrival;
@override final  String? seat;
@override final  String? boardingGroup;
@override final  bool? hasCheckedBag;
 final  List<String>? _passengerNames;
@override List<String>? get passengerNames {
  final value = _passengerNames;
  if (value == null) return null;
  if (_passengerNames is EqualUnmodifiableListView) return _passengerNames;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}


/// Create a copy of FlightCreateDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FlightCreateDtoCopyWith<_FlightCreateDto> get copyWith => __$FlightCreateDtoCopyWithImpl<_FlightCreateDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$FlightCreateDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _FlightCreateDto&&(identical(other.direction, direction) || other.direction == direction)&&(identical(other.airline, airline) || other.airline == airline)&&(identical(other.flightNumber, flightNumber) || other.flightNumber == flightNumber)&&(identical(other.confirmationCode, confirmationCode) || other.confirmationCode == confirmationCode)&&(identical(other.departureAirport, departureAirport) || other.departureAirport == departureAirport)&&(identical(other.terminal, terminal) || other.terminal == terminal)&&(identical(other.gate, gate) || other.gate == gate)&&(identical(other.scheduledDeparture, scheduledDeparture) || other.scheduledDeparture == scheduledDeparture)&&(identical(other.arrivalAirport, arrivalAirport) || other.arrivalAirport == arrivalAirport)&&(identical(other.scheduledArrival, scheduledArrival) || other.scheduledArrival == scheduledArrival)&&(identical(other.seat, seat) || other.seat == seat)&&(identical(other.boardingGroup, boardingGroup) || other.boardingGroup == boardingGroup)&&(identical(other.hasCheckedBag, hasCheckedBag) || other.hasCheckedBag == hasCheckedBag)&&const DeepCollectionEquality().equals(other._passengerNames, _passengerNames));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,direction,airline,flightNumber,confirmationCode,departureAirport,terminal,gate,scheduledDeparture,arrivalAirport,scheduledArrival,seat,boardingGroup,hasCheckedBag,const DeepCollectionEquality().hash(_passengerNames));

@override
String toString() {
  return 'FlightCreateDto(direction: $direction, airline: $airline, flightNumber: $flightNumber, confirmationCode: $confirmationCode, departureAirport: $departureAirport, terminal: $terminal, gate: $gate, scheduledDeparture: $scheduledDeparture, arrivalAirport: $arrivalAirport, scheduledArrival: $scheduledArrival, seat: $seat, boardingGroup: $boardingGroup, hasCheckedBag: $hasCheckedBag, passengerNames: $passengerNames)';
}


}

/// @nodoc
abstract mixin class _$FlightCreateDtoCopyWith<$Res> implements $FlightCreateDtoCopyWith<$Res> {
  factory _$FlightCreateDtoCopyWith(_FlightCreateDto value, $Res Function(_FlightCreateDto) _then) = __$FlightCreateDtoCopyWithImpl;
@override @useResult
$Res call({
 String? direction, String? airline, String? flightNumber, String? confirmationCode, String? departureAirport, String? terminal, String? gate, TimeTriplet? scheduledDeparture, String? arrivalAirport, TimeTriplet? scheduledArrival, String? seat, String? boardingGroup, bool? hasCheckedBag, List<String>? passengerNames
});


@override $TimeTripletCopyWith<$Res>? get scheduledDeparture;@override $TimeTripletCopyWith<$Res>? get scheduledArrival;

}
/// @nodoc
class __$FlightCreateDtoCopyWithImpl<$Res>
    implements _$FlightCreateDtoCopyWith<$Res> {
  __$FlightCreateDtoCopyWithImpl(this._self, this._then);

  final _FlightCreateDto _self;
  final $Res Function(_FlightCreateDto) _then;

/// Create a copy of FlightCreateDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? direction = freezed,Object? airline = freezed,Object? flightNumber = freezed,Object? confirmationCode = freezed,Object? departureAirport = freezed,Object? terminal = freezed,Object? gate = freezed,Object? scheduledDeparture = freezed,Object? arrivalAirport = freezed,Object? scheduledArrival = freezed,Object? seat = freezed,Object? boardingGroup = freezed,Object? hasCheckedBag = freezed,Object? passengerNames = freezed,}) {
  return _then(_FlightCreateDto(
direction: freezed == direction ? _self.direction : direction // ignore: cast_nullable_to_non_nullable
as String?,airline: freezed == airline ? _self.airline : airline // ignore: cast_nullable_to_non_nullable
as String?,flightNumber: freezed == flightNumber ? _self.flightNumber : flightNumber // ignore: cast_nullable_to_non_nullable
as String?,confirmationCode: freezed == confirmationCode ? _self.confirmationCode : confirmationCode // ignore: cast_nullable_to_non_nullable
as String?,departureAirport: freezed == departureAirport ? _self.departureAirport : departureAirport // ignore: cast_nullable_to_non_nullable
as String?,terminal: freezed == terminal ? _self.terminal : terminal // ignore: cast_nullable_to_non_nullable
as String?,gate: freezed == gate ? _self.gate : gate // ignore: cast_nullable_to_non_nullable
as String?,scheduledDeparture: freezed == scheduledDeparture ? _self.scheduledDeparture : scheduledDeparture // ignore: cast_nullable_to_non_nullable
as TimeTriplet?,arrivalAirport: freezed == arrivalAirport ? _self.arrivalAirport : arrivalAirport // ignore: cast_nullable_to_non_nullable
as String?,scheduledArrival: freezed == scheduledArrival ? _self.scheduledArrival : scheduledArrival // ignore: cast_nullable_to_non_nullable
as TimeTriplet?,seat: freezed == seat ? _self.seat : seat // ignore: cast_nullable_to_non_nullable
as String?,boardingGroup: freezed == boardingGroup ? _self.boardingGroup : boardingGroup // ignore: cast_nullable_to_non_nullable
as String?,hasCheckedBag: freezed == hasCheckedBag ? _self.hasCheckedBag : hasCheckedBag // ignore: cast_nullable_to_non_nullable
as bool?,passengerNames: freezed == passengerNames ? _self._passengerNames : passengerNames // ignore: cast_nullable_to_non_nullable
as List<String>?,
  ));
}

/// Create a copy of FlightCreateDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TimeTripletCopyWith<$Res>? get scheduledDeparture {
    if (_self.scheduledDeparture == null) {
    return null;
  }

  return $TimeTripletCopyWith<$Res>(_self.scheduledDeparture!, (value) {
    return _then(_self.copyWith(scheduledDeparture: value));
  });
}/// Create a copy of FlightCreateDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TimeTripletCopyWith<$Res>? get scheduledArrival {
    if (_self.scheduledArrival == null) {
    return null;
  }

  return $TimeTripletCopyWith<$Res>(_self.scheduledArrival!, (value) {
    return _then(_self.copyWith(scheduledArrival: value));
  });
}
}


/// @nodoc
mixin _$FlightUpdateDto {

 String? get direction; String? get airline; String? get flightNumber; String? get confirmationCode; String? get departureAirport; String? get terminal; String? get gate; TimeTriplet? get scheduledDeparture; String? get arrivalAirport; TimeTriplet? get scheduledArrival; String? get seat; String? get boardingGroup; bool? get hasCheckedBag; List<String>? get passengerNames;
/// Create a copy of FlightUpdateDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FlightUpdateDtoCopyWith<FlightUpdateDto> get copyWith => _$FlightUpdateDtoCopyWithImpl<FlightUpdateDto>(this as FlightUpdateDto, _$identity);

  /// Serializes this FlightUpdateDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FlightUpdateDto&&(identical(other.direction, direction) || other.direction == direction)&&(identical(other.airline, airline) || other.airline == airline)&&(identical(other.flightNumber, flightNumber) || other.flightNumber == flightNumber)&&(identical(other.confirmationCode, confirmationCode) || other.confirmationCode == confirmationCode)&&(identical(other.departureAirport, departureAirport) || other.departureAirport == departureAirport)&&(identical(other.terminal, terminal) || other.terminal == terminal)&&(identical(other.gate, gate) || other.gate == gate)&&(identical(other.scheduledDeparture, scheduledDeparture) || other.scheduledDeparture == scheduledDeparture)&&(identical(other.arrivalAirport, arrivalAirport) || other.arrivalAirport == arrivalAirport)&&(identical(other.scheduledArrival, scheduledArrival) || other.scheduledArrival == scheduledArrival)&&(identical(other.seat, seat) || other.seat == seat)&&(identical(other.boardingGroup, boardingGroup) || other.boardingGroup == boardingGroup)&&(identical(other.hasCheckedBag, hasCheckedBag) || other.hasCheckedBag == hasCheckedBag)&&const DeepCollectionEquality().equals(other.passengerNames, passengerNames));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,direction,airline,flightNumber,confirmationCode,departureAirport,terminal,gate,scheduledDeparture,arrivalAirport,scheduledArrival,seat,boardingGroup,hasCheckedBag,const DeepCollectionEquality().hash(passengerNames));

@override
String toString() {
  return 'FlightUpdateDto(direction: $direction, airline: $airline, flightNumber: $flightNumber, confirmationCode: $confirmationCode, departureAirport: $departureAirport, terminal: $terminal, gate: $gate, scheduledDeparture: $scheduledDeparture, arrivalAirport: $arrivalAirport, scheduledArrival: $scheduledArrival, seat: $seat, boardingGroup: $boardingGroup, hasCheckedBag: $hasCheckedBag, passengerNames: $passengerNames)';
}


}

/// @nodoc
abstract mixin class $FlightUpdateDtoCopyWith<$Res>  {
  factory $FlightUpdateDtoCopyWith(FlightUpdateDto value, $Res Function(FlightUpdateDto) _then) = _$FlightUpdateDtoCopyWithImpl;
@useResult
$Res call({
 String? direction, String? airline, String? flightNumber, String? confirmationCode, String? departureAirport, String? terminal, String? gate, TimeTriplet? scheduledDeparture, String? arrivalAirport, TimeTriplet? scheduledArrival, String? seat, String? boardingGroup, bool? hasCheckedBag, List<String>? passengerNames
});


$TimeTripletCopyWith<$Res>? get scheduledDeparture;$TimeTripletCopyWith<$Res>? get scheduledArrival;

}
/// @nodoc
class _$FlightUpdateDtoCopyWithImpl<$Res>
    implements $FlightUpdateDtoCopyWith<$Res> {
  _$FlightUpdateDtoCopyWithImpl(this._self, this._then);

  final FlightUpdateDto _self;
  final $Res Function(FlightUpdateDto) _then;

/// Create a copy of FlightUpdateDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? direction = freezed,Object? airline = freezed,Object? flightNumber = freezed,Object? confirmationCode = freezed,Object? departureAirport = freezed,Object? terminal = freezed,Object? gate = freezed,Object? scheduledDeparture = freezed,Object? arrivalAirport = freezed,Object? scheduledArrival = freezed,Object? seat = freezed,Object? boardingGroup = freezed,Object? hasCheckedBag = freezed,Object? passengerNames = freezed,}) {
  return _then(FlightUpdateDto(
direction: freezed == direction ? _self.direction : direction // ignore: cast_nullable_to_non_nullable
as String?,airline: freezed == airline ? _self.airline : airline // ignore: cast_nullable_to_non_nullable
as String?,flightNumber: freezed == flightNumber ? _self.flightNumber : flightNumber // ignore: cast_nullable_to_non_nullable
as String?,confirmationCode: freezed == confirmationCode ? _self.confirmationCode : confirmationCode // ignore: cast_nullable_to_non_nullable
as String?,departureAirport: freezed == departureAirport ? _self.departureAirport : departureAirport // ignore: cast_nullable_to_non_nullable
as String?,terminal: freezed == terminal ? _self.terminal : terminal // ignore: cast_nullable_to_non_nullable
as String?,gate: freezed == gate ? _self.gate : gate // ignore: cast_nullable_to_non_nullable
as String?,scheduledDeparture: freezed == scheduledDeparture ? _self.scheduledDeparture : scheduledDeparture // ignore: cast_nullable_to_non_nullable
as TimeTriplet?,arrivalAirport: freezed == arrivalAirport ? _self.arrivalAirport : arrivalAirport // ignore: cast_nullable_to_non_nullable
as String?,scheduledArrival: freezed == scheduledArrival ? _self.scheduledArrival : scheduledArrival // ignore: cast_nullable_to_non_nullable
as TimeTriplet?,seat: freezed == seat ? _self.seat : seat // ignore: cast_nullable_to_non_nullable
as String?,boardingGroup: freezed == boardingGroup ? _self.boardingGroup : boardingGroup // ignore: cast_nullable_to_non_nullable
as String?,hasCheckedBag: freezed == hasCheckedBag ? _self.hasCheckedBag : hasCheckedBag // ignore: cast_nullable_to_non_nullable
as bool?,passengerNames: freezed == passengerNames ? _self.passengerNames : passengerNames // ignore: cast_nullable_to_non_nullable
as List<String>?,
  ));
}
/// Create a copy of FlightUpdateDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TimeTripletCopyWith<$Res>? get scheduledDeparture {
    if (_self.scheduledDeparture == null) {
    return null;
  }

  return $TimeTripletCopyWith<$Res>(_self.scheduledDeparture!, (value) {
    return _then(_self.copyWith(scheduledDeparture: value));
  });
}/// Create a copy of FlightUpdateDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TimeTripletCopyWith<$Res>? get scheduledArrival {
    if (_self.scheduledArrival == null) {
    return null;
  }

  return $TimeTripletCopyWith<$Res>(_self.scheduledArrival!, (value) {
    return _then(_self.copyWith(scheduledArrival: value));
  });
}
}


/// Adds pattern-matching-related methods to [FlightUpdateDto].
extension FlightUpdateDtoPatterns on FlightUpdateDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _FlightUpdateDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _FlightUpdateDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _FlightUpdateDto value)  $default,){
final _that = this;
switch (_that) {
case _FlightUpdateDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _FlightUpdateDto value)?  $default,){
final _that = this;
switch (_that) {
case _FlightUpdateDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? direction,  String? airline,  String? flightNumber,  String? confirmationCode,  String? departureAirport,  String? terminal,  String? gate,  TimeTriplet? scheduledDeparture,  String? arrivalAirport,  TimeTriplet? scheduledArrival,  String? seat,  String? boardingGroup,  bool? hasCheckedBag,  List<String>? passengerNames)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _FlightUpdateDto() when $default != null:
return $default(_that.direction,_that.airline,_that.flightNumber,_that.confirmationCode,_that.departureAirport,_that.terminal,_that.gate,_that.scheduledDeparture,_that.arrivalAirport,_that.scheduledArrival,_that.seat,_that.boardingGroup,_that.hasCheckedBag,_that.passengerNames);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? direction,  String? airline,  String? flightNumber,  String? confirmationCode,  String? departureAirport,  String? terminal,  String? gate,  TimeTriplet? scheduledDeparture,  String? arrivalAirport,  TimeTriplet? scheduledArrival,  String? seat,  String? boardingGroup,  bool? hasCheckedBag,  List<String>? passengerNames)  $default,) {final _that = this;
switch (_that) {
case _FlightUpdateDto():
return $default(_that.direction,_that.airline,_that.flightNumber,_that.confirmationCode,_that.departureAirport,_that.terminal,_that.gate,_that.scheduledDeparture,_that.arrivalAirport,_that.scheduledArrival,_that.seat,_that.boardingGroup,_that.hasCheckedBag,_that.passengerNames);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? direction,  String? airline,  String? flightNumber,  String? confirmationCode,  String? departureAirport,  String? terminal,  String? gate,  TimeTriplet? scheduledDeparture,  String? arrivalAirport,  TimeTriplet? scheduledArrival,  String? seat,  String? boardingGroup,  bool? hasCheckedBag,  List<String>? passengerNames)?  $default,) {final _that = this;
switch (_that) {
case _FlightUpdateDto() when $default != null:
return $default(_that.direction,_that.airline,_that.flightNumber,_that.confirmationCode,_that.departureAirport,_that.terminal,_that.gate,_that.scheduledDeparture,_that.arrivalAirport,_that.scheduledArrival,_that.seat,_that.boardingGroup,_that.hasCheckedBag,_that.passengerNames);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _FlightUpdateDto implements FlightUpdateDto {
  const _FlightUpdateDto({this.direction, this.airline, this.flightNumber, this.confirmationCode, this.departureAirport, this.terminal, this.gate, this.scheduledDeparture, this.arrivalAirport, this.scheduledArrival, this.seat, this.boardingGroup, this.hasCheckedBag,  List<String>? passengerNames}): _passengerNames = passengerNames;
  factory _FlightUpdateDto.fromJson(Map<String, dynamic> json) => _$FlightUpdateDtoFromJson(json);

@override final  String? direction;
@override final  String? airline;
@override final  String? flightNumber;
@override final  String? confirmationCode;
@override final  String? departureAirport;
@override final  String? terminal;
@override final  String? gate;
@override final  TimeTriplet? scheduledDeparture;
@override final  String? arrivalAirport;
@override final  TimeTriplet? scheduledArrival;
@override final  String? seat;
@override final  String? boardingGroup;
@override final  bool? hasCheckedBag;
 final  List<String>? _passengerNames;
@override List<String>? get passengerNames {
  final value = _passengerNames;
  if (value == null) return null;
  if (_passengerNames is EqualUnmodifiableListView) return _passengerNames;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}


/// Create a copy of FlightUpdateDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FlightUpdateDtoCopyWith<_FlightUpdateDto> get copyWith => __$FlightUpdateDtoCopyWithImpl<_FlightUpdateDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$FlightUpdateDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _FlightUpdateDto&&(identical(other.direction, direction) || other.direction == direction)&&(identical(other.airline, airline) || other.airline == airline)&&(identical(other.flightNumber, flightNumber) || other.flightNumber == flightNumber)&&(identical(other.confirmationCode, confirmationCode) || other.confirmationCode == confirmationCode)&&(identical(other.departureAirport, departureAirport) || other.departureAirport == departureAirport)&&(identical(other.terminal, terminal) || other.terminal == terminal)&&(identical(other.gate, gate) || other.gate == gate)&&(identical(other.scheduledDeparture, scheduledDeparture) || other.scheduledDeparture == scheduledDeparture)&&(identical(other.arrivalAirport, arrivalAirport) || other.arrivalAirport == arrivalAirport)&&(identical(other.scheduledArrival, scheduledArrival) || other.scheduledArrival == scheduledArrival)&&(identical(other.seat, seat) || other.seat == seat)&&(identical(other.boardingGroup, boardingGroup) || other.boardingGroup == boardingGroup)&&(identical(other.hasCheckedBag, hasCheckedBag) || other.hasCheckedBag == hasCheckedBag)&&const DeepCollectionEquality().equals(other._passengerNames, _passengerNames));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,direction,airline,flightNumber,confirmationCode,departureAirport,terminal,gate,scheduledDeparture,arrivalAirport,scheduledArrival,seat,boardingGroup,hasCheckedBag,const DeepCollectionEquality().hash(_passengerNames));

@override
String toString() {
  return 'FlightUpdateDto(direction: $direction, airline: $airline, flightNumber: $flightNumber, confirmationCode: $confirmationCode, departureAirport: $departureAirport, terminal: $terminal, gate: $gate, scheduledDeparture: $scheduledDeparture, arrivalAirport: $arrivalAirport, scheduledArrival: $scheduledArrival, seat: $seat, boardingGroup: $boardingGroup, hasCheckedBag: $hasCheckedBag, passengerNames: $passengerNames)';
}


}

/// @nodoc
abstract mixin class _$FlightUpdateDtoCopyWith<$Res> implements $FlightUpdateDtoCopyWith<$Res> {
  factory _$FlightUpdateDtoCopyWith(_FlightUpdateDto value, $Res Function(_FlightUpdateDto) _then) = __$FlightUpdateDtoCopyWithImpl;
@override @useResult
$Res call({
 String? direction, String? airline, String? flightNumber, String? confirmationCode, String? departureAirport, String? terminal, String? gate, TimeTriplet? scheduledDeparture, String? arrivalAirport, TimeTriplet? scheduledArrival, String? seat, String? boardingGroup, bool? hasCheckedBag, List<String>? passengerNames
});


@override $TimeTripletCopyWith<$Res>? get scheduledDeparture;@override $TimeTripletCopyWith<$Res>? get scheduledArrival;

}
/// @nodoc
class __$FlightUpdateDtoCopyWithImpl<$Res>
    implements _$FlightUpdateDtoCopyWith<$Res> {
  __$FlightUpdateDtoCopyWithImpl(this._self, this._then);

  final _FlightUpdateDto _self;
  final $Res Function(_FlightUpdateDto) _then;

/// Create a copy of FlightUpdateDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? direction = freezed,Object? airline = freezed,Object? flightNumber = freezed,Object? confirmationCode = freezed,Object? departureAirport = freezed,Object? terminal = freezed,Object? gate = freezed,Object? scheduledDeparture = freezed,Object? arrivalAirport = freezed,Object? scheduledArrival = freezed,Object? seat = freezed,Object? boardingGroup = freezed,Object? hasCheckedBag = freezed,Object? passengerNames = freezed,}) {
  return _then(_FlightUpdateDto(
direction: freezed == direction ? _self.direction : direction // ignore: cast_nullable_to_non_nullable
as String?,airline: freezed == airline ? _self.airline : airline // ignore: cast_nullable_to_non_nullable
as String?,flightNumber: freezed == flightNumber ? _self.flightNumber : flightNumber // ignore: cast_nullable_to_non_nullable
as String?,confirmationCode: freezed == confirmationCode ? _self.confirmationCode : confirmationCode // ignore: cast_nullable_to_non_nullable
as String?,departureAirport: freezed == departureAirport ? _self.departureAirport : departureAirport // ignore: cast_nullable_to_non_nullable
as String?,terminal: freezed == terminal ? _self.terminal : terminal // ignore: cast_nullable_to_non_nullable
as String?,gate: freezed == gate ? _self.gate : gate // ignore: cast_nullable_to_non_nullable
as String?,scheduledDeparture: freezed == scheduledDeparture ? _self.scheduledDeparture : scheduledDeparture // ignore: cast_nullable_to_non_nullable
as TimeTriplet?,arrivalAirport: freezed == arrivalAirport ? _self.arrivalAirport : arrivalAirport // ignore: cast_nullable_to_non_nullable
as String?,scheduledArrival: freezed == scheduledArrival ? _self.scheduledArrival : scheduledArrival // ignore: cast_nullable_to_non_nullable
as TimeTriplet?,seat: freezed == seat ? _self.seat : seat // ignore: cast_nullable_to_non_nullable
as String?,boardingGroup: freezed == boardingGroup ? _self.boardingGroup : boardingGroup // ignore: cast_nullable_to_non_nullable
as String?,hasCheckedBag: freezed == hasCheckedBag ? _self.hasCheckedBag : hasCheckedBag // ignore: cast_nullable_to_non_nullable
as bool?,passengerNames: freezed == passengerNames ? _self._passengerNames : passengerNames // ignore: cast_nullable_to_non_nullable
as List<String>?,
  ));
}

/// Create a copy of FlightUpdateDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TimeTripletCopyWith<$Res>? get scheduledDeparture {
    if (_self.scheduledDeparture == null) {
    return null;
  }

  return $TimeTripletCopyWith<$Res>(_self.scheduledDeparture!, (value) {
    return _then(_self.copyWith(scheduledDeparture: value));
  });
}/// Create a copy of FlightUpdateDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TimeTripletCopyWith<$Res>? get scheduledArrival {
    if (_self.scheduledArrival == null) {
    return null;
  }

  return $TimeTripletCopyWith<$Res>(_self.scheduledArrival!, (value) {
    return _then(_self.copyWith(scheduledArrival: value));
  });
}
}


/// @nodoc
mixin _$ApiFlightResponseDto {

 FlightDto get data;
/// Create a copy of ApiFlightResponseDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ApiFlightResponseDtoCopyWith<ApiFlightResponseDto> get copyWith => _$ApiFlightResponseDtoCopyWithImpl<ApiFlightResponseDto>(this as ApiFlightResponseDto, _$identity);

  /// Serializes this ApiFlightResponseDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ApiFlightResponseDto&&(identical(other.data, data) || other.data == data));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,data);

@override
String toString() {
  return 'ApiFlightResponseDto(data: $data)';
}


}

/// @nodoc
abstract mixin class $ApiFlightResponseDtoCopyWith<$Res>  {
  factory $ApiFlightResponseDtoCopyWith(ApiFlightResponseDto value, $Res Function(ApiFlightResponseDto) _then) = _$ApiFlightResponseDtoCopyWithImpl;
@useResult
$Res call({
 FlightDto data
});


$FlightDtoCopyWith<$Res> get data;

}
/// @nodoc
class _$ApiFlightResponseDtoCopyWithImpl<$Res>
    implements $ApiFlightResponseDtoCopyWith<$Res> {
  _$ApiFlightResponseDtoCopyWithImpl(this._self, this._then);

  final ApiFlightResponseDto _self;
  final $Res Function(ApiFlightResponseDto) _then;

/// Create a copy of ApiFlightResponseDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? data = null,}) {
  return _then(ApiFlightResponseDto(
data: null == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as FlightDto,
  ));
}
/// Create a copy of ApiFlightResponseDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$FlightDtoCopyWith<$Res> get data {
  
  return $FlightDtoCopyWith<$Res>(_self.data, (value) {
    return _then(_self.copyWith(data: value));
  });
}
}


/// Adds pattern-matching-related methods to [ApiFlightResponseDto].
extension ApiFlightResponseDtoPatterns on ApiFlightResponseDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ApiFlightResponseDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ApiFlightResponseDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ApiFlightResponseDto value)  $default,){
final _that = this;
switch (_that) {
case _ApiFlightResponseDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ApiFlightResponseDto value)?  $default,){
final _that = this;
switch (_that) {
case _ApiFlightResponseDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( FlightDto data)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ApiFlightResponseDto() when $default != null:
return $default(_that.data);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( FlightDto data)  $default,) {final _that = this;
switch (_that) {
case _ApiFlightResponseDto():
return $default(_that.data);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( FlightDto data)?  $default,) {final _that = this;
switch (_that) {
case _ApiFlightResponseDto() when $default != null:
return $default(_that.data);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ApiFlightResponseDto implements ApiFlightResponseDto {
  const _ApiFlightResponseDto({required this.data});
  factory _ApiFlightResponseDto.fromJson(Map<String, dynamic> json) => _$ApiFlightResponseDtoFromJson(json);

@override final  FlightDto data;

/// Create a copy of ApiFlightResponseDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ApiFlightResponseDtoCopyWith<_ApiFlightResponseDto> get copyWith => __$ApiFlightResponseDtoCopyWithImpl<_ApiFlightResponseDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ApiFlightResponseDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ApiFlightResponseDto&&(identical(other.data, data) || other.data == data));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,data);

@override
String toString() {
  return 'ApiFlightResponseDto(data: $data)';
}


}

/// @nodoc
abstract mixin class _$ApiFlightResponseDtoCopyWith<$Res> implements $ApiFlightResponseDtoCopyWith<$Res> {
  factory _$ApiFlightResponseDtoCopyWith(_ApiFlightResponseDto value, $Res Function(_ApiFlightResponseDto) _then) = __$ApiFlightResponseDtoCopyWithImpl;
@override @useResult
$Res call({
 FlightDto data
});


@override $FlightDtoCopyWith<$Res> get data;

}
/// @nodoc
class __$ApiFlightResponseDtoCopyWithImpl<$Res>
    implements _$ApiFlightResponseDtoCopyWith<$Res> {
  __$ApiFlightResponseDtoCopyWithImpl(this._self, this._then);

  final _ApiFlightResponseDto _self;
  final $Res Function(_ApiFlightResponseDto) _then;

/// Create a copy of ApiFlightResponseDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? data = null,}) {
  return _then(_ApiFlightResponseDto(
data: null == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as FlightDto,
  ));
}

/// Create a copy of ApiFlightResponseDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$FlightDtoCopyWith<$Res> get data {
  
  return $FlightDtoCopyWith<$Res>(_self.data, (value) {
    return _then(_self.copyWith(data: value));
  });
}
}


/// @nodoc
mixin _$ParkingDto {

 String get id; String get tripId; String get userId; String get cardType; DateTime get createdAt; DateTime get updatedAt; int get schemaVersion; bool get isDeleted; String? get lotName; String? get address; String? get spotNumber; String? get landmark; TimeTriplet? get entryTime; TimeTriplet? get exitTime; double? get dailyRate; bool? get hasShuttle; String? get shuttleFrequency; bool? get needsPhoneReservation; String? get shuttlePhone;
/// Create a copy of ParkingDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ParkingDtoCopyWith<ParkingDto> get copyWith => _$ParkingDtoCopyWithImpl<ParkingDto>(this as ParkingDto, _$identity);

  /// Serializes this ParkingDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ParkingDto&&(identical(other.id, id) || other.id == id)&&(identical(other.tripId, tripId) || other.tripId == tripId)&&(identical(other.userId, userId) || other.userId == userId)&&(identical(other.cardType, cardType) || other.cardType == cardType)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.schemaVersion, schemaVersion) || other.schemaVersion == schemaVersion)&&(identical(other.isDeleted, isDeleted) || other.isDeleted == isDeleted)&&(identical(other.lotName, lotName) || other.lotName == lotName)&&(identical(other.address, address) || other.address == address)&&(identical(other.spotNumber, spotNumber) || other.spotNumber == spotNumber)&&(identical(other.landmark, landmark) || other.landmark == landmark)&&(identical(other.entryTime, entryTime) || other.entryTime == entryTime)&&(identical(other.exitTime, exitTime) || other.exitTime == exitTime)&&(identical(other.dailyRate, dailyRate) || other.dailyRate == dailyRate)&&(identical(other.hasShuttle, hasShuttle) || other.hasShuttle == hasShuttle)&&(identical(other.shuttleFrequency, shuttleFrequency) || other.shuttleFrequency == shuttleFrequency)&&(identical(other.needsPhoneReservation, needsPhoneReservation) || other.needsPhoneReservation == needsPhoneReservation)&&(identical(other.shuttlePhone, shuttlePhone) || other.shuttlePhone == shuttlePhone));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hashAll([runtimeType,id,tripId,userId,cardType,createdAt,updatedAt,schemaVersion,isDeleted,lotName,address,spotNumber,landmark,entryTime,exitTime,dailyRate,hasShuttle,shuttleFrequency,needsPhoneReservation,shuttlePhone]);

@override
String toString() {
  return 'ParkingDto(id: $id, tripId: $tripId, userId: $userId, cardType: $cardType, createdAt: $createdAt, updatedAt: $updatedAt, schemaVersion: $schemaVersion, isDeleted: $isDeleted, lotName: $lotName, address: $address, spotNumber: $spotNumber, landmark: $landmark, entryTime: $entryTime, exitTime: $exitTime, dailyRate: $dailyRate, hasShuttle: $hasShuttle, shuttleFrequency: $shuttleFrequency, needsPhoneReservation: $needsPhoneReservation, shuttlePhone: $shuttlePhone)';
}


}

/// @nodoc
abstract mixin class $ParkingDtoCopyWith<$Res>  {
  factory $ParkingDtoCopyWith(ParkingDto value, $Res Function(ParkingDto) _then) = _$ParkingDtoCopyWithImpl;
@useResult
$Res call({
 String id, String tripId, String userId, String cardType, DateTime createdAt, DateTime updatedAt, int schemaVersion, bool isDeleted, String? lotName, String? address, String? spotNumber, String? landmark, TimeTriplet? entryTime, TimeTriplet? exitTime, double? dailyRate, bool? hasShuttle, String? shuttleFrequency, bool? needsPhoneReservation, String? shuttlePhone
});


$TimeTripletCopyWith<$Res>? get entryTime;$TimeTripletCopyWith<$Res>? get exitTime;

}
/// @nodoc
class _$ParkingDtoCopyWithImpl<$Res>
    implements $ParkingDtoCopyWith<$Res> {
  _$ParkingDtoCopyWithImpl(this._self, this._then);

  final ParkingDto _self;
  final $Res Function(ParkingDto) _then;

/// Create a copy of ParkingDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? tripId = null,Object? userId = null,Object? cardType = null,Object? createdAt = null,Object? updatedAt = null,Object? schemaVersion = null,Object? isDeleted = null,Object? lotName = freezed,Object? address = freezed,Object? spotNumber = freezed,Object? landmark = freezed,Object? entryTime = freezed,Object? exitTime = freezed,Object? dailyRate = freezed,Object? hasShuttle = freezed,Object? shuttleFrequency = freezed,Object? needsPhoneReservation = freezed,Object? shuttlePhone = freezed,}) {
  return _then(ParkingDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,tripId: null == tripId ? _self.tripId : tripId // ignore: cast_nullable_to_non_nullable
as String,userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String,cardType: null == cardType ? _self.cardType : cardType // ignore: cast_nullable_to_non_nullable
as String,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,schemaVersion: null == schemaVersion ? _self.schemaVersion : schemaVersion // ignore: cast_nullable_to_non_nullable
as int,isDeleted: null == isDeleted ? _self.isDeleted : isDeleted // ignore: cast_nullable_to_non_nullable
as bool,lotName: freezed == lotName ? _self.lotName : lotName // ignore: cast_nullable_to_non_nullable
as String?,address: freezed == address ? _self.address : address // ignore: cast_nullable_to_non_nullable
as String?,spotNumber: freezed == spotNumber ? _self.spotNumber : spotNumber // ignore: cast_nullable_to_non_nullable
as String?,landmark: freezed == landmark ? _self.landmark : landmark // ignore: cast_nullable_to_non_nullable
as String?,entryTime: freezed == entryTime ? _self.entryTime : entryTime // ignore: cast_nullable_to_non_nullable
as TimeTriplet?,exitTime: freezed == exitTime ? _self.exitTime : exitTime // ignore: cast_nullable_to_non_nullable
as TimeTriplet?,dailyRate: freezed == dailyRate ? _self.dailyRate : dailyRate // ignore: cast_nullable_to_non_nullable
as double?,hasShuttle: freezed == hasShuttle ? _self.hasShuttle : hasShuttle // ignore: cast_nullable_to_non_nullable
as bool?,shuttleFrequency: freezed == shuttleFrequency ? _self.shuttleFrequency : shuttleFrequency // ignore: cast_nullable_to_non_nullable
as String?,needsPhoneReservation: freezed == needsPhoneReservation ? _self.needsPhoneReservation : needsPhoneReservation // ignore: cast_nullable_to_non_nullable
as bool?,shuttlePhone: freezed == shuttlePhone ? _self.shuttlePhone : shuttlePhone // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}
/// Create a copy of ParkingDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TimeTripletCopyWith<$Res>? get entryTime {
    if (_self.entryTime == null) {
    return null;
  }

  return $TimeTripletCopyWith<$Res>(_self.entryTime!, (value) {
    return _then(_self.copyWith(entryTime: value));
  });
}/// Create a copy of ParkingDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TimeTripletCopyWith<$Res>? get exitTime {
    if (_self.exitTime == null) {
    return null;
  }

  return $TimeTripletCopyWith<$Res>(_self.exitTime!, (value) {
    return _then(_self.copyWith(exitTime: value));
  });
}
}


/// Adds pattern-matching-related methods to [ParkingDto].
extension ParkingDtoPatterns on ParkingDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ParkingDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ParkingDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ParkingDto value)  $default,){
final _that = this;
switch (_that) {
case _ParkingDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ParkingDto value)?  $default,){
final _that = this;
switch (_that) {
case _ParkingDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String tripId,  String userId,  String cardType,  DateTime createdAt,  DateTime updatedAt,  int schemaVersion,  bool isDeleted,  String? lotName,  String? address,  String? spotNumber,  String? landmark,  TimeTriplet? entryTime,  TimeTriplet? exitTime,  double? dailyRate,  bool? hasShuttle,  String? shuttleFrequency,  bool? needsPhoneReservation,  String? shuttlePhone)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ParkingDto() when $default != null:
return $default(_that.id,_that.tripId,_that.userId,_that.cardType,_that.createdAt,_that.updatedAt,_that.schemaVersion,_that.isDeleted,_that.lotName,_that.address,_that.spotNumber,_that.landmark,_that.entryTime,_that.exitTime,_that.dailyRate,_that.hasShuttle,_that.shuttleFrequency,_that.needsPhoneReservation,_that.shuttlePhone);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String tripId,  String userId,  String cardType,  DateTime createdAt,  DateTime updatedAt,  int schemaVersion,  bool isDeleted,  String? lotName,  String? address,  String? spotNumber,  String? landmark,  TimeTriplet? entryTime,  TimeTriplet? exitTime,  double? dailyRate,  bool? hasShuttle,  String? shuttleFrequency,  bool? needsPhoneReservation,  String? shuttlePhone)  $default,) {final _that = this;
switch (_that) {
case _ParkingDto():
return $default(_that.id,_that.tripId,_that.userId,_that.cardType,_that.createdAt,_that.updatedAt,_that.schemaVersion,_that.isDeleted,_that.lotName,_that.address,_that.spotNumber,_that.landmark,_that.entryTime,_that.exitTime,_that.dailyRate,_that.hasShuttle,_that.shuttleFrequency,_that.needsPhoneReservation,_that.shuttlePhone);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String tripId,  String userId,  String cardType,  DateTime createdAt,  DateTime updatedAt,  int schemaVersion,  bool isDeleted,  String? lotName,  String? address,  String? spotNumber,  String? landmark,  TimeTriplet? entryTime,  TimeTriplet? exitTime,  double? dailyRate,  bool? hasShuttle,  String? shuttleFrequency,  bool? needsPhoneReservation,  String? shuttlePhone)?  $default,) {final _that = this;
switch (_that) {
case _ParkingDto() when $default != null:
return $default(_that.id,_that.tripId,_that.userId,_that.cardType,_that.createdAt,_that.updatedAt,_that.schemaVersion,_that.isDeleted,_that.lotName,_that.address,_that.spotNumber,_that.landmark,_that.entryTime,_that.exitTime,_that.dailyRate,_that.hasShuttle,_that.shuttleFrequency,_that.needsPhoneReservation,_that.shuttlePhone);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ParkingDto implements ParkingDto {
  const _ParkingDto({required this.id, required this.tripId, required this.userId, required this.cardType, required this.createdAt, required this.updatedAt, required this.schemaVersion, required this.isDeleted, this.lotName, this.address, this.spotNumber, this.landmark, this.entryTime, this.exitTime, this.dailyRate, this.hasShuttle, this.shuttleFrequency, this.needsPhoneReservation, this.shuttlePhone});
  factory _ParkingDto.fromJson(Map<String, dynamic> json) => _$ParkingDtoFromJson(json);

@override final  String id;
@override final  String tripId;
@override final  String userId;
@override final  String cardType;
@override final  DateTime createdAt;
@override final  DateTime updatedAt;
@override final  int schemaVersion;
@override final  bool isDeleted;
@override final  String? lotName;
@override final  String? address;
@override final  String? spotNumber;
@override final  String? landmark;
@override final  TimeTriplet? entryTime;
@override final  TimeTriplet? exitTime;
@override final  double? dailyRate;
@override final  bool? hasShuttle;
@override final  String? shuttleFrequency;
@override final  bool? needsPhoneReservation;
@override final  String? shuttlePhone;

/// Create a copy of ParkingDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ParkingDtoCopyWith<_ParkingDto> get copyWith => __$ParkingDtoCopyWithImpl<_ParkingDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ParkingDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ParkingDto&&(identical(other.id, id) || other.id == id)&&(identical(other.tripId, tripId) || other.tripId == tripId)&&(identical(other.userId, userId) || other.userId == userId)&&(identical(other.cardType, cardType) || other.cardType == cardType)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.schemaVersion, schemaVersion) || other.schemaVersion == schemaVersion)&&(identical(other.isDeleted, isDeleted) || other.isDeleted == isDeleted)&&(identical(other.lotName, lotName) || other.lotName == lotName)&&(identical(other.address, address) || other.address == address)&&(identical(other.spotNumber, spotNumber) || other.spotNumber == spotNumber)&&(identical(other.landmark, landmark) || other.landmark == landmark)&&(identical(other.entryTime, entryTime) || other.entryTime == entryTime)&&(identical(other.exitTime, exitTime) || other.exitTime == exitTime)&&(identical(other.dailyRate, dailyRate) || other.dailyRate == dailyRate)&&(identical(other.hasShuttle, hasShuttle) || other.hasShuttle == hasShuttle)&&(identical(other.shuttleFrequency, shuttleFrequency) || other.shuttleFrequency == shuttleFrequency)&&(identical(other.needsPhoneReservation, needsPhoneReservation) || other.needsPhoneReservation == needsPhoneReservation)&&(identical(other.shuttlePhone, shuttlePhone) || other.shuttlePhone == shuttlePhone));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hashAll([runtimeType,id,tripId,userId,cardType,createdAt,updatedAt,schemaVersion,isDeleted,lotName,address,spotNumber,landmark,entryTime,exitTime,dailyRate,hasShuttle,shuttleFrequency,needsPhoneReservation,shuttlePhone]);

@override
String toString() {
  return 'ParkingDto(id: $id, tripId: $tripId, userId: $userId, cardType: $cardType, createdAt: $createdAt, updatedAt: $updatedAt, schemaVersion: $schemaVersion, isDeleted: $isDeleted, lotName: $lotName, address: $address, spotNumber: $spotNumber, landmark: $landmark, entryTime: $entryTime, exitTime: $exitTime, dailyRate: $dailyRate, hasShuttle: $hasShuttle, shuttleFrequency: $shuttleFrequency, needsPhoneReservation: $needsPhoneReservation, shuttlePhone: $shuttlePhone)';
}


}

/// @nodoc
abstract mixin class _$ParkingDtoCopyWith<$Res> implements $ParkingDtoCopyWith<$Res> {
  factory _$ParkingDtoCopyWith(_ParkingDto value, $Res Function(_ParkingDto) _then) = __$ParkingDtoCopyWithImpl;
@override @useResult
$Res call({
 String id, String tripId, String userId, String cardType, DateTime createdAt, DateTime updatedAt, int schemaVersion, bool isDeleted, String? lotName, String? address, String? spotNumber, String? landmark, TimeTriplet? entryTime, TimeTriplet? exitTime, double? dailyRate, bool? hasShuttle, String? shuttleFrequency, bool? needsPhoneReservation, String? shuttlePhone
});


@override $TimeTripletCopyWith<$Res>? get entryTime;@override $TimeTripletCopyWith<$Res>? get exitTime;

}
/// @nodoc
class __$ParkingDtoCopyWithImpl<$Res>
    implements _$ParkingDtoCopyWith<$Res> {
  __$ParkingDtoCopyWithImpl(this._self, this._then);

  final _ParkingDto _self;
  final $Res Function(_ParkingDto) _then;

/// Create a copy of ParkingDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? tripId = null,Object? userId = null,Object? cardType = null,Object? createdAt = null,Object? updatedAt = null,Object? schemaVersion = null,Object? isDeleted = null,Object? lotName = freezed,Object? address = freezed,Object? spotNumber = freezed,Object? landmark = freezed,Object? entryTime = freezed,Object? exitTime = freezed,Object? dailyRate = freezed,Object? hasShuttle = freezed,Object? shuttleFrequency = freezed,Object? needsPhoneReservation = freezed,Object? shuttlePhone = freezed,}) {
  return _then(_ParkingDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,tripId: null == tripId ? _self.tripId : tripId // ignore: cast_nullable_to_non_nullable
as String,userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String,cardType: null == cardType ? _self.cardType : cardType // ignore: cast_nullable_to_non_nullable
as String,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,schemaVersion: null == schemaVersion ? _self.schemaVersion : schemaVersion // ignore: cast_nullable_to_non_nullable
as int,isDeleted: null == isDeleted ? _self.isDeleted : isDeleted // ignore: cast_nullable_to_non_nullable
as bool,lotName: freezed == lotName ? _self.lotName : lotName // ignore: cast_nullable_to_non_nullable
as String?,address: freezed == address ? _self.address : address // ignore: cast_nullable_to_non_nullable
as String?,spotNumber: freezed == spotNumber ? _self.spotNumber : spotNumber // ignore: cast_nullable_to_non_nullable
as String?,landmark: freezed == landmark ? _self.landmark : landmark // ignore: cast_nullable_to_non_nullable
as String?,entryTime: freezed == entryTime ? _self.entryTime : entryTime // ignore: cast_nullable_to_non_nullable
as TimeTriplet?,exitTime: freezed == exitTime ? _self.exitTime : exitTime // ignore: cast_nullable_to_non_nullable
as TimeTriplet?,dailyRate: freezed == dailyRate ? _self.dailyRate : dailyRate // ignore: cast_nullable_to_non_nullable
as double?,hasShuttle: freezed == hasShuttle ? _self.hasShuttle : hasShuttle // ignore: cast_nullable_to_non_nullable
as bool?,shuttleFrequency: freezed == shuttleFrequency ? _self.shuttleFrequency : shuttleFrequency // ignore: cast_nullable_to_non_nullable
as String?,needsPhoneReservation: freezed == needsPhoneReservation ? _self.needsPhoneReservation : needsPhoneReservation // ignore: cast_nullable_to_non_nullable
as bool?,shuttlePhone: freezed == shuttlePhone ? _self.shuttlePhone : shuttlePhone // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

/// Create a copy of ParkingDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TimeTripletCopyWith<$Res>? get entryTime {
    if (_self.entryTime == null) {
    return null;
  }

  return $TimeTripletCopyWith<$Res>(_self.entryTime!, (value) {
    return _then(_self.copyWith(entryTime: value));
  });
}/// Create a copy of ParkingDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TimeTripletCopyWith<$Res>? get exitTime {
    if (_self.exitTime == null) {
    return null;
  }

  return $TimeTripletCopyWith<$Res>(_self.exitTime!, (value) {
    return _then(_self.copyWith(exitTime: value));
  });
}
}


/// @nodoc
mixin _$PaginatedParkingDto {

 List<ParkingDto> get data; int get count;
/// Create a copy of PaginatedParkingDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PaginatedParkingDtoCopyWith<PaginatedParkingDto> get copyWith => _$PaginatedParkingDtoCopyWithImpl<PaginatedParkingDto>(this as PaginatedParkingDto, _$identity);

  /// Serializes this PaginatedParkingDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PaginatedParkingDto&&const DeepCollectionEquality().equals(other.data, data)&&(identical(other.count, count) || other.count == count));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(data),count);

@override
String toString() {
  return 'PaginatedParkingDto(data: $data, count: $count)';
}


}

/// @nodoc
abstract mixin class $PaginatedParkingDtoCopyWith<$Res>  {
  factory $PaginatedParkingDtoCopyWith(PaginatedParkingDto value, $Res Function(PaginatedParkingDto) _then) = _$PaginatedParkingDtoCopyWithImpl;
@useResult
$Res call({
 List<ParkingDto> data, int count
});




}
/// @nodoc
class _$PaginatedParkingDtoCopyWithImpl<$Res>
    implements $PaginatedParkingDtoCopyWith<$Res> {
  _$PaginatedParkingDtoCopyWithImpl(this._self, this._then);

  final PaginatedParkingDto _self;
  final $Res Function(PaginatedParkingDto) _then;

/// Create a copy of PaginatedParkingDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? data = null,Object? count = null,}) {
  return _then(PaginatedParkingDto(
data: null == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as List<ParkingDto>,count: null == count ? _self.count : count // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [PaginatedParkingDto].
extension PaginatedParkingDtoPatterns on PaginatedParkingDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PaginatedParkingDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PaginatedParkingDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PaginatedParkingDto value)  $default,){
final _that = this;
switch (_that) {
case _PaginatedParkingDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PaginatedParkingDto value)?  $default,){
final _that = this;
switch (_that) {
case _PaginatedParkingDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<ParkingDto> data,  int count)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PaginatedParkingDto() when $default != null:
return $default(_that.data,_that.count);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<ParkingDto> data,  int count)  $default,) {final _that = this;
switch (_that) {
case _PaginatedParkingDto():
return $default(_that.data,_that.count);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<ParkingDto> data,  int count)?  $default,) {final _that = this;
switch (_that) {
case _PaginatedParkingDto() when $default != null:
return $default(_that.data,_that.count);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PaginatedParkingDto implements PaginatedParkingDto {
  const _PaginatedParkingDto({required  List<ParkingDto> data, required this.count}): _data = data;
  factory _PaginatedParkingDto.fromJson(Map<String, dynamic> json) => _$PaginatedParkingDtoFromJson(json);

 final  List<ParkingDto> _data;
@override List<ParkingDto> get data {
  if (_data is EqualUnmodifiableListView) return _data;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_data);
}

@override final  int count;

/// Create a copy of PaginatedParkingDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PaginatedParkingDtoCopyWith<_PaginatedParkingDto> get copyWith => __$PaginatedParkingDtoCopyWithImpl<_PaginatedParkingDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PaginatedParkingDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PaginatedParkingDto&&const DeepCollectionEquality().equals(other._data, _data)&&(identical(other.count, count) || other.count == count));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_data),count);

@override
String toString() {
  return 'PaginatedParkingDto(data: $data, count: $count)';
}


}

/// @nodoc
abstract mixin class _$PaginatedParkingDtoCopyWith<$Res> implements $PaginatedParkingDtoCopyWith<$Res> {
  factory _$PaginatedParkingDtoCopyWith(_PaginatedParkingDto value, $Res Function(_PaginatedParkingDto) _then) = __$PaginatedParkingDtoCopyWithImpl;
@override @useResult
$Res call({
 List<ParkingDto> data, int count
});




}
/// @nodoc
class __$PaginatedParkingDtoCopyWithImpl<$Res>
    implements _$PaginatedParkingDtoCopyWith<$Res> {
  __$PaginatedParkingDtoCopyWithImpl(this._self, this._then);

  final _PaginatedParkingDto _self;
  final $Res Function(_PaginatedParkingDto) _then;

/// Create a copy of PaginatedParkingDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? data = null,Object? count = null,}) {
  return _then(_PaginatedParkingDto(
data: null == data ? _self._data : data // ignore: cast_nullable_to_non_nullable
as List<ParkingDto>,count: null == count ? _self.count : count // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$ParkingCreateDto {

 String? get lotName; String? get address; String? get spotNumber; String? get landmark; TimeTriplet? get entryTime; TimeTriplet? get exitTime; double? get dailyRate; bool? get hasShuttle; String? get shuttleFrequency; bool? get needsPhoneReservation; String? get shuttlePhone;
/// Create a copy of ParkingCreateDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ParkingCreateDtoCopyWith<ParkingCreateDto> get copyWith => _$ParkingCreateDtoCopyWithImpl<ParkingCreateDto>(this as ParkingCreateDto, _$identity);

  /// Serializes this ParkingCreateDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ParkingCreateDto&&(identical(other.lotName, lotName) || other.lotName == lotName)&&(identical(other.address, address) || other.address == address)&&(identical(other.spotNumber, spotNumber) || other.spotNumber == spotNumber)&&(identical(other.landmark, landmark) || other.landmark == landmark)&&(identical(other.entryTime, entryTime) || other.entryTime == entryTime)&&(identical(other.exitTime, exitTime) || other.exitTime == exitTime)&&(identical(other.dailyRate, dailyRate) || other.dailyRate == dailyRate)&&(identical(other.hasShuttle, hasShuttle) || other.hasShuttle == hasShuttle)&&(identical(other.shuttleFrequency, shuttleFrequency) || other.shuttleFrequency == shuttleFrequency)&&(identical(other.needsPhoneReservation, needsPhoneReservation) || other.needsPhoneReservation == needsPhoneReservation)&&(identical(other.shuttlePhone, shuttlePhone) || other.shuttlePhone == shuttlePhone));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,lotName,address,spotNumber,landmark,entryTime,exitTime,dailyRate,hasShuttle,shuttleFrequency,needsPhoneReservation,shuttlePhone);

@override
String toString() {
  return 'ParkingCreateDto(lotName: $lotName, address: $address, spotNumber: $spotNumber, landmark: $landmark, entryTime: $entryTime, exitTime: $exitTime, dailyRate: $dailyRate, hasShuttle: $hasShuttle, shuttleFrequency: $shuttleFrequency, needsPhoneReservation: $needsPhoneReservation, shuttlePhone: $shuttlePhone)';
}


}

/// @nodoc
abstract mixin class $ParkingCreateDtoCopyWith<$Res>  {
  factory $ParkingCreateDtoCopyWith(ParkingCreateDto value, $Res Function(ParkingCreateDto) _then) = _$ParkingCreateDtoCopyWithImpl;
@useResult
$Res call({
 String? lotName, String? address, String? spotNumber, String? landmark, TimeTriplet? entryTime, TimeTriplet? exitTime, double? dailyRate, bool? hasShuttle, String? shuttleFrequency, bool? needsPhoneReservation, String? shuttlePhone
});


$TimeTripletCopyWith<$Res>? get entryTime;$TimeTripletCopyWith<$Res>? get exitTime;

}
/// @nodoc
class _$ParkingCreateDtoCopyWithImpl<$Res>
    implements $ParkingCreateDtoCopyWith<$Res> {
  _$ParkingCreateDtoCopyWithImpl(this._self, this._then);

  final ParkingCreateDto _self;
  final $Res Function(ParkingCreateDto) _then;

/// Create a copy of ParkingCreateDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? lotName = freezed,Object? address = freezed,Object? spotNumber = freezed,Object? landmark = freezed,Object? entryTime = freezed,Object? exitTime = freezed,Object? dailyRate = freezed,Object? hasShuttle = freezed,Object? shuttleFrequency = freezed,Object? needsPhoneReservation = freezed,Object? shuttlePhone = freezed,}) {
  return _then(ParkingCreateDto(
lotName: freezed == lotName ? _self.lotName : lotName // ignore: cast_nullable_to_non_nullable
as String?,address: freezed == address ? _self.address : address // ignore: cast_nullable_to_non_nullable
as String?,spotNumber: freezed == spotNumber ? _self.spotNumber : spotNumber // ignore: cast_nullable_to_non_nullable
as String?,landmark: freezed == landmark ? _self.landmark : landmark // ignore: cast_nullable_to_non_nullable
as String?,entryTime: freezed == entryTime ? _self.entryTime : entryTime // ignore: cast_nullable_to_non_nullable
as TimeTriplet?,exitTime: freezed == exitTime ? _self.exitTime : exitTime // ignore: cast_nullable_to_non_nullable
as TimeTriplet?,dailyRate: freezed == dailyRate ? _self.dailyRate : dailyRate // ignore: cast_nullable_to_non_nullable
as double?,hasShuttle: freezed == hasShuttle ? _self.hasShuttle : hasShuttle // ignore: cast_nullable_to_non_nullable
as bool?,shuttleFrequency: freezed == shuttleFrequency ? _self.shuttleFrequency : shuttleFrequency // ignore: cast_nullable_to_non_nullable
as String?,needsPhoneReservation: freezed == needsPhoneReservation ? _self.needsPhoneReservation : needsPhoneReservation // ignore: cast_nullable_to_non_nullable
as bool?,shuttlePhone: freezed == shuttlePhone ? _self.shuttlePhone : shuttlePhone // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}
/// Create a copy of ParkingCreateDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TimeTripletCopyWith<$Res>? get entryTime {
    if (_self.entryTime == null) {
    return null;
  }

  return $TimeTripletCopyWith<$Res>(_self.entryTime!, (value) {
    return _then(_self.copyWith(entryTime: value));
  });
}/// Create a copy of ParkingCreateDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TimeTripletCopyWith<$Res>? get exitTime {
    if (_self.exitTime == null) {
    return null;
  }

  return $TimeTripletCopyWith<$Res>(_self.exitTime!, (value) {
    return _then(_self.copyWith(exitTime: value));
  });
}
}


/// Adds pattern-matching-related methods to [ParkingCreateDto].
extension ParkingCreateDtoPatterns on ParkingCreateDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ParkingCreateDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ParkingCreateDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ParkingCreateDto value)  $default,){
final _that = this;
switch (_that) {
case _ParkingCreateDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ParkingCreateDto value)?  $default,){
final _that = this;
switch (_that) {
case _ParkingCreateDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? lotName,  String? address,  String? spotNumber,  String? landmark,  TimeTriplet? entryTime,  TimeTriplet? exitTime,  double? dailyRate,  bool? hasShuttle,  String? shuttleFrequency,  bool? needsPhoneReservation,  String? shuttlePhone)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ParkingCreateDto() when $default != null:
return $default(_that.lotName,_that.address,_that.spotNumber,_that.landmark,_that.entryTime,_that.exitTime,_that.dailyRate,_that.hasShuttle,_that.shuttleFrequency,_that.needsPhoneReservation,_that.shuttlePhone);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? lotName,  String? address,  String? spotNumber,  String? landmark,  TimeTriplet? entryTime,  TimeTriplet? exitTime,  double? dailyRate,  bool? hasShuttle,  String? shuttleFrequency,  bool? needsPhoneReservation,  String? shuttlePhone)  $default,) {final _that = this;
switch (_that) {
case _ParkingCreateDto():
return $default(_that.lotName,_that.address,_that.spotNumber,_that.landmark,_that.entryTime,_that.exitTime,_that.dailyRate,_that.hasShuttle,_that.shuttleFrequency,_that.needsPhoneReservation,_that.shuttlePhone);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? lotName,  String? address,  String? spotNumber,  String? landmark,  TimeTriplet? entryTime,  TimeTriplet? exitTime,  double? dailyRate,  bool? hasShuttle,  String? shuttleFrequency,  bool? needsPhoneReservation,  String? shuttlePhone)?  $default,) {final _that = this;
switch (_that) {
case _ParkingCreateDto() when $default != null:
return $default(_that.lotName,_that.address,_that.spotNumber,_that.landmark,_that.entryTime,_that.exitTime,_that.dailyRate,_that.hasShuttle,_that.shuttleFrequency,_that.needsPhoneReservation,_that.shuttlePhone);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ParkingCreateDto implements ParkingCreateDto {
  const _ParkingCreateDto({this.lotName, this.address, this.spotNumber, this.landmark, this.entryTime, this.exitTime, this.dailyRate, this.hasShuttle, this.shuttleFrequency, this.needsPhoneReservation, this.shuttlePhone});
  factory _ParkingCreateDto.fromJson(Map<String, dynamic> json) => _$ParkingCreateDtoFromJson(json);

@override final  String? lotName;
@override final  String? address;
@override final  String? spotNumber;
@override final  String? landmark;
@override final  TimeTriplet? entryTime;
@override final  TimeTriplet? exitTime;
@override final  double? dailyRate;
@override final  bool? hasShuttle;
@override final  String? shuttleFrequency;
@override final  bool? needsPhoneReservation;
@override final  String? shuttlePhone;

/// Create a copy of ParkingCreateDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ParkingCreateDtoCopyWith<_ParkingCreateDto> get copyWith => __$ParkingCreateDtoCopyWithImpl<_ParkingCreateDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ParkingCreateDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ParkingCreateDto&&(identical(other.lotName, lotName) || other.lotName == lotName)&&(identical(other.address, address) || other.address == address)&&(identical(other.spotNumber, spotNumber) || other.spotNumber == spotNumber)&&(identical(other.landmark, landmark) || other.landmark == landmark)&&(identical(other.entryTime, entryTime) || other.entryTime == entryTime)&&(identical(other.exitTime, exitTime) || other.exitTime == exitTime)&&(identical(other.dailyRate, dailyRate) || other.dailyRate == dailyRate)&&(identical(other.hasShuttle, hasShuttle) || other.hasShuttle == hasShuttle)&&(identical(other.shuttleFrequency, shuttleFrequency) || other.shuttleFrequency == shuttleFrequency)&&(identical(other.needsPhoneReservation, needsPhoneReservation) || other.needsPhoneReservation == needsPhoneReservation)&&(identical(other.shuttlePhone, shuttlePhone) || other.shuttlePhone == shuttlePhone));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,lotName,address,spotNumber,landmark,entryTime,exitTime,dailyRate,hasShuttle,shuttleFrequency,needsPhoneReservation,shuttlePhone);

@override
String toString() {
  return 'ParkingCreateDto(lotName: $lotName, address: $address, spotNumber: $spotNumber, landmark: $landmark, entryTime: $entryTime, exitTime: $exitTime, dailyRate: $dailyRate, hasShuttle: $hasShuttle, shuttleFrequency: $shuttleFrequency, needsPhoneReservation: $needsPhoneReservation, shuttlePhone: $shuttlePhone)';
}


}

/// @nodoc
abstract mixin class _$ParkingCreateDtoCopyWith<$Res> implements $ParkingCreateDtoCopyWith<$Res> {
  factory _$ParkingCreateDtoCopyWith(_ParkingCreateDto value, $Res Function(_ParkingCreateDto) _then) = __$ParkingCreateDtoCopyWithImpl;
@override @useResult
$Res call({
 String? lotName, String? address, String? spotNumber, String? landmark, TimeTriplet? entryTime, TimeTriplet? exitTime, double? dailyRate, bool? hasShuttle, String? shuttleFrequency, bool? needsPhoneReservation, String? shuttlePhone
});


@override $TimeTripletCopyWith<$Res>? get entryTime;@override $TimeTripletCopyWith<$Res>? get exitTime;

}
/// @nodoc
class __$ParkingCreateDtoCopyWithImpl<$Res>
    implements _$ParkingCreateDtoCopyWith<$Res> {
  __$ParkingCreateDtoCopyWithImpl(this._self, this._then);

  final _ParkingCreateDto _self;
  final $Res Function(_ParkingCreateDto) _then;

/// Create a copy of ParkingCreateDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? lotName = freezed,Object? address = freezed,Object? spotNumber = freezed,Object? landmark = freezed,Object? entryTime = freezed,Object? exitTime = freezed,Object? dailyRate = freezed,Object? hasShuttle = freezed,Object? shuttleFrequency = freezed,Object? needsPhoneReservation = freezed,Object? shuttlePhone = freezed,}) {
  return _then(_ParkingCreateDto(
lotName: freezed == lotName ? _self.lotName : lotName // ignore: cast_nullable_to_non_nullable
as String?,address: freezed == address ? _self.address : address // ignore: cast_nullable_to_non_nullable
as String?,spotNumber: freezed == spotNumber ? _self.spotNumber : spotNumber // ignore: cast_nullable_to_non_nullable
as String?,landmark: freezed == landmark ? _self.landmark : landmark // ignore: cast_nullable_to_non_nullable
as String?,entryTime: freezed == entryTime ? _self.entryTime : entryTime // ignore: cast_nullable_to_non_nullable
as TimeTriplet?,exitTime: freezed == exitTime ? _self.exitTime : exitTime // ignore: cast_nullable_to_non_nullable
as TimeTriplet?,dailyRate: freezed == dailyRate ? _self.dailyRate : dailyRate // ignore: cast_nullable_to_non_nullable
as double?,hasShuttle: freezed == hasShuttle ? _self.hasShuttle : hasShuttle // ignore: cast_nullable_to_non_nullable
as bool?,shuttleFrequency: freezed == shuttleFrequency ? _self.shuttleFrequency : shuttleFrequency // ignore: cast_nullable_to_non_nullable
as String?,needsPhoneReservation: freezed == needsPhoneReservation ? _self.needsPhoneReservation : needsPhoneReservation // ignore: cast_nullable_to_non_nullable
as bool?,shuttlePhone: freezed == shuttlePhone ? _self.shuttlePhone : shuttlePhone // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

/// Create a copy of ParkingCreateDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TimeTripletCopyWith<$Res>? get entryTime {
    if (_self.entryTime == null) {
    return null;
  }

  return $TimeTripletCopyWith<$Res>(_self.entryTime!, (value) {
    return _then(_self.copyWith(entryTime: value));
  });
}/// Create a copy of ParkingCreateDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TimeTripletCopyWith<$Res>? get exitTime {
    if (_self.exitTime == null) {
    return null;
  }

  return $TimeTripletCopyWith<$Res>(_self.exitTime!, (value) {
    return _then(_self.copyWith(exitTime: value));
  });
}
}


/// @nodoc
mixin _$ParkingUpdateDto {

 String? get lotName; String? get address; String? get spotNumber; String? get landmark; TimeTriplet? get entryTime; TimeTriplet? get exitTime; double? get dailyRate; bool? get hasShuttle; String? get shuttleFrequency; bool? get needsPhoneReservation; String? get shuttlePhone;
/// Create a copy of ParkingUpdateDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ParkingUpdateDtoCopyWith<ParkingUpdateDto> get copyWith => _$ParkingUpdateDtoCopyWithImpl<ParkingUpdateDto>(this as ParkingUpdateDto, _$identity);

  /// Serializes this ParkingUpdateDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ParkingUpdateDto&&(identical(other.lotName, lotName) || other.lotName == lotName)&&(identical(other.address, address) || other.address == address)&&(identical(other.spotNumber, spotNumber) || other.spotNumber == spotNumber)&&(identical(other.landmark, landmark) || other.landmark == landmark)&&(identical(other.entryTime, entryTime) || other.entryTime == entryTime)&&(identical(other.exitTime, exitTime) || other.exitTime == exitTime)&&(identical(other.dailyRate, dailyRate) || other.dailyRate == dailyRate)&&(identical(other.hasShuttle, hasShuttle) || other.hasShuttle == hasShuttle)&&(identical(other.shuttleFrequency, shuttleFrequency) || other.shuttleFrequency == shuttleFrequency)&&(identical(other.needsPhoneReservation, needsPhoneReservation) || other.needsPhoneReservation == needsPhoneReservation)&&(identical(other.shuttlePhone, shuttlePhone) || other.shuttlePhone == shuttlePhone));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,lotName,address,spotNumber,landmark,entryTime,exitTime,dailyRate,hasShuttle,shuttleFrequency,needsPhoneReservation,shuttlePhone);

@override
String toString() {
  return 'ParkingUpdateDto(lotName: $lotName, address: $address, spotNumber: $spotNumber, landmark: $landmark, entryTime: $entryTime, exitTime: $exitTime, dailyRate: $dailyRate, hasShuttle: $hasShuttle, shuttleFrequency: $shuttleFrequency, needsPhoneReservation: $needsPhoneReservation, shuttlePhone: $shuttlePhone)';
}


}

/// @nodoc
abstract mixin class $ParkingUpdateDtoCopyWith<$Res>  {
  factory $ParkingUpdateDtoCopyWith(ParkingUpdateDto value, $Res Function(ParkingUpdateDto) _then) = _$ParkingUpdateDtoCopyWithImpl;
@useResult
$Res call({
 String? lotName, String? address, String? spotNumber, String? landmark, TimeTriplet? entryTime, TimeTriplet? exitTime, double? dailyRate, bool? hasShuttle, String? shuttleFrequency, bool? needsPhoneReservation, String? shuttlePhone
});


$TimeTripletCopyWith<$Res>? get entryTime;$TimeTripletCopyWith<$Res>? get exitTime;

}
/// @nodoc
class _$ParkingUpdateDtoCopyWithImpl<$Res>
    implements $ParkingUpdateDtoCopyWith<$Res> {
  _$ParkingUpdateDtoCopyWithImpl(this._self, this._then);

  final ParkingUpdateDto _self;
  final $Res Function(ParkingUpdateDto) _then;

/// Create a copy of ParkingUpdateDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? lotName = freezed,Object? address = freezed,Object? spotNumber = freezed,Object? landmark = freezed,Object? entryTime = freezed,Object? exitTime = freezed,Object? dailyRate = freezed,Object? hasShuttle = freezed,Object? shuttleFrequency = freezed,Object? needsPhoneReservation = freezed,Object? shuttlePhone = freezed,}) {
  return _then(ParkingUpdateDto(
lotName: freezed == lotName ? _self.lotName : lotName // ignore: cast_nullable_to_non_nullable
as String?,address: freezed == address ? _self.address : address // ignore: cast_nullable_to_non_nullable
as String?,spotNumber: freezed == spotNumber ? _self.spotNumber : spotNumber // ignore: cast_nullable_to_non_nullable
as String?,landmark: freezed == landmark ? _self.landmark : landmark // ignore: cast_nullable_to_non_nullable
as String?,entryTime: freezed == entryTime ? _self.entryTime : entryTime // ignore: cast_nullable_to_non_nullable
as TimeTriplet?,exitTime: freezed == exitTime ? _self.exitTime : exitTime // ignore: cast_nullable_to_non_nullable
as TimeTriplet?,dailyRate: freezed == dailyRate ? _self.dailyRate : dailyRate // ignore: cast_nullable_to_non_nullable
as double?,hasShuttle: freezed == hasShuttle ? _self.hasShuttle : hasShuttle // ignore: cast_nullable_to_non_nullable
as bool?,shuttleFrequency: freezed == shuttleFrequency ? _self.shuttleFrequency : shuttleFrequency // ignore: cast_nullable_to_non_nullable
as String?,needsPhoneReservation: freezed == needsPhoneReservation ? _self.needsPhoneReservation : needsPhoneReservation // ignore: cast_nullable_to_non_nullable
as bool?,shuttlePhone: freezed == shuttlePhone ? _self.shuttlePhone : shuttlePhone // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}
/// Create a copy of ParkingUpdateDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TimeTripletCopyWith<$Res>? get entryTime {
    if (_self.entryTime == null) {
    return null;
  }

  return $TimeTripletCopyWith<$Res>(_self.entryTime!, (value) {
    return _then(_self.copyWith(entryTime: value));
  });
}/// Create a copy of ParkingUpdateDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TimeTripletCopyWith<$Res>? get exitTime {
    if (_self.exitTime == null) {
    return null;
  }

  return $TimeTripletCopyWith<$Res>(_self.exitTime!, (value) {
    return _then(_self.copyWith(exitTime: value));
  });
}
}


/// Adds pattern-matching-related methods to [ParkingUpdateDto].
extension ParkingUpdateDtoPatterns on ParkingUpdateDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ParkingUpdateDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ParkingUpdateDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ParkingUpdateDto value)  $default,){
final _that = this;
switch (_that) {
case _ParkingUpdateDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ParkingUpdateDto value)?  $default,){
final _that = this;
switch (_that) {
case _ParkingUpdateDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? lotName,  String? address,  String? spotNumber,  String? landmark,  TimeTriplet? entryTime,  TimeTriplet? exitTime,  double? dailyRate,  bool? hasShuttle,  String? shuttleFrequency,  bool? needsPhoneReservation,  String? shuttlePhone)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ParkingUpdateDto() when $default != null:
return $default(_that.lotName,_that.address,_that.spotNumber,_that.landmark,_that.entryTime,_that.exitTime,_that.dailyRate,_that.hasShuttle,_that.shuttleFrequency,_that.needsPhoneReservation,_that.shuttlePhone);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? lotName,  String? address,  String? spotNumber,  String? landmark,  TimeTriplet? entryTime,  TimeTriplet? exitTime,  double? dailyRate,  bool? hasShuttle,  String? shuttleFrequency,  bool? needsPhoneReservation,  String? shuttlePhone)  $default,) {final _that = this;
switch (_that) {
case _ParkingUpdateDto():
return $default(_that.lotName,_that.address,_that.spotNumber,_that.landmark,_that.entryTime,_that.exitTime,_that.dailyRate,_that.hasShuttle,_that.shuttleFrequency,_that.needsPhoneReservation,_that.shuttlePhone);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? lotName,  String? address,  String? spotNumber,  String? landmark,  TimeTriplet? entryTime,  TimeTriplet? exitTime,  double? dailyRate,  bool? hasShuttle,  String? shuttleFrequency,  bool? needsPhoneReservation,  String? shuttlePhone)?  $default,) {final _that = this;
switch (_that) {
case _ParkingUpdateDto() when $default != null:
return $default(_that.lotName,_that.address,_that.spotNumber,_that.landmark,_that.entryTime,_that.exitTime,_that.dailyRate,_that.hasShuttle,_that.shuttleFrequency,_that.needsPhoneReservation,_that.shuttlePhone);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ParkingUpdateDto implements ParkingUpdateDto {
  const _ParkingUpdateDto({this.lotName, this.address, this.spotNumber, this.landmark, this.entryTime, this.exitTime, this.dailyRate, this.hasShuttle, this.shuttleFrequency, this.needsPhoneReservation, this.shuttlePhone});
  factory _ParkingUpdateDto.fromJson(Map<String, dynamic> json) => _$ParkingUpdateDtoFromJson(json);

@override final  String? lotName;
@override final  String? address;
@override final  String? spotNumber;
@override final  String? landmark;
@override final  TimeTriplet? entryTime;
@override final  TimeTriplet? exitTime;
@override final  double? dailyRate;
@override final  bool? hasShuttle;
@override final  String? shuttleFrequency;
@override final  bool? needsPhoneReservation;
@override final  String? shuttlePhone;

/// Create a copy of ParkingUpdateDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ParkingUpdateDtoCopyWith<_ParkingUpdateDto> get copyWith => __$ParkingUpdateDtoCopyWithImpl<_ParkingUpdateDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ParkingUpdateDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ParkingUpdateDto&&(identical(other.lotName, lotName) || other.lotName == lotName)&&(identical(other.address, address) || other.address == address)&&(identical(other.spotNumber, spotNumber) || other.spotNumber == spotNumber)&&(identical(other.landmark, landmark) || other.landmark == landmark)&&(identical(other.entryTime, entryTime) || other.entryTime == entryTime)&&(identical(other.exitTime, exitTime) || other.exitTime == exitTime)&&(identical(other.dailyRate, dailyRate) || other.dailyRate == dailyRate)&&(identical(other.hasShuttle, hasShuttle) || other.hasShuttle == hasShuttle)&&(identical(other.shuttleFrequency, shuttleFrequency) || other.shuttleFrequency == shuttleFrequency)&&(identical(other.needsPhoneReservation, needsPhoneReservation) || other.needsPhoneReservation == needsPhoneReservation)&&(identical(other.shuttlePhone, shuttlePhone) || other.shuttlePhone == shuttlePhone));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,lotName,address,spotNumber,landmark,entryTime,exitTime,dailyRate,hasShuttle,shuttleFrequency,needsPhoneReservation,shuttlePhone);

@override
String toString() {
  return 'ParkingUpdateDto(lotName: $lotName, address: $address, spotNumber: $spotNumber, landmark: $landmark, entryTime: $entryTime, exitTime: $exitTime, dailyRate: $dailyRate, hasShuttle: $hasShuttle, shuttleFrequency: $shuttleFrequency, needsPhoneReservation: $needsPhoneReservation, shuttlePhone: $shuttlePhone)';
}


}

/// @nodoc
abstract mixin class _$ParkingUpdateDtoCopyWith<$Res> implements $ParkingUpdateDtoCopyWith<$Res> {
  factory _$ParkingUpdateDtoCopyWith(_ParkingUpdateDto value, $Res Function(_ParkingUpdateDto) _then) = __$ParkingUpdateDtoCopyWithImpl;
@override @useResult
$Res call({
 String? lotName, String? address, String? spotNumber, String? landmark, TimeTriplet? entryTime, TimeTriplet? exitTime, double? dailyRate, bool? hasShuttle, String? shuttleFrequency, bool? needsPhoneReservation, String? shuttlePhone
});


@override $TimeTripletCopyWith<$Res>? get entryTime;@override $TimeTripletCopyWith<$Res>? get exitTime;

}
/// @nodoc
class __$ParkingUpdateDtoCopyWithImpl<$Res>
    implements _$ParkingUpdateDtoCopyWith<$Res> {
  __$ParkingUpdateDtoCopyWithImpl(this._self, this._then);

  final _ParkingUpdateDto _self;
  final $Res Function(_ParkingUpdateDto) _then;

/// Create a copy of ParkingUpdateDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? lotName = freezed,Object? address = freezed,Object? spotNumber = freezed,Object? landmark = freezed,Object? entryTime = freezed,Object? exitTime = freezed,Object? dailyRate = freezed,Object? hasShuttle = freezed,Object? shuttleFrequency = freezed,Object? needsPhoneReservation = freezed,Object? shuttlePhone = freezed,}) {
  return _then(_ParkingUpdateDto(
lotName: freezed == lotName ? _self.lotName : lotName // ignore: cast_nullable_to_non_nullable
as String?,address: freezed == address ? _self.address : address // ignore: cast_nullable_to_non_nullable
as String?,spotNumber: freezed == spotNumber ? _self.spotNumber : spotNumber // ignore: cast_nullable_to_non_nullable
as String?,landmark: freezed == landmark ? _self.landmark : landmark // ignore: cast_nullable_to_non_nullable
as String?,entryTime: freezed == entryTime ? _self.entryTime : entryTime // ignore: cast_nullable_to_non_nullable
as TimeTriplet?,exitTime: freezed == exitTime ? _self.exitTime : exitTime // ignore: cast_nullable_to_non_nullable
as TimeTriplet?,dailyRate: freezed == dailyRate ? _self.dailyRate : dailyRate // ignore: cast_nullable_to_non_nullable
as double?,hasShuttle: freezed == hasShuttle ? _self.hasShuttle : hasShuttle // ignore: cast_nullable_to_non_nullable
as bool?,shuttleFrequency: freezed == shuttleFrequency ? _self.shuttleFrequency : shuttleFrequency // ignore: cast_nullable_to_non_nullable
as String?,needsPhoneReservation: freezed == needsPhoneReservation ? _self.needsPhoneReservation : needsPhoneReservation // ignore: cast_nullable_to_non_nullable
as bool?,shuttlePhone: freezed == shuttlePhone ? _self.shuttlePhone : shuttlePhone // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

/// Create a copy of ParkingUpdateDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TimeTripletCopyWith<$Res>? get entryTime {
    if (_self.entryTime == null) {
    return null;
  }

  return $TimeTripletCopyWith<$Res>(_self.entryTime!, (value) {
    return _then(_self.copyWith(entryTime: value));
  });
}/// Create a copy of ParkingUpdateDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TimeTripletCopyWith<$Res>? get exitTime {
    if (_self.exitTime == null) {
    return null;
  }

  return $TimeTripletCopyWith<$Res>(_self.exitTime!, (value) {
    return _then(_self.copyWith(exitTime: value));
  });
}
}


/// @nodoc
mixin _$ApiParkingResponseDto {

 ParkingDto get data;
/// Create a copy of ApiParkingResponseDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ApiParkingResponseDtoCopyWith<ApiParkingResponseDto> get copyWith => _$ApiParkingResponseDtoCopyWithImpl<ApiParkingResponseDto>(this as ApiParkingResponseDto, _$identity);

  /// Serializes this ApiParkingResponseDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ApiParkingResponseDto&&(identical(other.data, data) || other.data == data));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,data);

@override
String toString() {
  return 'ApiParkingResponseDto(data: $data)';
}


}

/// @nodoc
abstract mixin class $ApiParkingResponseDtoCopyWith<$Res>  {
  factory $ApiParkingResponseDtoCopyWith(ApiParkingResponseDto value, $Res Function(ApiParkingResponseDto) _then) = _$ApiParkingResponseDtoCopyWithImpl;
@useResult
$Res call({
 ParkingDto data
});


$ParkingDtoCopyWith<$Res> get data;

}
/// @nodoc
class _$ApiParkingResponseDtoCopyWithImpl<$Res>
    implements $ApiParkingResponseDtoCopyWith<$Res> {
  _$ApiParkingResponseDtoCopyWithImpl(this._self, this._then);

  final ApiParkingResponseDto _self;
  final $Res Function(ApiParkingResponseDto) _then;

/// Create a copy of ApiParkingResponseDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? data = null,}) {
  return _then(ApiParkingResponseDto(
data: null == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as ParkingDto,
  ));
}
/// Create a copy of ApiParkingResponseDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ParkingDtoCopyWith<$Res> get data {
  
  return $ParkingDtoCopyWith<$Res>(_self.data, (value) {
    return _then(_self.copyWith(data: value));
  });
}
}


/// Adds pattern-matching-related methods to [ApiParkingResponseDto].
extension ApiParkingResponseDtoPatterns on ApiParkingResponseDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ApiParkingResponseDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ApiParkingResponseDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ApiParkingResponseDto value)  $default,){
final _that = this;
switch (_that) {
case _ApiParkingResponseDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ApiParkingResponseDto value)?  $default,){
final _that = this;
switch (_that) {
case _ApiParkingResponseDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( ParkingDto data)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ApiParkingResponseDto() when $default != null:
return $default(_that.data);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( ParkingDto data)  $default,) {final _that = this;
switch (_that) {
case _ApiParkingResponseDto():
return $default(_that.data);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( ParkingDto data)?  $default,) {final _that = this;
switch (_that) {
case _ApiParkingResponseDto() when $default != null:
return $default(_that.data);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ApiParkingResponseDto implements ApiParkingResponseDto {
  const _ApiParkingResponseDto({required this.data});
  factory _ApiParkingResponseDto.fromJson(Map<String, dynamic> json) => _$ApiParkingResponseDtoFromJson(json);

@override final  ParkingDto data;

/// Create a copy of ApiParkingResponseDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ApiParkingResponseDtoCopyWith<_ApiParkingResponseDto> get copyWith => __$ApiParkingResponseDtoCopyWithImpl<_ApiParkingResponseDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ApiParkingResponseDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ApiParkingResponseDto&&(identical(other.data, data) || other.data == data));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,data);

@override
String toString() {
  return 'ApiParkingResponseDto(data: $data)';
}


}

/// @nodoc
abstract mixin class _$ApiParkingResponseDtoCopyWith<$Res> implements $ApiParkingResponseDtoCopyWith<$Res> {
  factory _$ApiParkingResponseDtoCopyWith(_ApiParkingResponseDto value, $Res Function(_ApiParkingResponseDto) _then) = __$ApiParkingResponseDtoCopyWithImpl;
@override @useResult
$Res call({
 ParkingDto data
});


@override $ParkingDtoCopyWith<$Res> get data;

}
/// @nodoc
class __$ApiParkingResponseDtoCopyWithImpl<$Res>
    implements _$ApiParkingResponseDtoCopyWith<$Res> {
  __$ApiParkingResponseDtoCopyWithImpl(this._self, this._then);

  final _ApiParkingResponseDto _self;
  final $Res Function(_ApiParkingResponseDto) _then;

/// Create a copy of ApiParkingResponseDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? data = null,}) {
  return _then(_ApiParkingResponseDto(
data: null == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as ParkingDto,
  ));
}

/// Create a copy of ApiParkingResponseDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ParkingDtoCopyWith<$Res> get data {
  
  return $ParkingDtoCopyWith<$Res>(_self.data, (value) {
    return _then(_self.copyWith(data: value));
  });
}
}


/// @nodoc
mixin _$CarRentalDto {

 String get id; String get tripId; String get userId; String get cardType; DateTime get createdAt; DateTime get updatedAt; int get schemaVersion; bool get isDeleted; String? get company; String? get confirmationCode; TimeTriplet? get pickupTime; String? get pickupAddress; TimeTriplet? get returnTime; String? get returnAddress; String? get carType; bool? get isAirportLocation; String? get phone;
/// Create a copy of CarRentalDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CarRentalDtoCopyWith<CarRentalDto> get copyWith => _$CarRentalDtoCopyWithImpl<CarRentalDto>(this as CarRentalDto, _$identity);

  /// Serializes this CarRentalDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CarRentalDto&&(identical(other.id, id) || other.id == id)&&(identical(other.tripId, tripId) || other.tripId == tripId)&&(identical(other.userId, userId) || other.userId == userId)&&(identical(other.cardType, cardType) || other.cardType == cardType)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.schemaVersion, schemaVersion) || other.schemaVersion == schemaVersion)&&(identical(other.isDeleted, isDeleted) || other.isDeleted == isDeleted)&&(identical(other.company, company) || other.company == company)&&(identical(other.confirmationCode, confirmationCode) || other.confirmationCode == confirmationCode)&&(identical(other.pickupTime, pickupTime) || other.pickupTime == pickupTime)&&(identical(other.pickupAddress, pickupAddress) || other.pickupAddress == pickupAddress)&&(identical(other.returnTime, returnTime) || other.returnTime == returnTime)&&(identical(other.returnAddress, returnAddress) || other.returnAddress == returnAddress)&&(identical(other.carType, carType) || other.carType == carType)&&(identical(other.isAirportLocation, isAirportLocation) || other.isAirportLocation == isAirportLocation)&&(identical(other.phone, phone) || other.phone == phone));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,tripId,userId,cardType,createdAt,updatedAt,schemaVersion,isDeleted,company,confirmationCode,pickupTime,pickupAddress,returnTime,returnAddress,carType,isAirportLocation,phone);

@override
String toString() {
  return 'CarRentalDto(id: $id, tripId: $tripId, userId: $userId, cardType: $cardType, createdAt: $createdAt, updatedAt: $updatedAt, schemaVersion: $schemaVersion, isDeleted: $isDeleted, company: $company, confirmationCode: $confirmationCode, pickupTime: $pickupTime, pickupAddress: $pickupAddress, returnTime: $returnTime, returnAddress: $returnAddress, carType: $carType, isAirportLocation: $isAirportLocation, phone: $phone)';
}


}

/// @nodoc
abstract mixin class $CarRentalDtoCopyWith<$Res>  {
  factory $CarRentalDtoCopyWith(CarRentalDto value, $Res Function(CarRentalDto) _then) = _$CarRentalDtoCopyWithImpl;
@useResult
$Res call({
 String id, String tripId, String userId, String cardType, DateTime createdAt, DateTime updatedAt, int schemaVersion, bool isDeleted, String? company, String? confirmationCode, TimeTriplet? pickupTime, String? pickupAddress, TimeTriplet? returnTime, String? returnAddress, String? carType, bool? isAirportLocation, String? phone
});


$TimeTripletCopyWith<$Res>? get pickupTime;$TimeTripletCopyWith<$Res>? get returnTime;

}
/// @nodoc
class _$CarRentalDtoCopyWithImpl<$Res>
    implements $CarRentalDtoCopyWith<$Res> {
  _$CarRentalDtoCopyWithImpl(this._self, this._then);

  final CarRentalDto _self;
  final $Res Function(CarRentalDto) _then;

/// Create a copy of CarRentalDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? tripId = null,Object? userId = null,Object? cardType = null,Object? createdAt = null,Object? updatedAt = null,Object? schemaVersion = null,Object? isDeleted = null,Object? company = freezed,Object? confirmationCode = freezed,Object? pickupTime = freezed,Object? pickupAddress = freezed,Object? returnTime = freezed,Object? returnAddress = freezed,Object? carType = freezed,Object? isAirportLocation = freezed,Object? phone = freezed,}) {
  return _then(CarRentalDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,tripId: null == tripId ? _self.tripId : tripId // ignore: cast_nullable_to_non_nullable
as String,userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String,cardType: null == cardType ? _self.cardType : cardType // ignore: cast_nullable_to_non_nullable
as String,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,schemaVersion: null == schemaVersion ? _self.schemaVersion : schemaVersion // ignore: cast_nullable_to_non_nullable
as int,isDeleted: null == isDeleted ? _self.isDeleted : isDeleted // ignore: cast_nullable_to_non_nullable
as bool,company: freezed == company ? _self.company : company // ignore: cast_nullable_to_non_nullable
as String?,confirmationCode: freezed == confirmationCode ? _self.confirmationCode : confirmationCode // ignore: cast_nullable_to_non_nullable
as String?,pickupTime: freezed == pickupTime ? _self.pickupTime : pickupTime // ignore: cast_nullable_to_non_nullable
as TimeTriplet?,pickupAddress: freezed == pickupAddress ? _self.pickupAddress : pickupAddress // ignore: cast_nullable_to_non_nullable
as String?,returnTime: freezed == returnTime ? _self.returnTime : returnTime // ignore: cast_nullable_to_non_nullable
as TimeTriplet?,returnAddress: freezed == returnAddress ? _self.returnAddress : returnAddress // ignore: cast_nullable_to_non_nullable
as String?,carType: freezed == carType ? _self.carType : carType // ignore: cast_nullable_to_non_nullable
as String?,isAirportLocation: freezed == isAirportLocation ? _self.isAirportLocation : isAirportLocation // ignore: cast_nullable_to_non_nullable
as bool?,phone: freezed == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}
/// Create a copy of CarRentalDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TimeTripletCopyWith<$Res>? get pickupTime {
    if (_self.pickupTime == null) {
    return null;
  }

  return $TimeTripletCopyWith<$Res>(_self.pickupTime!, (value) {
    return _then(_self.copyWith(pickupTime: value));
  });
}/// Create a copy of CarRentalDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TimeTripletCopyWith<$Res>? get returnTime {
    if (_self.returnTime == null) {
    return null;
  }

  return $TimeTripletCopyWith<$Res>(_self.returnTime!, (value) {
    return _then(_self.copyWith(returnTime: value));
  });
}
}


/// Adds pattern-matching-related methods to [CarRentalDto].
extension CarRentalDtoPatterns on CarRentalDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CarRentalDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CarRentalDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CarRentalDto value)  $default,){
final _that = this;
switch (_that) {
case _CarRentalDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CarRentalDto value)?  $default,){
final _that = this;
switch (_that) {
case _CarRentalDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String tripId,  String userId,  String cardType,  DateTime createdAt,  DateTime updatedAt,  int schemaVersion,  bool isDeleted,  String? company,  String? confirmationCode,  TimeTriplet? pickupTime,  String? pickupAddress,  TimeTriplet? returnTime,  String? returnAddress,  String? carType,  bool? isAirportLocation,  String? phone)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CarRentalDto() when $default != null:
return $default(_that.id,_that.tripId,_that.userId,_that.cardType,_that.createdAt,_that.updatedAt,_that.schemaVersion,_that.isDeleted,_that.company,_that.confirmationCode,_that.pickupTime,_that.pickupAddress,_that.returnTime,_that.returnAddress,_that.carType,_that.isAirportLocation,_that.phone);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String tripId,  String userId,  String cardType,  DateTime createdAt,  DateTime updatedAt,  int schemaVersion,  bool isDeleted,  String? company,  String? confirmationCode,  TimeTriplet? pickupTime,  String? pickupAddress,  TimeTriplet? returnTime,  String? returnAddress,  String? carType,  bool? isAirportLocation,  String? phone)  $default,) {final _that = this;
switch (_that) {
case _CarRentalDto():
return $default(_that.id,_that.tripId,_that.userId,_that.cardType,_that.createdAt,_that.updatedAt,_that.schemaVersion,_that.isDeleted,_that.company,_that.confirmationCode,_that.pickupTime,_that.pickupAddress,_that.returnTime,_that.returnAddress,_that.carType,_that.isAirportLocation,_that.phone);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String tripId,  String userId,  String cardType,  DateTime createdAt,  DateTime updatedAt,  int schemaVersion,  bool isDeleted,  String? company,  String? confirmationCode,  TimeTriplet? pickupTime,  String? pickupAddress,  TimeTriplet? returnTime,  String? returnAddress,  String? carType,  bool? isAirportLocation,  String? phone)?  $default,) {final _that = this;
switch (_that) {
case _CarRentalDto() when $default != null:
return $default(_that.id,_that.tripId,_that.userId,_that.cardType,_that.createdAt,_that.updatedAt,_that.schemaVersion,_that.isDeleted,_that.company,_that.confirmationCode,_that.pickupTime,_that.pickupAddress,_that.returnTime,_that.returnAddress,_that.carType,_that.isAirportLocation,_that.phone);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CarRentalDto implements CarRentalDto {
  const _CarRentalDto({required this.id, required this.tripId, required this.userId, required this.cardType, required this.createdAt, required this.updatedAt, required this.schemaVersion, required this.isDeleted, this.company, this.confirmationCode, this.pickupTime, this.pickupAddress, this.returnTime, this.returnAddress, this.carType, this.isAirportLocation, this.phone});
  factory _CarRentalDto.fromJson(Map<String, dynamic> json) => _$CarRentalDtoFromJson(json);

@override final  String id;
@override final  String tripId;
@override final  String userId;
@override final  String cardType;
@override final  DateTime createdAt;
@override final  DateTime updatedAt;
@override final  int schemaVersion;
@override final  bool isDeleted;
@override final  String? company;
@override final  String? confirmationCode;
@override final  TimeTriplet? pickupTime;
@override final  String? pickupAddress;
@override final  TimeTriplet? returnTime;
@override final  String? returnAddress;
@override final  String? carType;
@override final  bool? isAirportLocation;
@override final  String? phone;

/// Create a copy of CarRentalDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CarRentalDtoCopyWith<_CarRentalDto> get copyWith => __$CarRentalDtoCopyWithImpl<_CarRentalDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CarRentalDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CarRentalDto&&(identical(other.id, id) || other.id == id)&&(identical(other.tripId, tripId) || other.tripId == tripId)&&(identical(other.userId, userId) || other.userId == userId)&&(identical(other.cardType, cardType) || other.cardType == cardType)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.schemaVersion, schemaVersion) || other.schemaVersion == schemaVersion)&&(identical(other.isDeleted, isDeleted) || other.isDeleted == isDeleted)&&(identical(other.company, company) || other.company == company)&&(identical(other.confirmationCode, confirmationCode) || other.confirmationCode == confirmationCode)&&(identical(other.pickupTime, pickupTime) || other.pickupTime == pickupTime)&&(identical(other.pickupAddress, pickupAddress) || other.pickupAddress == pickupAddress)&&(identical(other.returnTime, returnTime) || other.returnTime == returnTime)&&(identical(other.returnAddress, returnAddress) || other.returnAddress == returnAddress)&&(identical(other.carType, carType) || other.carType == carType)&&(identical(other.isAirportLocation, isAirportLocation) || other.isAirportLocation == isAirportLocation)&&(identical(other.phone, phone) || other.phone == phone));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,tripId,userId,cardType,createdAt,updatedAt,schemaVersion,isDeleted,company,confirmationCode,pickupTime,pickupAddress,returnTime,returnAddress,carType,isAirportLocation,phone);

@override
String toString() {
  return 'CarRentalDto(id: $id, tripId: $tripId, userId: $userId, cardType: $cardType, createdAt: $createdAt, updatedAt: $updatedAt, schemaVersion: $schemaVersion, isDeleted: $isDeleted, company: $company, confirmationCode: $confirmationCode, pickupTime: $pickupTime, pickupAddress: $pickupAddress, returnTime: $returnTime, returnAddress: $returnAddress, carType: $carType, isAirportLocation: $isAirportLocation, phone: $phone)';
}


}

/// @nodoc
abstract mixin class _$CarRentalDtoCopyWith<$Res> implements $CarRentalDtoCopyWith<$Res> {
  factory _$CarRentalDtoCopyWith(_CarRentalDto value, $Res Function(_CarRentalDto) _then) = __$CarRentalDtoCopyWithImpl;
@override @useResult
$Res call({
 String id, String tripId, String userId, String cardType, DateTime createdAt, DateTime updatedAt, int schemaVersion, bool isDeleted, String? company, String? confirmationCode, TimeTriplet? pickupTime, String? pickupAddress, TimeTriplet? returnTime, String? returnAddress, String? carType, bool? isAirportLocation, String? phone
});


@override $TimeTripletCopyWith<$Res>? get pickupTime;@override $TimeTripletCopyWith<$Res>? get returnTime;

}
/// @nodoc
class __$CarRentalDtoCopyWithImpl<$Res>
    implements _$CarRentalDtoCopyWith<$Res> {
  __$CarRentalDtoCopyWithImpl(this._self, this._then);

  final _CarRentalDto _self;
  final $Res Function(_CarRentalDto) _then;

/// Create a copy of CarRentalDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? tripId = null,Object? userId = null,Object? cardType = null,Object? createdAt = null,Object? updatedAt = null,Object? schemaVersion = null,Object? isDeleted = null,Object? company = freezed,Object? confirmationCode = freezed,Object? pickupTime = freezed,Object? pickupAddress = freezed,Object? returnTime = freezed,Object? returnAddress = freezed,Object? carType = freezed,Object? isAirportLocation = freezed,Object? phone = freezed,}) {
  return _then(_CarRentalDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,tripId: null == tripId ? _self.tripId : tripId // ignore: cast_nullable_to_non_nullable
as String,userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String,cardType: null == cardType ? _self.cardType : cardType // ignore: cast_nullable_to_non_nullable
as String,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,schemaVersion: null == schemaVersion ? _self.schemaVersion : schemaVersion // ignore: cast_nullable_to_non_nullable
as int,isDeleted: null == isDeleted ? _self.isDeleted : isDeleted // ignore: cast_nullable_to_non_nullable
as bool,company: freezed == company ? _self.company : company // ignore: cast_nullable_to_non_nullable
as String?,confirmationCode: freezed == confirmationCode ? _self.confirmationCode : confirmationCode // ignore: cast_nullable_to_non_nullable
as String?,pickupTime: freezed == pickupTime ? _self.pickupTime : pickupTime // ignore: cast_nullable_to_non_nullable
as TimeTriplet?,pickupAddress: freezed == pickupAddress ? _self.pickupAddress : pickupAddress // ignore: cast_nullable_to_non_nullable
as String?,returnTime: freezed == returnTime ? _self.returnTime : returnTime // ignore: cast_nullable_to_non_nullable
as TimeTriplet?,returnAddress: freezed == returnAddress ? _self.returnAddress : returnAddress // ignore: cast_nullable_to_non_nullable
as String?,carType: freezed == carType ? _self.carType : carType // ignore: cast_nullable_to_non_nullable
as String?,isAirportLocation: freezed == isAirportLocation ? _self.isAirportLocation : isAirportLocation // ignore: cast_nullable_to_non_nullable
as bool?,phone: freezed == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

/// Create a copy of CarRentalDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TimeTripletCopyWith<$Res>? get pickupTime {
    if (_self.pickupTime == null) {
    return null;
  }

  return $TimeTripletCopyWith<$Res>(_self.pickupTime!, (value) {
    return _then(_self.copyWith(pickupTime: value));
  });
}/// Create a copy of CarRentalDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TimeTripletCopyWith<$Res>? get returnTime {
    if (_self.returnTime == null) {
    return null;
  }

  return $TimeTripletCopyWith<$Res>(_self.returnTime!, (value) {
    return _then(_self.copyWith(returnTime: value));
  });
}
}


/// @nodoc
mixin _$PaginatedCarRentalDto {

 List<CarRentalDto> get data; int get count;
/// Create a copy of PaginatedCarRentalDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PaginatedCarRentalDtoCopyWith<PaginatedCarRentalDto> get copyWith => _$PaginatedCarRentalDtoCopyWithImpl<PaginatedCarRentalDto>(this as PaginatedCarRentalDto, _$identity);

  /// Serializes this PaginatedCarRentalDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PaginatedCarRentalDto&&const DeepCollectionEquality().equals(other.data, data)&&(identical(other.count, count) || other.count == count));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(data),count);

@override
String toString() {
  return 'PaginatedCarRentalDto(data: $data, count: $count)';
}


}

/// @nodoc
abstract mixin class $PaginatedCarRentalDtoCopyWith<$Res>  {
  factory $PaginatedCarRentalDtoCopyWith(PaginatedCarRentalDto value, $Res Function(PaginatedCarRentalDto) _then) = _$PaginatedCarRentalDtoCopyWithImpl;
@useResult
$Res call({
 List<CarRentalDto> data, int count
});




}
/// @nodoc
class _$PaginatedCarRentalDtoCopyWithImpl<$Res>
    implements $PaginatedCarRentalDtoCopyWith<$Res> {
  _$PaginatedCarRentalDtoCopyWithImpl(this._self, this._then);

  final PaginatedCarRentalDto _self;
  final $Res Function(PaginatedCarRentalDto) _then;

/// Create a copy of PaginatedCarRentalDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? data = null,Object? count = null,}) {
  return _then(PaginatedCarRentalDto(
data: null == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as List<CarRentalDto>,count: null == count ? _self.count : count // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [PaginatedCarRentalDto].
extension PaginatedCarRentalDtoPatterns on PaginatedCarRentalDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PaginatedCarRentalDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PaginatedCarRentalDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PaginatedCarRentalDto value)  $default,){
final _that = this;
switch (_that) {
case _PaginatedCarRentalDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PaginatedCarRentalDto value)?  $default,){
final _that = this;
switch (_that) {
case _PaginatedCarRentalDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<CarRentalDto> data,  int count)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PaginatedCarRentalDto() when $default != null:
return $default(_that.data,_that.count);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<CarRentalDto> data,  int count)  $default,) {final _that = this;
switch (_that) {
case _PaginatedCarRentalDto():
return $default(_that.data,_that.count);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<CarRentalDto> data,  int count)?  $default,) {final _that = this;
switch (_that) {
case _PaginatedCarRentalDto() when $default != null:
return $default(_that.data,_that.count);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PaginatedCarRentalDto implements PaginatedCarRentalDto {
  const _PaginatedCarRentalDto({required  List<CarRentalDto> data, required this.count}): _data = data;
  factory _PaginatedCarRentalDto.fromJson(Map<String, dynamic> json) => _$PaginatedCarRentalDtoFromJson(json);

 final  List<CarRentalDto> _data;
@override List<CarRentalDto> get data {
  if (_data is EqualUnmodifiableListView) return _data;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_data);
}

@override final  int count;

/// Create a copy of PaginatedCarRentalDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PaginatedCarRentalDtoCopyWith<_PaginatedCarRentalDto> get copyWith => __$PaginatedCarRentalDtoCopyWithImpl<_PaginatedCarRentalDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PaginatedCarRentalDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PaginatedCarRentalDto&&const DeepCollectionEquality().equals(other._data, _data)&&(identical(other.count, count) || other.count == count));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_data),count);

@override
String toString() {
  return 'PaginatedCarRentalDto(data: $data, count: $count)';
}


}

/// @nodoc
abstract mixin class _$PaginatedCarRentalDtoCopyWith<$Res> implements $PaginatedCarRentalDtoCopyWith<$Res> {
  factory _$PaginatedCarRentalDtoCopyWith(_PaginatedCarRentalDto value, $Res Function(_PaginatedCarRentalDto) _then) = __$PaginatedCarRentalDtoCopyWithImpl;
@override @useResult
$Res call({
 List<CarRentalDto> data, int count
});




}
/// @nodoc
class __$PaginatedCarRentalDtoCopyWithImpl<$Res>
    implements _$PaginatedCarRentalDtoCopyWith<$Res> {
  __$PaginatedCarRentalDtoCopyWithImpl(this._self, this._then);

  final _PaginatedCarRentalDto _self;
  final $Res Function(_PaginatedCarRentalDto) _then;

/// Create a copy of PaginatedCarRentalDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? data = null,Object? count = null,}) {
  return _then(_PaginatedCarRentalDto(
data: null == data ? _self._data : data // ignore: cast_nullable_to_non_nullable
as List<CarRentalDto>,count: null == count ? _self.count : count // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$CarRentalCreateDto {

 String? get company; String? get confirmationCode; TimeTriplet? get pickupTime; String? get pickupAddress; TimeTriplet? get returnTime; String? get returnAddress; String? get carType; bool? get isAirportLocation; String? get phone;
/// Create a copy of CarRentalCreateDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CarRentalCreateDtoCopyWith<CarRentalCreateDto> get copyWith => _$CarRentalCreateDtoCopyWithImpl<CarRentalCreateDto>(this as CarRentalCreateDto, _$identity);

  /// Serializes this CarRentalCreateDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CarRentalCreateDto&&(identical(other.company, company) || other.company == company)&&(identical(other.confirmationCode, confirmationCode) || other.confirmationCode == confirmationCode)&&(identical(other.pickupTime, pickupTime) || other.pickupTime == pickupTime)&&(identical(other.pickupAddress, pickupAddress) || other.pickupAddress == pickupAddress)&&(identical(other.returnTime, returnTime) || other.returnTime == returnTime)&&(identical(other.returnAddress, returnAddress) || other.returnAddress == returnAddress)&&(identical(other.carType, carType) || other.carType == carType)&&(identical(other.isAirportLocation, isAirportLocation) || other.isAirportLocation == isAirportLocation)&&(identical(other.phone, phone) || other.phone == phone));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,company,confirmationCode,pickupTime,pickupAddress,returnTime,returnAddress,carType,isAirportLocation,phone);

@override
String toString() {
  return 'CarRentalCreateDto(company: $company, confirmationCode: $confirmationCode, pickupTime: $pickupTime, pickupAddress: $pickupAddress, returnTime: $returnTime, returnAddress: $returnAddress, carType: $carType, isAirportLocation: $isAirportLocation, phone: $phone)';
}


}

/// @nodoc
abstract mixin class $CarRentalCreateDtoCopyWith<$Res>  {
  factory $CarRentalCreateDtoCopyWith(CarRentalCreateDto value, $Res Function(CarRentalCreateDto) _then) = _$CarRentalCreateDtoCopyWithImpl;
@useResult
$Res call({
 String? company, String? confirmationCode, TimeTriplet? pickupTime, String? pickupAddress, TimeTriplet? returnTime, String? returnAddress, String? carType, bool? isAirportLocation, String? phone
});


$TimeTripletCopyWith<$Res>? get pickupTime;$TimeTripletCopyWith<$Res>? get returnTime;

}
/// @nodoc
class _$CarRentalCreateDtoCopyWithImpl<$Res>
    implements $CarRentalCreateDtoCopyWith<$Res> {
  _$CarRentalCreateDtoCopyWithImpl(this._self, this._then);

  final CarRentalCreateDto _self;
  final $Res Function(CarRentalCreateDto) _then;

/// Create a copy of CarRentalCreateDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? company = freezed,Object? confirmationCode = freezed,Object? pickupTime = freezed,Object? pickupAddress = freezed,Object? returnTime = freezed,Object? returnAddress = freezed,Object? carType = freezed,Object? isAirportLocation = freezed,Object? phone = freezed,}) {
  return _then(CarRentalCreateDto(
company: freezed == company ? _self.company : company // ignore: cast_nullable_to_non_nullable
as String?,confirmationCode: freezed == confirmationCode ? _self.confirmationCode : confirmationCode // ignore: cast_nullable_to_non_nullable
as String?,pickupTime: freezed == pickupTime ? _self.pickupTime : pickupTime // ignore: cast_nullable_to_non_nullable
as TimeTriplet?,pickupAddress: freezed == pickupAddress ? _self.pickupAddress : pickupAddress // ignore: cast_nullable_to_non_nullable
as String?,returnTime: freezed == returnTime ? _self.returnTime : returnTime // ignore: cast_nullable_to_non_nullable
as TimeTriplet?,returnAddress: freezed == returnAddress ? _self.returnAddress : returnAddress // ignore: cast_nullable_to_non_nullable
as String?,carType: freezed == carType ? _self.carType : carType // ignore: cast_nullable_to_non_nullable
as String?,isAirportLocation: freezed == isAirportLocation ? _self.isAirportLocation : isAirportLocation // ignore: cast_nullable_to_non_nullable
as bool?,phone: freezed == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}
/// Create a copy of CarRentalCreateDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TimeTripletCopyWith<$Res>? get pickupTime {
    if (_self.pickupTime == null) {
    return null;
  }

  return $TimeTripletCopyWith<$Res>(_self.pickupTime!, (value) {
    return _then(_self.copyWith(pickupTime: value));
  });
}/// Create a copy of CarRentalCreateDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TimeTripletCopyWith<$Res>? get returnTime {
    if (_self.returnTime == null) {
    return null;
  }

  return $TimeTripletCopyWith<$Res>(_self.returnTime!, (value) {
    return _then(_self.copyWith(returnTime: value));
  });
}
}


/// Adds pattern-matching-related methods to [CarRentalCreateDto].
extension CarRentalCreateDtoPatterns on CarRentalCreateDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CarRentalCreateDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CarRentalCreateDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CarRentalCreateDto value)  $default,){
final _that = this;
switch (_that) {
case _CarRentalCreateDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CarRentalCreateDto value)?  $default,){
final _that = this;
switch (_that) {
case _CarRentalCreateDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? company,  String? confirmationCode,  TimeTriplet? pickupTime,  String? pickupAddress,  TimeTriplet? returnTime,  String? returnAddress,  String? carType,  bool? isAirportLocation,  String? phone)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CarRentalCreateDto() when $default != null:
return $default(_that.company,_that.confirmationCode,_that.pickupTime,_that.pickupAddress,_that.returnTime,_that.returnAddress,_that.carType,_that.isAirportLocation,_that.phone);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? company,  String? confirmationCode,  TimeTriplet? pickupTime,  String? pickupAddress,  TimeTriplet? returnTime,  String? returnAddress,  String? carType,  bool? isAirportLocation,  String? phone)  $default,) {final _that = this;
switch (_that) {
case _CarRentalCreateDto():
return $default(_that.company,_that.confirmationCode,_that.pickupTime,_that.pickupAddress,_that.returnTime,_that.returnAddress,_that.carType,_that.isAirportLocation,_that.phone);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? company,  String? confirmationCode,  TimeTriplet? pickupTime,  String? pickupAddress,  TimeTriplet? returnTime,  String? returnAddress,  String? carType,  bool? isAirportLocation,  String? phone)?  $default,) {final _that = this;
switch (_that) {
case _CarRentalCreateDto() when $default != null:
return $default(_that.company,_that.confirmationCode,_that.pickupTime,_that.pickupAddress,_that.returnTime,_that.returnAddress,_that.carType,_that.isAirportLocation,_that.phone);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CarRentalCreateDto implements CarRentalCreateDto {
  const _CarRentalCreateDto({this.company, this.confirmationCode, this.pickupTime, this.pickupAddress, this.returnTime, this.returnAddress, this.carType, this.isAirportLocation, this.phone});
  factory _CarRentalCreateDto.fromJson(Map<String, dynamic> json) => _$CarRentalCreateDtoFromJson(json);

@override final  String? company;
@override final  String? confirmationCode;
@override final  TimeTriplet? pickupTime;
@override final  String? pickupAddress;
@override final  TimeTriplet? returnTime;
@override final  String? returnAddress;
@override final  String? carType;
@override final  bool? isAirportLocation;
@override final  String? phone;

/// Create a copy of CarRentalCreateDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CarRentalCreateDtoCopyWith<_CarRentalCreateDto> get copyWith => __$CarRentalCreateDtoCopyWithImpl<_CarRentalCreateDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CarRentalCreateDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CarRentalCreateDto&&(identical(other.company, company) || other.company == company)&&(identical(other.confirmationCode, confirmationCode) || other.confirmationCode == confirmationCode)&&(identical(other.pickupTime, pickupTime) || other.pickupTime == pickupTime)&&(identical(other.pickupAddress, pickupAddress) || other.pickupAddress == pickupAddress)&&(identical(other.returnTime, returnTime) || other.returnTime == returnTime)&&(identical(other.returnAddress, returnAddress) || other.returnAddress == returnAddress)&&(identical(other.carType, carType) || other.carType == carType)&&(identical(other.isAirportLocation, isAirportLocation) || other.isAirportLocation == isAirportLocation)&&(identical(other.phone, phone) || other.phone == phone));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,company,confirmationCode,pickupTime,pickupAddress,returnTime,returnAddress,carType,isAirportLocation,phone);

@override
String toString() {
  return 'CarRentalCreateDto(company: $company, confirmationCode: $confirmationCode, pickupTime: $pickupTime, pickupAddress: $pickupAddress, returnTime: $returnTime, returnAddress: $returnAddress, carType: $carType, isAirportLocation: $isAirportLocation, phone: $phone)';
}


}

/// @nodoc
abstract mixin class _$CarRentalCreateDtoCopyWith<$Res> implements $CarRentalCreateDtoCopyWith<$Res> {
  factory _$CarRentalCreateDtoCopyWith(_CarRentalCreateDto value, $Res Function(_CarRentalCreateDto) _then) = __$CarRentalCreateDtoCopyWithImpl;
@override @useResult
$Res call({
 String? company, String? confirmationCode, TimeTriplet? pickupTime, String? pickupAddress, TimeTriplet? returnTime, String? returnAddress, String? carType, bool? isAirportLocation, String? phone
});


@override $TimeTripletCopyWith<$Res>? get pickupTime;@override $TimeTripletCopyWith<$Res>? get returnTime;

}
/// @nodoc
class __$CarRentalCreateDtoCopyWithImpl<$Res>
    implements _$CarRentalCreateDtoCopyWith<$Res> {
  __$CarRentalCreateDtoCopyWithImpl(this._self, this._then);

  final _CarRentalCreateDto _self;
  final $Res Function(_CarRentalCreateDto) _then;

/// Create a copy of CarRentalCreateDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? company = freezed,Object? confirmationCode = freezed,Object? pickupTime = freezed,Object? pickupAddress = freezed,Object? returnTime = freezed,Object? returnAddress = freezed,Object? carType = freezed,Object? isAirportLocation = freezed,Object? phone = freezed,}) {
  return _then(_CarRentalCreateDto(
company: freezed == company ? _self.company : company // ignore: cast_nullable_to_non_nullable
as String?,confirmationCode: freezed == confirmationCode ? _self.confirmationCode : confirmationCode // ignore: cast_nullable_to_non_nullable
as String?,pickupTime: freezed == pickupTime ? _self.pickupTime : pickupTime // ignore: cast_nullable_to_non_nullable
as TimeTriplet?,pickupAddress: freezed == pickupAddress ? _self.pickupAddress : pickupAddress // ignore: cast_nullable_to_non_nullable
as String?,returnTime: freezed == returnTime ? _self.returnTime : returnTime // ignore: cast_nullable_to_non_nullable
as TimeTriplet?,returnAddress: freezed == returnAddress ? _self.returnAddress : returnAddress // ignore: cast_nullable_to_non_nullable
as String?,carType: freezed == carType ? _self.carType : carType // ignore: cast_nullable_to_non_nullable
as String?,isAirportLocation: freezed == isAirportLocation ? _self.isAirportLocation : isAirportLocation // ignore: cast_nullable_to_non_nullable
as bool?,phone: freezed == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

/// Create a copy of CarRentalCreateDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TimeTripletCopyWith<$Res>? get pickupTime {
    if (_self.pickupTime == null) {
    return null;
  }

  return $TimeTripletCopyWith<$Res>(_self.pickupTime!, (value) {
    return _then(_self.copyWith(pickupTime: value));
  });
}/// Create a copy of CarRentalCreateDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TimeTripletCopyWith<$Res>? get returnTime {
    if (_self.returnTime == null) {
    return null;
  }

  return $TimeTripletCopyWith<$Res>(_self.returnTime!, (value) {
    return _then(_self.copyWith(returnTime: value));
  });
}
}


/// @nodoc
mixin _$CarRentalUpdateDto {

 String? get company; String? get confirmationCode; TimeTriplet? get pickupTime; String? get pickupAddress; TimeTriplet? get returnTime; String? get returnAddress; String? get carType; bool? get isAirportLocation; String? get phone;
/// Create a copy of CarRentalUpdateDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CarRentalUpdateDtoCopyWith<CarRentalUpdateDto> get copyWith => _$CarRentalUpdateDtoCopyWithImpl<CarRentalUpdateDto>(this as CarRentalUpdateDto, _$identity);

  /// Serializes this CarRentalUpdateDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CarRentalUpdateDto&&(identical(other.company, company) || other.company == company)&&(identical(other.confirmationCode, confirmationCode) || other.confirmationCode == confirmationCode)&&(identical(other.pickupTime, pickupTime) || other.pickupTime == pickupTime)&&(identical(other.pickupAddress, pickupAddress) || other.pickupAddress == pickupAddress)&&(identical(other.returnTime, returnTime) || other.returnTime == returnTime)&&(identical(other.returnAddress, returnAddress) || other.returnAddress == returnAddress)&&(identical(other.carType, carType) || other.carType == carType)&&(identical(other.isAirportLocation, isAirportLocation) || other.isAirportLocation == isAirportLocation)&&(identical(other.phone, phone) || other.phone == phone));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,company,confirmationCode,pickupTime,pickupAddress,returnTime,returnAddress,carType,isAirportLocation,phone);

@override
String toString() {
  return 'CarRentalUpdateDto(company: $company, confirmationCode: $confirmationCode, pickupTime: $pickupTime, pickupAddress: $pickupAddress, returnTime: $returnTime, returnAddress: $returnAddress, carType: $carType, isAirportLocation: $isAirportLocation, phone: $phone)';
}


}

/// @nodoc
abstract mixin class $CarRentalUpdateDtoCopyWith<$Res>  {
  factory $CarRentalUpdateDtoCopyWith(CarRentalUpdateDto value, $Res Function(CarRentalUpdateDto) _then) = _$CarRentalUpdateDtoCopyWithImpl;
@useResult
$Res call({
 String? company, String? confirmationCode, TimeTriplet? pickupTime, String? pickupAddress, TimeTriplet? returnTime, String? returnAddress, String? carType, bool? isAirportLocation, String? phone
});


$TimeTripletCopyWith<$Res>? get pickupTime;$TimeTripletCopyWith<$Res>? get returnTime;

}
/// @nodoc
class _$CarRentalUpdateDtoCopyWithImpl<$Res>
    implements $CarRentalUpdateDtoCopyWith<$Res> {
  _$CarRentalUpdateDtoCopyWithImpl(this._self, this._then);

  final CarRentalUpdateDto _self;
  final $Res Function(CarRentalUpdateDto) _then;

/// Create a copy of CarRentalUpdateDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? company = freezed,Object? confirmationCode = freezed,Object? pickupTime = freezed,Object? pickupAddress = freezed,Object? returnTime = freezed,Object? returnAddress = freezed,Object? carType = freezed,Object? isAirportLocation = freezed,Object? phone = freezed,}) {
  return _then(CarRentalUpdateDto(
company: freezed == company ? _self.company : company // ignore: cast_nullable_to_non_nullable
as String?,confirmationCode: freezed == confirmationCode ? _self.confirmationCode : confirmationCode // ignore: cast_nullable_to_non_nullable
as String?,pickupTime: freezed == pickupTime ? _self.pickupTime : pickupTime // ignore: cast_nullable_to_non_nullable
as TimeTriplet?,pickupAddress: freezed == pickupAddress ? _self.pickupAddress : pickupAddress // ignore: cast_nullable_to_non_nullable
as String?,returnTime: freezed == returnTime ? _self.returnTime : returnTime // ignore: cast_nullable_to_non_nullable
as TimeTriplet?,returnAddress: freezed == returnAddress ? _self.returnAddress : returnAddress // ignore: cast_nullable_to_non_nullable
as String?,carType: freezed == carType ? _self.carType : carType // ignore: cast_nullable_to_non_nullable
as String?,isAirportLocation: freezed == isAirportLocation ? _self.isAirportLocation : isAirportLocation // ignore: cast_nullable_to_non_nullable
as bool?,phone: freezed == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}
/// Create a copy of CarRentalUpdateDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TimeTripletCopyWith<$Res>? get pickupTime {
    if (_self.pickupTime == null) {
    return null;
  }

  return $TimeTripletCopyWith<$Res>(_self.pickupTime!, (value) {
    return _then(_self.copyWith(pickupTime: value));
  });
}/// Create a copy of CarRentalUpdateDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TimeTripletCopyWith<$Res>? get returnTime {
    if (_self.returnTime == null) {
    return null;
  }

  return $TimeTripletCopyWith<$Res>(_self.returnTime!, (value) {
    return _then(_self.copyWith(returnTime: value));
  });
}
}


/// Adds pattern-matching-related methods to [CarRentalUpdateDto].
extension CarRentalUpdateDtoPatterns on CarRentalUpdateDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CarRentalUpdateDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CarRentalUpdateDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CarRentalUpdateDto value)  $default,){
final _that = this;
switch (_that) {
case _CarRentalUpdateDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CarRentalUpdateDto value)?  $default,){
final _that = this;
switch (_that) {
case _CarRentalUpdateDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? company,  String? confirmationCode,  TimeTriplet? pickupTime,  String? pickupAddress,  TimeTriplet? returnTime,  String? returnAddress,  String? carType,  bool? isAirportLocation,  String? phone)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CarRentalUpdateDto() when $default != null:
return $default(_that.company,_that.confirmationCode,_that.pickupTime,_that.pickupAddress,_that.returnTime,_that.returnAddress,_that.carType,_that.isAirportLocation,_that.phone);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? company,  String? confirmationCode,  TimeTriplet? pickupTime,  String? pickupAddress,  TimeTriplet? returnTime,  String? returnAddress,  String? carType,  bool? isAirportLocation,  String? phone)  $default,) {final _that = this;
switch (_that) {
case _CarRentalUpdateDto():
return $default(_that.company,_that.confirmationCode,_that.pickupTime,_that.pickupAddress,_that.returnTime,_that.returnAddress,_that.carType,_that.isAirportLocation,_that.phone);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? company,  String? confirmationCode,  TimeTriplet? pickupTime,  String? pickupAddress,  TimeTriplet? returnTime,  String? returnAddress,  String? carType,  bool? isAirportLocation,  String? phone)?  $default,) {final _that = this;
switch (_that) {
case _CarRentalUpdateDto() when $default != null:
return $default(_that.company,_that.confirmationCode,_that.pickupTime,_that.pickupAddress,_that.returnTime,_that.returnAddress,_that.carType,_that.isAirportLocation,_that.phone);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CarRentalUpdateDto implements CarRentalUpdateDto {
  const _CarRentalUpdateDto({this.company, this.confirmationCode, this.pickupTime, this.pickupAddress, this.returnTime, this.returnAddress, this.carType, this.isAirportLocation, this.phone});
  factory _CarRentalUpdateDto.fromJson(Map<String, dynamic> json) => _$CarRentalUpdateDtoFromJson(json);

@override final  String? company;
@override final  String? confirmationCode;
@override final  TimeTriplet? pickupTime;
@override final  String? pickupAddress;
@override final  TimeTriplet? returnTime;
@override final  String? returnAddress;
@override final  String? carType;
@override final  bool? isAirportLocation;
@override final  String? phone;

/// Create a copy of CarRentalUpdateDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CarRentalUpdateDtoCopyWith<_CarRentalUpdateDto> get copyWith => __$CarRentalUpdateDtoCopyWithImpl<_CarRentalUpdateDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CarRentalUpdateDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CarRentalUpdateDto&&(identical(other.company, company) || other.company == company)&&(identical(other.confirmationCode, confirmationCode) || other.confirmationCode == confirmationCode)&&(identical(other.pickupTime, pickupTime) || other.pickupTime == pickupTime)&&(identical(other.pickupAddress, pickupAddress) || other.pickupAddress == pickupAddress)&&(identical(other.returnTime, returnTime) || other.returnTime == returnTime)&&(identical(other.returnAddress, returnAddress) || other.returnAddress == returnAddress)&&(identical(other.carType, carType) || other.carType == carType)&&(identical(other.isAirportLocation, isAirportLocation) || other.isAirportLocation == isAirportLocation)&&(identical(other.phone, phone) || other.phone == phone));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,company,confirmationCode,pickupTime,pickupAddress,returnTime,returnAddress,carType,isAirportLocation,phone);

@override
String toString() {
  return 'CarRentalUpdateDto(company: $company, confirmationCode: $confirmationCode, pickupTime: $pickupTime, pickupAddress: $pickupAddress, returnTime: $returnTime, returnAddress: $returnAddress, carType: $carType, isAirportLocation: $isAirportLocation, phone: $phone)';
}


}

/// @nodoc
abstract mixin class _$CarRentalUpdateDtoCopyWith<$Res> implements $CarRentalUpdateDtoCopyWith<$Res> {
  factory _$CarRentalUpdateDtoCopyWith(_CarRentalUpdateDto value, $Res Function(_CarRentalUpdateDto) _then) = __$CarRentalUpdateDtoCopyWithImpl;
@override @useResult
$Res call({
 String? company, String? confirmationCode, TimeTriplet? pickupTime, String? pickupAddress, TimeTriplet? returnTime, String? returnAddress, String? carType, bool? isAirportLocation, String? phone
});


@override $TimeTripletCopyWith<$Res>? get pickupTime;@override $TimeTripletCopyWith<$Res>? get returnTime;

}
/// @nodoc
class __$CarRentalUpdateDtoCopyWithImpl<$Res>
    implements _$CarRentalUpdateDtoCopyWith<$Res> {
  __$CarRentalUpdateDtoCopyWithImpl(this._self, this._then);

  final _CarRentalUpdateDto _self;
  final $Res Function(_CarRentalUpdateDto) _then;

/// Create a copy of CarRentalUpdateDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? company = freezed,Object? confirmationCode = freezed,Object? pickupTime = freezed,Object? pickupAddress = freezed,Object? returnTime = freezed,Object? returnAddress = freezed,Object? carType = freezed,Object? isAirportLocation = freezed,Object? phone = freezed,}) {
  return _then(_CarRentalUpdateDto(
company: freezed == company ? _self.company : company // ignore: cast_nullable_to_non_nullable
as String?,confirmationCode: freezed == confirmationCode ? _self.confirmationCode : confirmationCode // ignore: cast_nullable_to_non_nullable
as String?,pickupTime: freezed == pickupTime ? _self.pickupTime : pickupTime // ignore: cast_nullable_to_non_nullable
as TimeTriplet?,pickupAddress: freezed == pickupAddress ? _self.pickupAddress : pickupAddress // ignore: cast_nullable_to_non_nullable
as String?,returnTime: freezed == returnTime ? _self.returnTime : returnTime // ignore: cast_nullable_to_non_nullable
as TimeTriplet?,returnAddress: freezed == returnAddress ? _self.returnAddress : returnAddress // ignore: cast_nullable_to_non_nullable
as String?,carType: freezed == carType ? _self.carType : carType // ignore: cast_nullable_to_non_nullable
as String?,isAirportLocation: freezed == isAirportLocation ? _self.isAirportLocation : isAirportLocation // ignore: cast_nullable_to_non_nullable
as bool?,phone: freezed == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

/// Create a copy of CarRentalUpdateDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TimeTripletCopyWith<$Res>? get pickupTime {
    if (_self.pickupTime == null) {
    return null;
  }

  return $TimeTripletCopyWith<$Res>(_self.pickupTime!, (value) {
    return _then(_self.copyWith(pickupTime: value));
  });
}/// Create a copy of CarRentalUpdateDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TimeTripletCopyWith<$Res>? get returnTime {
    if (_self.returnTime == null) {
    return null;
  }

  return $TimeTripletCopyWith<$Res>(_self.returnTime!, (value) {
    return _then(_self.copyWith(returnTime: value));
  });
}
}


/// @nodoc
mixin _$ApiCarRentalResponseDto {

 CarRentalDto get data;
/// Create a copy of ApiCarRentalResponseDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ApiCarRentalResponseDtoCopyWith<ApiCarRentalResponseDto> get copyWith => _$ApiCarRentalResponseDtoCopyWithImpl<ApiCarRentalResponseDto>(this as ApiCarRentalResponseDto, _$identity);

  /// Serializes this ApiCarRentalResponseDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ApiCarRentalResponseDto&&(identical(other.data, data) || other.data == data));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,data);

@override
String toString() {
  return 'ApiCarRentalResponseDto(data: $data)';
}


}

/// @nodoc
abstract mixin class $ApiCarRentalResponseDtoCopyWith<$Res>  {
  factory $ApiCarRentalResponseDtoCopyWith(ApiCarRentalResponseDto value, $Res Function(ApiCarRentalResponseDto) _then) = _$ApiCarRentalResponseDtoCopyWithImpl;
@useResult
$Res call({
 CarRentalDto data
});


$CarRentalDtoCopyWith<$Res> get data;

}
/// @nodoc
class _$ApiCarRentalResponseDtoCopyWithImpl<$Res>
    implements $ApiCarRentalResponseDtoCopyWith<$Res> {
  _$ApiCarRentalResponseDtoCopyWithImpl(this._self, this._then);

  final ApiCarRentalResponseDto _self;
  final $Res Function(ApiCarRentalResponseDto) _then;

/// Create a copy of ApiCarRentalResponseDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? data = null,}) {
  return _then(ApiCarRentalResponseDto(
data: null == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as CarRentalDto,
  ));
}
/// Create a copy of ApiCarRentalResponseDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CarRentalDtoCopyWith<$Res> get data {
  
  return $CarRentalDtoCopyWith<$Res>(_self.data, (value) {
    return _then(_self.copyWith(data: value));
  });
}
}


/// Adds pattern-matching-related methods to [ApiCarRentalResponseDto].
extension ApiCarRentalResponseDtoPatterns on ApiCarRentalResponseDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ApiCarRentalResponseDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ApiCarRentalResponseDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ApiCarRentalResponseDto value)  $default,){
final _that = this;
switch (_that) {
case _ApiCarRentalResponseDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ApiCarRentalResponseDto value)?  $default,){
final _that = this;
switch (_that) {
case _ApiCarRentalResponseDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( CarRentalDto data)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ApiCarRentalResponseDto() when $default != null:
return $default(_that.data);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( CarRentalDto data)  $default,) {final _that = this;
switch (_that) {
case _ApiCarRentalResponseDto():
return $default(_that.data);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( CarRentalDto data)?  $default,) {final _that = this;
switch (_that) {
case _ApiCarRentalResponseDto() when $default != null:
return $default(_that.data);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ApiCarRentalResponseDto implements ApiCarRentalResponseDto {
  const _ApiCarRentalResponseDto({required this.data});
  factory _ApiCarRentalResponseDto.fromJson(Map<String, dynamic> json) => _$ApiCarRentalResponseDtoFromJson(json);

@override final  CarRentalDto data;

/// Create a copy of ApiCarRentalResponseDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ApiCarRentalResponseDtoCopyWith<_ApiCarRentalResponseDto> get copyWith => __$ApiCarRentalResponseDtoCopyWithImpl<_ApiCarRentalResponseDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ApiCarRentalResponseDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ApiCarRentalResponseDto&&(identical(other.data, data) || other.data == data));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,data);

@override
String toString() {
  return 'ApiCarRentalResponseDto(data: $data)';
}


}

/// @nodoc
abstract mixin class _$ApiCarRentalResponseDtoCopyWith<$Res> implements $ApiCarRentalResponseDtoCopyWith<$Res> {
  factory _$ApiCarRentalResponseDtoCopyWith(_ApiCarRentalResponseDto value, $Res Function(_ApiCarRentalResponseDto) _then) = __$ApiCarRentalResponseDtoCopyWithImpl;
@override @useResult
$Res call({
 CarRentalDto data
});


@override $CarRentalDtoCopyWith<$Res> get data;

}
/// @nodoc
class __$ApiCarRentalResponseDtoCopyWithImpl<$Res>
    implements _$ApiCarRentalResponseDtoCopyWith<$Res> {
  __$ApiCarRentalResponseDtoCopyWithImpl(this._self, this._then);

  final _ApiCarRentalResponseDto _self;
  final $Res Function(_ApiCarRentalResponseDto) _then;

/// Create a copy of ApiCarRentalResponseDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? data = null,}) {
  return _then(_ApiCarRentalResponseDto(
data: null == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as CarRentalDto,
  ));
}

/// Create a copy of ApiCarRentalResponseDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CarRentalDtoCopyWith<$Res> get data {
  
  return $CarRentalDtoCopyWith<$Res>(_self.data, (value) {
    return _then(_self.copyWith(data: value));
  });
}
}


/// @nodoc
mixin _$HotelDto {

 String get id; String get tripId; String get userId; String get cardType; DateTime get createdAt; DateTime get updatedAt; int get schemaVersion; bool get isDeleted; String? get hotelName; String? get address; TimeTriplet? get checkInTime; TimeTriplet? get checkOutTime; String? get phone; String? get confirmationCode; bool? get includesBreakfast; bool? get includesParking;
/// Create a copy of HotelDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$HotelDtoCopyWith<HotelDto> get copyWith => _$HotelDtoCopyWithImpl<HotelDto>(this as HotelDto, _$identity);

  /// Serializes this HotelDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is HotelDto&&(identical(other.id, id) || other.id == id)&&(identical(other.tripId, tripId) || other.tripId == tripId)&&(identical(other.userId, userId) || other.userId == userId)&&(identical(other.cardType, cardType) || other.cardType == cardType)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.schemaVersion, schemaVersion) || other.schemaVersion == schemaVersion)&&(identical(other.isDeleted, isDeleted) || other.isDeleted == isDeleted)&&(identical(other.hotelName, hotelName) || other.hotelName == hotelName)&&(identical(other.address, address) || other.address == address)&&(identical(other.checkInTime, checkInTime) || other.checkInTime == checkInTime)&&(identical(other.checkOutTime, checkOutTime) || other.checkOutTime == checkOutTime)&&(identical(other.phone, phone) || other.phone == phone)&&(identical(other.confirmationCode, confirmationCode) || other.confirmationCode == confirmationCode)&&(identical(other.includesBreakfast, includesBreakfast) || other.includesBreakfast == includesBreakfast)&&(identical(other.includesParking, includesParking) || other.includesParking == includesParking));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,tripId,userId,cardType,createdAt,updatedAt,schemaVersion,isDeleted,hotelName,address,checkInTime,checkOutTime,phone,confirmationCode,includesBreakfast,includesParking);

@override
String toString() {
  return 'HotelDto(id: $id, tripId: $tripId, userId: $userId, cardType: $cardType, createdAt: $createdAt, updatedAt: $updatedAt, schemaVersion: $schemaVersion, isDeleted: $isDeleted, hotelName: $hotelName, address: $address, checkInTime: $checkInTime, checkOutTime: $checkOutTime, phone: $phone, confirmationCode: $confirmationCode, includesBreakfast: $includesBreakfast, includesParking: $includesParking)';
}


}

/// @nodoc
abstract mixin class $HotelDtoCopyWith<$Res>  {
  factory $HotelDtoCopyWith(HotelDto value, $Res Function(HotelDto) _then) = _$HotelDtoCopyWithImpl;
@useResult
$Res call({
 String id, String tripId, String userId, String cardType, DateTime createdAt, DateTime updatedAt, int schemaVersion, bool isDeleted, String? hotelName, String? address, TimeTriplet? checkInTime, TimeTriplet? checkOutTime, String? phone, String? confirmationCode, bool? includesBreakfast, bool? includesParking
});


$TimeTripletCopyWith<$Res>? get checkInTime;$TimeTripletCopyWith<$Res>? get checkOutTime;

}
/// @nodoc
class _$HotelDtoCopyWithImpl<$Res>
    implements $HotelDtoCopyWith<$Res> {
  _$HotelDtoCopyWithImpl(this._self, this._then);

  final HotelDto _self;
  final $Res Function(HotelDto) _then;

/// Create a copy of HotelDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? tripId = null,Object? userId = null,Object? cardType = null,Object? createdAt = null,Object? updatedAt = null,Object? schemaVersion = null,Object? isDeleted = null,Object? hotelName = freezed,Object? address = freezed,Object? checkInTime = freezed,Object? checkOutTime = freezed,Object? phone = freezed,Object? confirmationCode = freezed,Object? includesBreakfast = freezed,Object? includesParking = freezed,}) {
  return _then(HotelDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,tripId: null == tripId ? _self.tripId : tripId // ignore: cast_nullable_to_non_nullable
as String,userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String,cardType: null == cardType ? _self.cardType : cardType // ignore: cast_nullable_to_non_nullable
as String,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,schemaVersion: null == schemaVersion ? _self.schemaVersion : schemaVersion // ignore: cast_nullable_to_non_nullable
as int,isDeleted: null == isDeleted ? _self.isDeleted : isDeleted // ignore: cast_nullable_to_non_nullable
as bool,hotelName: freezed == hotelName ? _self.hotelName : hotelName // ignore: cast_nullable_to_non_nullable
as String?,address: freezed == address ? _self.address : address // ignore: cast_nullable_to_non_nullable
as String?,checkInTime: freezed == checkInTime ? _self.checkInTime : checkInTime // ignore: cast_nullable_to_non_nullable
as TimeTriplet?,checkOutTime: freezed == checkOutTime ? _self.checkOutTime : checkOutTime // ignore: cast_nullable_to_non_nullable
as TimeTriplet?,phone: freezed == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String?,confirmationCode: freezed == confirmationCode ? _self.confirmationCode : confirmationCode // ignore: cast_nullable_to_non_nullable
as String?,includesBreakfast: freezed == includesBreakfast ? _self.includesBreakfast : includesBreakfast // ignore: cast_nullable_to_non_nullable
as bool?,includesParking: freezed == includesParking ? _self.includesParking : includesParking // ignore: cast_nullable_to_non_nullable
as bool?,
  ));
}
/// Create a copy of HotelDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TimeTripletCopyWith<$Res>? get checkInTime {
    if (_self.checkInTime == null) {
    return null;
  }

  return $TimeTripletCopyWith<$Res>(_self.checkInTime!, (value) {
    return _then(_self.copyWith(checkInTime: value));
  });
}/// Create a copy of HotelDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TimeTripletCopyWith<$Res>? get checkOutTime {
    if (_self.checkOutTime == null) {
    return null;
  }

  return $TimeTripletCopyWith<$Res>(_self.checkOutTime!, (value) {
    return _then(_self.copyWith(checkOutTime: value));
  });
}
}


/// Adds pattern-matching-related methods to [HotelDto].
extension HotelDtoPatterns on HotelDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _HotelDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _HotelDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _HotelDto value)  $default,){
final _that = this;
switch (_that) {
case _HotelDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _HotelDto value)?  $default,){
final _that = this;
switch (_that) {
case _HotelDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String tripId,  String userId,  String cardType,  DateTime createdAt,  DateTime updatedAt,  int schemaVersion,  bool isDeleted,  String? hotelName,  String? address,  TimeTriplet? checkInTime,  TimeTriplet? checkOutTime,  String? phone,  String? confirmationCode,  bool? includesBreakfast,  bool? includesParking)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _HotelDto() when $default != null:
return $default(_that.id,_that.tripId,_that.userId,_that.cardType,_that.createdAt,_that.updatedAt,_that.schemaVersion,_that.isDeleted,_that.hotelName,_that.address,_that.checkInTime,_that.checkOutTime,_that.phone,_that.confirmationCode,_that.includesBreakfast,_that.includesParking);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String tripId,  String userId,  String cardType,  DateTime createdAt,  DateTime updatedAt,  int schemaVersion,  bool isDeleted,  String? hotelName,  String? address,  TimeTriplet? checkInTime,  TimeTriplet? checkOutTime,  String? phone,  String? confirmationCode,  bool? includesBreakfast,  bool? includesParking)  $default,) {final _that = this;
switch (_that) {
case _HotelDto():
return $default(_that.id,_that.tripId,_that.userId,_that.cardType,_that.createdAt,_that.updatedAt,_that.schemaVersion,_that.isDeleted,_that.hotelName,_that.address,_that.checkInTime,_that.checkOutTime,_that.phone,_that.confirmationCode,_that.includesBreakfast,_that.includesParking);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String tripId,  String userId,  String cardType,  DateTime createdAt,  DateTime updatedAt,  int schemaVersion,  bool isDeleted,  String? hotelName,  String? address,  TimeTriplet? checkInTime,  TimeTriplet? checkOutTime,  String? phone,  String? confirmationCode,  bool? includesBreakfast,  bool? includesParking)?  $default,) {final _that = this;
switch (_that) {
case _HotelDto() when $default != null:
return $default(_that.id,_that.tripId,_that.userId,_that.cardType,_that.createdAt,_that.updatedAt,_that.schemaVersion,_that.isDeleted,_that.hotelName,_that.address,_that.checkInTime,_that.checkOutTime,_that.phone,_that.confirmationCode,_that.includesBreakfast,_that.includesParking);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _HotelDto implements HotelDto {
  const _HotelDto({required this.id, required this.tripId, required this.userId, required this.cardType, required this.createdAt, required this.updatedAt, required this.schemaVersion, required this.isDeleted, this.hotelName, this.address, this.checkInTime, this.checkOutTime, this.phone, this.confirmationCode, this.includesBreakfast, this.includesParking});
  factory _HotelDto.fromJson(Map<String, dynamic> json) => _$HotelDtoFromJson(json);

@override final  String id;
@override final  String tripId;
@override final  String userId;
@override final  String cardType;
@override final  DateTime createdAt;
@override final  DateTime updatedAt;
@override final  int schemaVersion;
@override final  bool isDeleted;
@override final  String? hotelName;
@override final  String? address;
@override final  TimeTriplet? checkInTime;
@override final  TimeTriplet? checkOutTime;
@override final  String? phone;
@override final  String? confirmationCode;
@override final  bool? includesBreakfast;
@override final  bool? includesParking;

/// Create a copy of HotelDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$HotelDtoCopyWith<_HotelDto> get copyWith => __$HotelDtoCopyWithImpl<_HotelDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$HotelDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _HotelDto&&(identical(other.id, id) || other.id == id)&&(identical(other.tripId, tripId) || other.tripId == tripId)&&(identical(other.userId, userId) || other.userId == userId)&&(identical(other.cardType, cardType) || other.cardType == cardType)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.schemaVersion, schemaVersion) || other.schemaVersion == schemaVersion)&&(identical(other.isDeleted, isDeleted) || other.isDeleted == isDeleted)&&(identical(other.hotelName, hotelName) || other.hotelName == hotelName)&&(identical(other.address, address) || other.address == address)&&(identical(other.checkInTime, checkInTime) || other.checkInTime == checkInTime)&&(identical(other.checkOutTime, checkOutTime) || other.checkOutTime == checkOutTime)&&(identical(other.phone, phone) || other.phone == phone)&&(identical(other.confirmationCode, confirmationCode) || other.confirmationCode == confirmationCode)&&(identical(other.includesBreakfast, includesBreakfast) || other.includesBreakfast == includesBreakfast)&&(identical(other.includesParking, includesParking) || other.includesParking == includesParking));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,tripId,userId,cardType,createdAt,updatedAt,schemaVersion,isDeleted,hotelName,address,checkInTime,checkOutTime,phone,confirmationCode,includesBreakfast,includesParking);

@override
String toString() {
  return 'HotelDto(id: $id, tripId: $tripId, userId: $userId, cardType: $cardType, createdAt: $createdAt, updatedAt: $updatedAt, schemaVersion: $schemaVersion, isDeleted: $isDeleted, hotelName: $hotelName, address: $address, checkInTime: $checkInTime, checkOutTime: $checkOutTime, phone: $phone, confirmationCode: $confirmationCode, includesBreakfast: $includesBreakfast, includesParking: $includesParking)';
}


}

/// @nodoc
abstract mixin class _$HotelDtoCopyWith<$Res> implements $HotelDtoCopyWith<$Res> {
  factory _$HotelDtoCopyWith(_HotelDto value, $Res Function(_HotelDto) _then) = __$HotelDtoCopyWithImpl;
@override @useResult
$Res call({
 String id, String tripId, String userId, String cardType, DateTime createdAt, DateTime updatedAt, int schemaVersion, bool isDeleted, String? hotelName, String? address, TimeTriplet? checkInTime, TimeTriplet? checkOutTime, String? phone, String? confirmationCode, bool? includesBreakfast, bool? includesParking
});


@override $TimeTripletCopyWith<$Res>? get checkInTime;@override $TimeTripletCopyWith<$Res>? get checkOutTime;

}
/// @nodoc
class __$HotelDtoCopyWithImpl<$Res>
    implements _$HotelDtoCopyWith<$Res> {
  __$HotelDtoCopyWithImpl(this._self, this._then);

  final _HotelDto _self;
  final $Res Function(_HotelDto) _then;

/// Create a copy of HotelDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? tripId = null,Object? userId = null,Object? cardType = null,Object? createdAt = null,Object? updatedAt = null,Object? schemaVersion = null,Object? isDeleted = null,Object? hotelName = freezed,Object? address = freezed,Object? checkInTime = freezed,Object? checkOutTime = freezed,Object? phone = freezed,Object? confirmationCode = freezed,Object? includesBreakfast = freezed,Object? includesParking = freezed,}) {
  return _then(_HotelDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,tripId: null == tripId ? _self.tripId : tripId // ignore: cast_nullable_to_non_nullable
as String,userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String,cardType: null == cardType ? _self.cardType : cardType // ignore: cast_nullable_to_non_nullable
as String,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,schemaVersion: null == schemaVersion ? _self.schemaVersion : schemaVersion // ignore: cast_nullable_to_non_nullable
as int,isDeleted: null == isDeleted ? _self.isDeleted : isDeleted // ignore: cast_nullable_to_non_nullable
as bool,hotelName: freezed == hotelName ? _self.hotelName : hotelName // ignore: cast_nullable_to_non_nullable
as String?,address: freezed == address ? _self.address : address // ignore: cast_nullable_to_non_nullable
as String?,checkInTime: freezed == checkInTime ? _self.checkInTime : checkInTime // ignore: cast_nullable_to_non_nullable
as TimeTriplet?,checkOutTime: freezed == checkOutTime ? _self.checkOutTime : checkOutTime // ignore: cast_nullable_to_non_nullable
as TimeTriplet?,phone: freezed == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String?,confirmationCode: freezed == confirmationCode ? _self.confirmationCode : confirmationCode // ignore: cast_nullable_to_non_nullable
as String?,includesBreakfast: freezed == includesBreakfast ? _self.includesBreakfast : includesBreakfast // ignore: cast_nullable_to_non_nullable
as bool?,includesParking: freezed == includesParking ? _self.includesParking : includesParking // ignore: cast_nullable_to_non_nullable
as bool?,
  ));
}

/// Create a copy of HotelDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TimeTripletCopyWith<$Res>? get checkInTime {
    if (_self.checkInTime == null) {
    return null;
  }

  return $TimeTripletCopyWith<$Res>(_self.checkInTime!, (value) {
    return _then(_self.copyWith(checkInTime: value));
  });
}/// Create a copy of HotelDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TimeTripletCopyWith<$Res>? get checkOutTime {
    if (_self.checkOutTime == null) {
    return null;
  }

  return $TimeTripletCopyWith<$Res>(_self.checkOutTime!, (value) {
    return _then(_self.copyWith(checkOutTime: value));
  });
}
}


/// @nodoc
mixin _$PaginatedHotelDto {

 List<HotelDto> get data; int get count;
/// Create a copy of PaginatedHotelDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PaginatedHotelDtoCopyWith<PaginatedHotelDto> get copyWith => _$PaginatedHotelDtoCopyWithImpl<PaginatedHotelDto>(this as PaginatedHotelDto, _$identity);

  /// Serializes this PaginatedHotelDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PaginatedHotelDto&&const DeepCollectionEquality().equals(other.data, data)&&(identical(other.count, count) || other.count == count));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(data),count);

@override
String toString() {
  return 'PaginatedHotelDto(data: $data, count: $count)';
}


}

/// @nodoc
abstract mixin class $PaginatedHotelDtoCopyWith<$Res>  {
  factory $PaginatedHotelDtoCopyWith(PaginatedHotelDto value, $Res Function(PaginatedHotelDto) _then) = _$PaginatedHotelDtoCopyWithImpl;
@useResult
$Res call({
 List<HotelDto> data, int count
});




}
/// @nodoc
class _$PaginatedHotelDtoCopyWithImpl<$Res>
    implements $PaginatedHotelDtoCopyWith<$Res> {
  _$PaginatedHotelDtoCopyWithImpl(this._self, this._then);

  final PaginatedHotelDto _self;
  final $Res Function(PaginatedHotelDto) _then;

/// Create a copy of PaginatedHotelDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? data = null,Object? count = null,}) {
  return _then(PaginatedHotelDto(
data: null == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as List<HotelDto>,count: null == count ? _self.count : count // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [PaginatedHotelDto].
extension PaginatedHotelDtoPatterns on PaginatedHotelDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PaginatedHotelDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PaginatedHotelDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PaginatedHotelDto value)  $default,){
final _that = this;
switch (_that) {
case _PaginatedHotelDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PaginatedHotelDto value)?  $default,){
final _that = this;
switch (_that) {
case _PaginatedHotelDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<HotelDto> data,  int count)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PaginatedHotelDto() when $default != null:
return $default(_that.data,_that.count);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<HotelDto> data,  int count)  $default,) {final _that = this;
switch (_that) {
case _PaginatedHotelDto():
return $default(_that.data,_that.count);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<HotelDto> data,  int count)?  $default,) {final _that = this;
switch (_that) {
case _PaginatedHotelDto() when $default != null:
return $default(_that.data,_that.count);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PaginatedHotelDto implements PaginatedHotelDto {
  const _PaginatedHotelDto({required  List<HotelDto> data, required this.count}): _data = data;
  factory _PaginatedHotelDto.fromJson(Map<String, dynamic> json) => _$PaginatedHotelDtoFromJson(json);

 final  List<HotelDto> _data;
@override List<HotelDto> get data {
  if (_data is EqualUnmodifiableListView) return _data;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_data);
}

@override final  int count;

/// Create a copy of PaginatedHotelDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PaginatedHotelDtoCopyWith<_PaginatedHotelDto> get copyWith => __$PaginatedHotelDtoCopyWithImpl<_PaginatedHotelDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PaginatedHotelDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PaginatedHotelDto&&const DeepCollectionEquality().equals(other._data, _data)&&(identical(other.count, count) || other.count == count));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_data),count);

@override
String toString() {
  return 'PaginatedHotelDto(data: $data, count: $count)';
}


}

/// @nodoc
abstract mixin class _$PaginatedHotelDtoCopyWith<$Res> implements $PaginatedHotelDtoCopyWith<$Res> {
  factory _$PaginatedHotelDtoCopyWith(_PaginatedHotelDto value, $Res Function(_PaginatedHotelDto) _then) = __$PaginatedHotelDtoCopyWithImpl;
@override @useResult
$Res call({
 List<HotelDto> data, int count
});




}
/// @nodoc
class __$PaginatedHotelDtoCopyWithImpl<$Res>
    implements _$PaginatedHotelDtoCopyWith<$Res> {
  __$PaginatedHotelDtoCopyWithImpl(this._self, this._then);

  final _PaginatedHotelDto _self;
  final $Res Function(_PaginatedHotelDto) _then;

/// Create a copy of PaginatedHotelDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? data = null,Object? count = null,}) {
  return _then(_PaginatedHotelDto(
data: null == data ? _self._data : data // ignore: cast_nullable_to_non_nullable
as List<HotelDto>,count: null == count ? _self.count : count // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$HotelCreateDto {

 String? get hotelName; String? get address; TimeTriplet? get checkInTime; TimeTriplet? get checkOutTime; String? get phone; String? get confirmationCode; bool? get includesBreakfast; bool? get includesParking;
/// Create a copy of HotelCreateDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$HotelCreateDtoCopyWith<HotelCreateDto> get copyWith => _$HotelCreateDtoCopyWithImpl<HotelCreateDto>(this as HotelCreateDto, _$identity);

  /// Serializes this HotelCreateDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is HotelCreateDto&&(identical(other.hotelName, hotelName) || other.hotelName == hotelName)&&(identical(other.address, address) || other.address == address)&&(identical(other.checkInTime, checkInTime) || other.checkInTime == checkInTime)&&(identical(other.checkOutTime, checkOutTime) || other.checkOutTime == checkOutTime)&&(identical(other.phone, phone) || other.phone == phone)&&(identical(other.confirmationCode, confirmationCode) || other.confirmationCode == confirmationCode)&&(identical(other.includesBreakfast, includesBreakfast) || other.includesBreakfast == includesBreakfast)&&(identical(other.includesParking, includesParking) || other.includesParking == includesParking));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,hotelName,address,checkInTime,checkOutTime,phone,confirmationCode,includesBreakfast,includesParking);

@override
String toString() {
  return 'HotelCreateDto(hotelName: $hotelName, address: $address, checkInTime: $checkInTime, checkOutTime: $checkOutTime, phone: $phone, confirmationCode: $confirmationCode, includesBreakfast: $includesBreakfast, includesParking: $includesParking)';
}


}

/// @nodoc
abstract mixin class $HotelCreateDtoCopyWith<$Res>  {
  factory $HotelCreateDtoCopyWith(HotelCreateDto value, $Res Function(HotelCreateDto) _then) = _$HotelCreateDtoCopyWithImpl;
@useResult
$Res call({
 String? hotelName, String? address, TimeTriplet? checkInTime, TimeTriplet? checkOutTime, String? phone, String? confirmationCode, bool? includesBreakfast, bool? includesParking
});


$TimeTripletCopyWith<$Res>? get checkInTime;$TimeTripletCopyWith<$Res>? get checkOutTime;

}
/// @nodoc
class _$HotelCreateDtoCopyWithImpl<$Res>
    implements $HotelCreateDtoCopyWith<$Res> {
  _$HotelCreateDtoCopyWithImpl(this._self, this._then);

  final HotelCreateDto _self;
  final $Res Function(HotelCreateDto) _then;

/// Create a copy of HotelCreateDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? hotelName = freezed,Object? address = freezed,Object? checkInTime = freezed,Object? checkOutTime = freezed,Object? phone = freezed,Object? confirmationCode = freezed,Object? includesBreakfast = freezed,Object? includesParking = freezed,}) {
  return _then(HotelCreateDto(
hotelName: freezed == hotelName ? _self.hotelName : hotelName // ignore: cast_nullable_to_non_nullable
as String?,address: freezed == address ? _self.address : address // ignore: cast_nullable_to_non_nullable
as String?,checkInTime: freezed == checkInTime ? _self.checkInTime : checkInTime // ignore: cast_nullable_to_non_nullable
as TimeTriplet?,checkOutTime: freezed == checkOutTime ? _self.checkOutTime : checkOutTime // ignore: cast_nullable_to_non_nullable
as TimeTriplet?,phone: freezed == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String?,confirmationCode: freezed == confirmationCode ? _self.confirmationCode : confirmationCode // ignore: cast_nullable_to_non_nullable
as String?,includesBreakfast: freezed == includesBreakfast ? _self.includesBreakfast : includesBreakfast // ignore: cast_nullable_to_non_nullable
as bool?,includesParking: freezed == includesParking ? _self.includesParking : includesParking // ignore: cast_nullable_to_non_nullable
as bool?,
  ));
}
/// Create a copy of HotelCreateDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TimeTripletCopyWith<$Res>? get checkInTime {
    if (_self.checkInTime == null) {
    return null;
  }

  return $TimeTripletCopyWith<$Res>(_self.checkInTime!, (value) {
    return _then(_self.copyWith(checkInTime: value));
  });
}/// Create a copy of HotelCreateDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TimeTripletCopyWith<$Res>? get checkOutTime {
    if (_self.checkOutTime == null) {
    return null;
  }

  return $TimeTripletCopyWith<$Res>(_self.checkOutTime!, (value) {
    return _then(_self.copyWith(checkOutTime: value));
  });
}
}


/// Adds pattern-matching-related methods to [HotelCreateDto].
extension HotelCreateDtoPatterns on HotelCreateDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _HotelCreateDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _HotelCreateDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _HotelCreateDto value)  $default,){
final _that = this;
switch (_that) {
case _HotelCreateDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _HotelCreateDto value)?  $default,){
final _that = this;
switch (_that) {
case _HotelCreateDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? hotelName,  String? address,  TimeTriplet? checkInTime,  TimeTriplet? checkOutTime,  String? phone,  String? confirmationCode,  bool? includesBreakfast,  bool? includesParking)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _HotelCreateDto() when $default != null:
return $default(_that.hotelName,_that.address,_that.checkInTime,_that.checkOutTime,_that.phone,_that.confirmationCode,_that.includesBreakfast,_that.includesParking);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? hotelName,  String? address,  TimeTriplet? checkInTime,  TimeTriplet? checkOutTime,  String? phone,  String? confirmationCode,  bool? includesBreakfast,  bool? includesParking)  $default,) {final _that = this;
switch (_that) {
case _HotelCreateDto():
return $default(_that.hotelName,_that.address,_that.checkInTime,_that.checkOutTime,_that.phone,_that.confirmationCode,_that.includesBreakfast,_that.includesParking);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? hotelName,  String? address,  TimeTriplet? checkInTime,  TimeTriplet? checkOutTime,  String? phone,  String? confirmationCode,  bool? includesBreakfast,  bool? includesParking)?  $default,) {final _that = this;
switch (_that) {
case _HotelCreateDto() when $default != null:
return $default(_that.hotelName,_that.address,_that.checkInTime,_that.checkOutTime,_that.phone,_that.confirmationCode,_that.includesBreakfast,_that.includesParking);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _HotelCreateDto implements HotelCreateDto {
  const _HotelCreateDto({this.hotelName, this.address, this.checkInTime, this.checkOutTime, this.phone, this.confirmationCode, this.includesBreakfast, this.includesParking});
  factory _HotelCreateDto.fromJson(Map<String, dynamic> json) => _$HotelCreateDtoFromJson(json);

@override final  String? hotelName;
@override final  String? address;
@override final  TimeTriplet? checkInTime;
@override final  TimeTriplet? checkOutTime;
@override final  String? phone;
@override final  String? confirmationCode;
@override final  bool? includesBreakfast;
@override final  bool? includesParking;

/// Create a copy of HotelCreateDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$HotelCreateDtoCopyWith<_HotelCreateDto> get copyWith => __$HotelCreateDtoCopyWithImpl<_HotelCreateDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$HotelCreateDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _HotelCreateDto&&(identical(other.hotelName, hotelName) || other.hotelName == hotelName)&&(identical(other.address, address) || other.address == address)&&(identical(other.checkInTime, checkInTime) || other.checkInTime == checkInTime)&&(identical(other.checkOutTime, checkOutTime) || other.checkOutTime == checkOutTime)&&(identical(other.phone, phone) || other.phone == phone)&&(identical(other.confirmationCode, confirmationCode) || other.confirmationCode == confirmationCode)&&(identical(other.includesBreakfast, includesBreakfast) || other.includesBreakfast == includesBreakfast)&&(identical(other.includesParking, includesParking) || other.includesParking == includesParking));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,hotelName,address,checkInTime,checkOutTime,phone,confirmationCode,includesBreakfast,includesParking);

@override
String toString() {
  return 'HotelCreateDto(hotelName: $hotelName, address: $address, checkInTime: $checkInTime, checkOutTime: $checkOutTime, phone: $phone, confirmationCode: $confirmationCode, includesBreakfast: $includesBreakfast, includesParking: $includesParking)';
}


}

/// @nodoc
abstract mixin class _$HotelCreateDtoCopyWith<$Res> implements $HotelCreateDtoCopyWith<$Res> {
  factory _$HotelCreateDtoCopyWith(_HotelCreateDto value, $Res Function(_HotelCreateDto) _then) = __$HotelCreateDtoCopyWithImpl;
@override @useResult
$Res call({
 String? hotelName, String? address, TimeTriplet? checkInTime, TimeTriplet? checkOutTime, String? phone, String? confirmationCode, bool? includesBreakfast, bool? includesParking
});


@override $TimeTripletCopyWith<$Res>? get checkInTime;@override $TimeTripletCopyWith<$Res>? get checkOutTime;

}
/// @nodoc
class __$HotelCreateDtoCopyWithImpl<$Res>
    implements _$HotelCreateDtoCopyWith<$Res> {
  __$HotelCreateDtoCopyWithImpl(this._self, this._then);

  final _HotelCreateDto _self;
  final $Res Function(_HotelCreateDto) _then;

/// Create a copy of HotelCreateDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? hotelName = freezed,Object? address = freezed,Object? checkInTime = freezed,Object? checkOutTime = freezed,Object? phone = freezed,Object? confirmationCode = freezed,Object? includesBreakfast = freezed,Object? includesParking = freezed,}) {
  return _then(_HotelCreateDto(
hotelName: freezed == hotelName ? _self.hotelName : hotelName // ignore: cast_nullable_to_non_nullable
as String?,address: freezed == address ? _self.address : address // ignore: cast_nullable_to_non_nullable
as String?,checkInTime: freezed == checkInTime ? _self.checkInTime : checkInTime // ignore: cast_nullable_to_non_nullable
as TimeTriplet?,checkOutTime: freezed == checkOutTime ? _self.checkOutTime : checkOutTime // ignore: cast_nullable_to_non_nullable
as TimeTriplet?,phone: freezed == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String?,confirmationCode: freezed == confirmationCode ? _self.confirmationCode : confirmationCode // ignore: cast_nullable_to_non_nullable
as String?,includesBreakfast: freezed == includesBreakfast ? _self.includesBreakfast : includesBreakfast // ignore: cast_nullable_to_non_nullable
as bool?,includesParking: freezed == includesParking ? _self.includesParking : includesParking // ignore: cast_nullable_to_non_nullable
as bool?,
  ));
}

/// Create a copy of HotelCreateDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TimeTripletCopyWith<$Res>? get checkInTime {
    if (_self.checkInTime == null) {
    return null;
  }

  return $TimeTripletCopyWith<$Res>(_self.checkInTime!, (value) {
    return _then(_self.copyWith(checkInTime: value));
  });
}/// Create a copy of HotelCreateDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TimeTripletCopyWith<$Res>? get checkOutTime {
    if (_self.checkOutTime == null) {
    return null;
  }

  return $TimeTripletCopyWith<$Res>(_self.checkOutTime!, (value) {
    return _then(_self.copyWith(checkOutTime: value));
  });
}
}


/// @nodoc
mixin _$HotelUpdateDto {

 String? get hotelName; String? get address; TimeTriplet? get checkInTime; TimeTriplet? get checkOutTime; String? get phone; String? get confirmationCode; bool? get includesBreakfast; bool? get includesParking;
/// Create a copy of HotelUpdateDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$HotelUpdateDtoCopyWith<HotelUpdateDto> get copyWith => _$HotelUpdateDtoCopyWithImpl<HotelUpdateDto>(this as HotelUpdateDto, _$identity);

  /// Serializes this HotelUpdateDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is HotelUpdateDto&&(identical(other.hotelName, hotelName) || other.hotelName == hotelName)&&(identical(other.address, address) || other.address == address)&&(identical(other.checkInTime, checkInTime) || other.checkInTime == checkInTime)&&(identical(other.checkOutTime, checkOutTime) || other.checkOutTime == checkOutTime)&&(identical(other.phone, phone) || other.phone == phone)&&(identical(other.confirmationCode, confirmationCode) || other.confirmationCode == confirmationCode)&&(identical(other.includesBreakfast, includesBreakfast) || other.includesBreakfast == includesBreakfast)&&(identical(other.includesParking, includesParking) || other.includesParking == includesParking));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,hotelName,address,checkInTime,checkOutTime,phone,confirmationCode,includesBreakfast,includesParking);

@override
String toString() {
  return 'HotelUpdateDto(hotelName: $hotelName, address: $address, checkInTime: $checkInTime, checkOutTime: $checkOutTime, phone: $phone, confirmationCode: $confirmationCode, includesBreakfast: $includesBreakfast, includesParking: $includesParking)';
}


}

/// @nodoc
abstract mixin class $HotelUpdateDtoCopyWith<$Res>  {
  factory $HotelUpdateDtoCopyWith(HotelUpdateDto value, $Res Function(HotelUpdateDto) _then) = _$HotelUpdateDtoCopyWithImpl;
@useResult
$Res call({
 String? hotelName, String? address, TimeTriplet? checkInTime, TimeTriplet? checkOutTime, String? phone, String? confirmationCode, bool? includesBreakfast, bool? includesParking
});


$TimeTripletCopyWith<$Res>? get checkInTime;$TimeTripletCopyWith<$Res>? get checkOutTime;

}
/// @nodoc
class _$HotelUpdateDtoCopyWithImpl<$Res>
    implements $HotelUpdateDtoCopyWith<$Res> {
  _$HotelUpdateDtoCopyWithImpl(this._self, this._then);

  final HotelUpdateDto _self;
  final $Res Function(HotelUpdateDto) _then;

/// Create a copy of HotelUpdateDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? hotelName = freezed,Object? address = freezed,Object? checkInTime = freezed,Object? checkOutTime = freezed,Object? phone = freezed,Object? confirmationCode = freezed,Object? includesBreakfast = freezed,Object? includesParking = freezed,}) {
  return _then(HotelUpdateDto(
hotelName: freezed == hotelName ? _self.hotelName : hotelName // ignore: cast_nullable_to_non_nullable
as String?,address: freezed == address ? _self.address : address // ignore: cast_nullable_to_non_nullable
as String?,checkInTime: freezed == checkInTime ? _self.checkInTime : checkInTime // ignore: cast_nullable_to_non_nullable
as TimeTriplet?,checkOutTime: freezed == checkOutTime ? _self.checkOutTime : checkOutTime // ignore: cast_nullable_to_non_nullable
as TimeTriplet?,phone: freezed == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String?,confirmationCode: freezed == confirmationCode ? _self.confirmationCode : confirmationCode // ignore: cast_nullable_to_non_nullable
as String?,includesBreakfast: freezed == includesBreakfast ? _self.includesBreakfast : includesBreakfast // ignore: cast_nullable_to_non_nullable
as bool?,includesParking: freezed == includesParking ? _self.includesParking : includesParking // ignore: cast_nullable_to_non_nullable
as bool?,
  ));
}
/// Create a copy of HotelUpdateDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TimeTripletCopyWith<$Res>? get checkInTime {
    if (_self.checkInTime == null) {
    return null;
  }

  return $TimeTripletCopyWith<$Res>(_self.checkInTime!, (value) {
    return _then(_self.copyWith(checkInTime: value));
  });
}/// Create a copy of HotelUpdateDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TimeTripletCopyWith<$Res>? get checkOutTime {
    if (_self.checkOutTime == null) {
    return null;
  }

  return $TimeTripletCopyWith<$Res>(_self.checkOutTime!, (value) {
    return _then(_self.copyWith(checkOutTime: value));
  });
}
}


/// Adds pattern-matching-related methods to [HotelUpdateDto].
extension HotelUpdateDtoPatterns on HotelUpdateDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _HotelUpdateDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _HotelUpdateDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _HotelUpdateDto value)  $default,){
final _that = this;
switch (_that) {
case _HotelUpdateDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _HotelUpdateDto value)?  $default,){
final _that = this;
switch (_that) {
case _HotelUpdateDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? hotelName,  String? address,  TimeTriplet? checkInTime,  TimeTriplet? checkOutTime,  String? phone,  String? confirmationCode,  bool? includesBreakfast,  bool? includesParking)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _HotelUpdateDto() when $default != null:
return $default(_that.hotelName,_that.address,_that.checkInTime,_that.checkOutTime,_that.phone,_that.confirmationCode,_that.includesBreakfast,_that.includesParking);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? hotelName,  String? address,  TimeTriplet? checkInTime,  TimeTriplet? checkOutTime,  String? phone,  String? confirmationCode,  bool? includesBreakfast,  bool? includesParking)  $default,) {final _that = this;
switch (_that) {
case _HotelUpdateDto():
return $default(_that.hotelName,_that.address,_that.checkInTime,_that.checkOutTime,_that.phone,_that.confirmationCode,_that.includesBreakfast,_that.includesParking);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? hotelName,  String? address,  TimeTriplet? checkInTime,  TimeTriplet? checkOutTime,  String? phone,  String? confirmationCode,  bool? includesBreakfast,  bool? includesParking)?  $default,) {final _that = this;
switch (_that) {
case _HotelUpdateDto() when $default != null:
return $default(_that.hotelName,_that.address,_that.checkInTime,_that.checkOutTime,_that.phone,_that.confirmationCode,_that.includesBreakfast,_that.includesParking);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _HotelUpdateDto implements HotelUpdateDto {
  const _HotelUpdateDto({this.hotelName, this.address, this.checkInTime, this.checkOutTime, this.phone, this.confirmationCode, this.includesBreakfast, this.includesParking});
  factory _HotelUpdateDto.fromJson(Map<String, dynamic> json) => _$HotelUpdateDtoFromJson(json);

@override final  String? hotelName;
@override final  String? address;
@override final  TimeTriplet? checkInTime;
@override final  TimeTriplet? checkOutTime;
@override final  String? phone;
@override final  String? confirmationCode;
@override final  bool? includesBreakfast;
@override final  bool? includesParking;

/// Create a copy of HotelUpdateDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$HotelUpdateDtoCopyWith<_HotelUpdateDto> get copyWith => __$HotelUpdateDtoCopyWithImpl<_HotelUpdateDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$HotelUpdateDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _HotelUpdateDto&&(identical(other.hotelName, hotelName) || other.hotelName == hotelName)&&(identical(other.address, address) || other.address == address)&&(identical(other.checkInTime, checkInTime) || other.checkInTime == checkInTime)&&(identical(other.checkOutTime, checkOutTime) || other.checkOutTime == checkOutTime)&&(identical(other.phone, phone) || other.phone == phone)&&(identical(other.confirmationCode, confirmationCode) || other.confirmationCode == confirmationCode)&&(identical(other.includesBreakfast, includesBreakfast) || other.includesBreakfast == includesBreakfast)&&(identical(other.includesParking, includesParking) || other.includesParking == includesParking));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,hotelName,address,checkInTime,checkOutTime,phone,confirmationCode,includesBreakfast,includesParking);

@override
String toString() {
  return 'HotelUpdateDto(hotelName: $hotelName, address: $address, checkInTime: $checkInTime, checkOutTime: $checkOutTime, phone: $phone, confirmationCode: $confirmationCode, includesBreakfast: $includesBreakfast, includesParking: $includesParking)';
}


}

/// @nodoc
abstract mixin class _$HotelUpdateDtoCopyWith<$Res> implements $HotelUpdateDtoCopyWith<$Res> {
  factory _$HotelUpdateDtoCopyWith(_HotelUpdateDto value, $Res Function(_HotelUpdateDto) _then) = __$HotelUpdateDtoCopyWithImpl;
@override @useResult
$Res call({
 String? hotelName, String? address, TimeTriplet? checkInTime, TimeTriplet? checkOutTime, String? phone, String? confirmationCode, bool? includesBreakfast, bool? includesParking
});


@override $TimeTripletCopyWith<$Res>? get checkInTime;@override $TimeTripletCopyWith<$Res>? get checkOutTime;

}
/// @nodoc
class __$HotelUpdateDtoCopyWithImpl<$Res>
    implements _$HotelUpdateDtoCopyWith<$Res> {
  __$HotelUpdateDtoCopyWithImpl(this._self, this._then);

  final _HotelUpdateDto _self;
  final $Res Function(_HotelUpdateDto) _then;

/// Create a copy of HotelUpdateDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? hotelName = freezed,Object? address = freezed,Object? checkInTime = freezed,Object? checkOutTime = freezed,Object? phone = freezed,Object? confirmationCode = freezed,Object? includesBreakfast = freezed,Object? includesParking = freezed,}) {
  return _then(_HotelUpdateDto(
hotelName: freezed == hotelName ? _self.hotelName : hotelName // ignore: cast_nullable_to_non_nullable
as String?,address: freezed == address ? _self.address : address // ignore: cast_nullable_to_non_nullable
as String?,checkInTime: freezed == checkInTime ? _self.checkInTime : checkInTime // ignore: cast_nullable_to_non_nullable
as TimeTriplet?,checkOutTime: freezed == checkOutTime ? _self.checkOutTime : checkOutTime // ignore: cast_nullable_to_non_nullable
as TimeTriplet?,phone: freezed == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String?,confirmationCode: freezed == confirmationCode ? _self.confirmationCode : confirmationCode // ignore: cast_nullable_to_non_nullable
as String?,includesBreakfast: freezed == includesBreakfast ? _self.includesBreakfast : includesBreakfast // ignore: cast_nullable_to_non_nullable
as bool?,includesParking: freezed == includesParking ? _self.includesParking : includesParking // ignore: cast_nullable_to_non_nullable
as bool?,
  ));
}

/// Create a copy of HotelUpdateDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TimeTripletCopyWith<$Res>? get checkInTime {
    if (_self.checkInTime == null) {
    return null;
  }

  return $TimeTripletCopyWith<$Res>(_self.checkInTime!, (value) {
    return _then(_self.copyWith(checkInTime: value));
  });
}/// Create a copy of HotelUpdateDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TimeTripletCopyWith<$Res>? get checkOutTime {
    if (_self.checkOutTime == null) {
    return null;
  }

  return $TimeTripletCopyWith<$Res>(_self.checkOutTime!, (value) {
    return _then(_self.copyWith(checkOutTime: value));
  });
}
}


/// @nodoc
mixin _$ApiHotelResponseDto {

 HotelDto get data;
/// Create a copy of ApiHotelResponseDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ApiHotelResponseDtoCopyWith<ApiHotelResponseDto> get copyWith => _$ApiHotelResponseDtoCopyWithImpl<ApiHotelResponseDto>(this as ApiHotelResponseDto, _$identity);

  /// Serializes this ApiHotelResponseDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ApiHotelResponseDto&&(identical(other.data, data) || other.data == data));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,data);

@override
String toString() {
  return 'ApiHotelResponseDto(data: $data)';
}


}

/// @nodoc
abstract mixin class $ApiHotelResponseDtoCopyWith<$Res>  {
  factory $ApiHotelResponseDtoCopyWith(ApiHotelResponseDto value, $Res Function(ApiHotelResponseDto) _then) = _$ApiHotelResponseDtoCopyWithImpl;
@useResult
$Res call({
 HotelDto data
});


$HotelDtoCopyWith<$Res> get data;

}
/// @nodoc
class _$ApiHotelResponseDtoCopyWithImpl<$Res>
    implements $ApiHotelResponseDtoCopyWith<$Res> {
  _$ApiHotelResponseDtoCopyWithImpl(this._self, this._then);

  final ApiHotelResponseDto _self;
  final $Res Function(ApiHotelResponseDto) _then;

/// Create a copy of ApiHotelResponseDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? data = null,}) {
  return _then(ApiHotelResponseDto(
data: null == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as HotelDto,
  ));
}
/// Create a copy of ApiHotelResponseDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$HotelDtoCopyWith<$Res> get data {
  
  return $HotelDtoCopyWith<$Res>(_self.data, (value) {
    return _then(_self.copyWith(data: value));
  });
}
}


/// Adds pattern-matching-related methods to [ApiHotelResponseDto].
extension ApiHotelResponseDtoPatterns on ApiHotelResponseDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ApiHotelResponseDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ApiHotelResponseDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ApiHotelResponseDto value)  $default,){
final _that = this;
switch (_that) {
case _ApiHotelResponseDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ApiHotelResponseDto value)?  $default,){
final _that = this;
switch (_that) {
case _ApiHotelResponseDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( HotelDto data)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ApiHotelResponseDto() when $default != null:
return $default(_that.data);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( HotelDto data)  $default,) {final _that = this;
switch (_that) {
case _ApiHotelResponseDto():
return $default(_that.data);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( HotelDto data)?  $default,) {final _that = this;
switch (_that) {
case _ApiHotelResponseDto() when $default != null:
return $default(_that.data);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ApiHotelResponseDto implements ApiHotelResponseDto {
  const _ApiHotelResponseDto({required this.data});
  factory _ApiHotelResponseDto.fromJson(Map<String, dynamic> json) => _$ApiHotelResponseDtoFromJson(json);

@override final  HotelDto data;

/// Create a copy of ApiHotelResponseDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ApiHotelResponseDtoCopyWith<_ApiHotelResponseDto> get copyWith => __$ApiHotelResponseDtoCopyWithImpl<_ApiHotelResponseDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ApiHotelResponseDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ApiHotelResponseDto&&(identical(other.data, data) || other.data == data));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,data);

@override
String toString() {
  return 'ApiHotelResponseDto(data: $data)';
}


}

/// @nodoc
abstract mixin class _$ApiHotelResponseDtoCopyWith<$Res> implements $ApiHotelResponseDtoCopyWith<$Res> {
  factory _$ApiHotelResponseDtoCopyWith(_ApiHotelResponseDto value, $Res Function(_ApiHotelResponseDto) _then) = __$ApiHotelResponseDtoCopyWithImpl;
@override @useResult
$Res call({
 HotelDto data
});


@override $HotelDtoCopyWith<$Res> get data;

}
/// @nodoc
class __$ApiHotelResponseDtoCopyWithImpl<$Res>
    implements _$ApiHotelResponseDtoCopyWith<$Res> {
  __$ApiHotelResponseDtoCopyWithImpl(this._self, this._then);

  final _ApiHotelResponseDto _self;
  final $Res Function(_ApiHotelResponseDto) _then;

/// Create a copy of ApiHotelResponseDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? data = null,}) {
  return _then(_ApiHotelResponseDto(
data: null == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as HotelDto,
  ));
}

/// Create a copy of ApiHotelResponseDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$HotelDtoCopyWith<$Res> get data {
  
  return $HotelDtoCopyWith<$Res>(_self.data, (value) {
    return _then(_self.copyWith(data: value));
  });
}
}


/// @nodoc
mixin _$SpotDto {

 String get id; String get tripId; String get userId; String get cardType; DateTime get createdAt; DateTime get updatedAt; int get schemaVersion; bool get isDeleted; String? get spotName; String? get address; String? get category; String? get notes; bool? get hasVisited;
/// Create a copy of SpotDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SpotDtoCopyWith<SpotDto> get copyWith => _$SpotDtoCopyWithImpl<SpotDto>(this as SpotDto, _$identity);

  /// Serializes this SpotDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SpotDto&&(identical(other.id, id) || other.id == id)&&(identical(other.tripId, tripId) || other.tripId == tripId)&&(identical(other.userId, userId) || other.userId == userId)&&(identical(other.cardType, cardType) || other.cardType == cardType)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.schemaVersion, schemaVersion) || other.schemaVersion == schemaVersion)&&(identical(other.isDeleted, isDeleted) || other.isDeleted == isDeleted)&&(identical(other.spotName, spotName) || other.spotName == spotName)&&(identical(other.address, address) || other.address == address)&&(identical(other.category, category) || other.category == category)&&(identical(other.notes, notes) || other.notes == notes)&&(identical(other.hasVisited, hasVisited) || other.hasVisited == hasVisited));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,tripId,userId,cardType,createdAt,updatedAt,schemaVersion,isDeleted,spotName,address,category,notes,hasVisited);

@override
String toString() {
  return 'SpotDto(id: $id, tripId: $tripId, userId: $userId, cardType: $cardType, createdAt: $createdAt, updatedAt: $updatedAt, schemaVersion: $schemaVersion, isDeleted: $isDeleted, spotName: $spotName, address: $address, category: $category, notes: $notes, hasVisited: $hasVisited)';
}


}

/// @nodoc
abstract mixin class $SpotDtoCopyWith<$Res>  {
  factory $SpotDtoCopyWith(SpotDto value, $Res Function(SpotDto) _then) = _$SpotDtoCopyWithImpl;
@useResult
$Res call({
 String id, String tripId, String userId, String cardType, DateTime createdAt, DateTime updatedAt, int schemaVersion, bool isDeleted, String? spotName, String? address, String? category, String? notes, bool? hasVisited
});




}
/// @nodoc
class _$SpotDtoCopyWithImpl<$Res>
    implements $SpotDtoCopyWith<$Res> {
  _$SpotDtoCopyWithImpl(this._self, this._then);

  final SpotDto _self;
  final $Res Function(SpotDto) _then;

/// Create a copy of SpotDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? tripId = null,Object? userId = null,Object? cardType = null,Object? createdAt = null,Object? updatedAt = null,Object? schemaVersion = null,Object? isDeleted = null,Object? spotName = freezed,Object? address = freezed,Object? category = freezed,Object? notes = freezed,Object? hasVisited = freezed,}) {
  return _then(SpotDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,tripId: null == tripId ? _self.tripId : tripId // ignore: cast_nullable_to_non_nullable
as String,userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String,cardType: null == cardType ? _self.cardType : cardType // ignore: cast_nullable_to_non_nullable
as String,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,schemaVersion: null == schemaVersion ? _self.schemaVersion : schemaVersion // ignore: cast_nullable_to_non_nullable
as int,isDeleted: null == isDeleted ? _self.isDeleted : isDeleted // ignore: cast_nullable_to_non_nullable
as bool,spotName: freezed == spotName ? _self.spotName : spotName // ignore: cast_nullable_to_non_nullable
as String?,address: freezed == address ? _self.address : address // ignore: cast_nullable_to_non_nullable
as String?,category: freezed == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String?,notes: freezed == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String?,hasVisited: freezed == hasVisited ? _self.hasVisited : hasVisited // ignore: cast_nullable_to_non_nullable
as bool?,
  ));
}

}


/// Adds pattern-matching-related methods to [SpotDto].
extension SpotDtoPatterns on SpotDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SpotDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SpotDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SpotDto value)  $default,){
final _that = this;
switch (_that) {
case _SpotDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SpotDto value)?  $default,){
final _that = this;
switch (_that) {
case _SpotDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String tripId,  String userId,  String cardType,  DateTime createdAt,  DateTime updatedAt,  int schemaVersion,  bool isDeleted,  String? spotName,  String? address,  String? category,  String? notes,  bool? hasVisited)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SpotDto() when $default != null:
return $default(_that.id,_that.tripId,_that.userId,_that.cardType,_that.createdAt,_that.updatedAt,_that.schemaVersion,_that.isDeleted,_that.spotName,_that.address,_that.category,_that.notes,_that.hasVisited);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String tripId,  String userId,  String cardType,  DateTime createdAt,  DateTime updatedAt,  int schemaVersion,  bool isDeleted,  String? spotName,  String? address,  String? category,  String? notes,  bool? hasVisited)  $default,) {final _that = this;
switch (_that) {
case _SpotDto():
return $default(_that.id,_that.tripId,_that.userId,_that.cardType,_that.createdAt,_that.updatedAt,_that.schemaVersion,_that.isDeleted,_that.spotName,_that.address,_that.category,_that.notes,_that.hasVisited);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String tripId,  String userId,  String cardType,  DateTime createdAt,  DateTime updatedAt,  int schemaVersion,  bool isDeleted,  String? spotName,  String? address,  String? category,  String? notes,  bool? hasVisited)?  $default,) {final _that = this;
switch (_that) {
case _SpotDto() when $default != null:
return $default(_that.id,_that.tripId,_that.userId,_that.cardType,_that.createdAt,_that.updatedAt,_that.schemaVersion,_that.isDeleted,_that.spotName,_that.address,_that.category,_that.notes,_that.hasVisited);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SpotDto implements SpotDto {
  const _SpotDto({required this.id, required this.tripId, required this.userId, required this.cardType, required this.createdAt, required this.updatedAt, required this.schemaVersion, required this.isDeleted, this.spotName, this.address, this.category, this.notes, this.hasVisited});
  factory _SpotDto.fromJson(Map<String, dynamic> json) => _$SpotDtoFromJson(json);

@override final  String id;
@override final  String tripId;
@override final  String userId;
@override final  String cardType;
@override final  DateTime createdAt;
@override final  DateTime updatedAt;
@override final  int schemaVersion;
@override final  bool isDeleted;
@override final  String? spotName;
@override final  String? address;
@override final  String? category;
@override final  String? notes;
@override final  bool? hasVisited;

/// Create a copy of SpotDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SpotDtoCopyWith<_SpotDto> get copyWith => __$SpotDtoCopyWithImpl<_SpotDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SpotDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SpotDto&&(identical(other.id, id) || other.id == id)&&(identical(other.tripId, tripId) || other.tripId == tripId)&&(identical(other.userId, userId) || other.userId == userId)&&(identical(other.cardType, cardType) || other.cardType == cardType)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.schemaVersion, schemaVersion) || other.schemaVersion == schemaVersion)&&(identical(other.isDeleted, isDeleted) || other.isDeleted == isDeleted)&&(identical(other.spotName, spotName) || other.spotName == spotName)&&(identical(other.address, address) || other.address == address)&&(identical(other.category, category) || other.category == category)&&(identical(other.notes, notes) || other.notes == notes)&&(identical(other.hasVisited, hasVisited) || other.hasVisited == hasVisited));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,tripId,userId,cardType,createdAt,updatedAt,schemaVersion,isDeleted,spotName,address,category,notes,hasVisited);

@override
String toString() {
  return 'SpotDto(id: $id, tripId: $tripId, userId: $userId, cardType: $cardType, createdAt: $createdAt, updatedAt: $updatedAt, schemaVersion: $schemaVersion, isDeleted: $isDeleted, spotName: $spotName, address: $address, category: $category, notes: $notes, hasVisited: $hasVisited)';
}


}

/// @nodoc
abstract mixin class _$SpotDtoCopyWith<$Res> implements $SpotDtoCopyWith<$Res> {
  factory _$SpotDtoCopyWith(_SpotDto value, $Res Function(_SpotDto) _then) = __$SpotDtoCopyWithImpl;
@override @useResult
$Res call({
 String id, String tripId, String userId, String cardType, DateTime createdAt, DateTime updatedAt, int schemaVersion, bool isDeleted, String? spotName, String? address, String? category, String? notes, bool? hasVisited
});




}
/// @nodoc
class __$SpotDtoCopyWithImpl<$Res>
    implements _$SpotDtoCopyWith<$Res> {
  __$SpotDtoCopyWithImpl(this._self, this._then);

  final _SpotDto _self;
  final $Res Function(_SpotDto) _then;

/// Create a copy of SpotDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? tripId = null,Object? userId = null,Object? cardType = null,Object? createdAt = null,Object? updatedAt = null,Object? schemaVersion = null,Object? isDeleted = null,Object? spotName = freezed,Object? address = freezed,Object? category = freezed,Object? notes = freezed,Object? hasVisited = freezed,}) {
  return _then(_SpotDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,tripId: null == tripId ? _self.tripId : tripId // ignore: cast_nullable_to_non_nullable
as String,userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String,cardType: null == cardType ? _self.cardType : cardType // ignore: cast_nullable_to_non_nullable
as String,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,schemaVersion: null == schemaVersion ? _self.schemaVersion : schemaVersion // ignore: cast_nullable_to_non_nullable
as int,isDeleted: null == isDeleted ? _self.isDeleted : isDeleted // ignore: cast_nullable_to_non_nullable
as bool,spotName: freezed == spotName ? _self.spotName : spotName // ignore: cast_nullable_to_non_nullable
as String?,address: freezed == address ? _self.address : address // ignore: cast_nullable_to_non_nullable
as String?,category: freezed == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String?,notes: freezed == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String?,hasVisited: freezed == hasVisited ? _self.hasVisited : hasVisited // ignore: cast_nullable_to_non_nullable
as bool?,
  ));
}


}


/// @nodoc
mixin _$PaginatedSpotDto {

 List<SpotDto> get data; int get count;
/// Create a copy of PaginatedSpotDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PaginatedSpotDtoCopyWith<PaginatedSpotDto> get copyWith => _$PaginatedSpotDtoCopyWithImpl<PaginatedSpotDto>(this as PaginatedSpotDto, _$identity);

  /// Serializes this PaginatedSpotDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PaginatedSpotDto&&const DeepCollectionEquality().equals(other.data, data)&&(identical(other.count, count) || other.count == count));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(data),count);

@override
String toString() {
  return 'PaginatedSpotDto(data: $data, count: $count)';
}


}

/// @nodoc
abstract mixin class $PaginatedSpotDtoCopyWith<$Res>  {
  factory $PaginatedSpotDtoCopyWith(PaginatedSpotDto value, $Res Function(PaginatedSpotDto) _then) = _$PaginatedSpotDtoCopyWithImpl;
@useResult
$Res call({
 List<SpotDto> data, int count
});




}
/// @nodoc
class _$PaginatedSpotDtoCopyWithImpl<$Res>
    implements $PaginatedSpotDtoCopyWith<$Res> {
  _$PaginatedSpotDtoCopyWithImpl(this._self, this._then);

  final PaginatedSpotDto _self;
  final $Res Function(PaginatedSpotDto) _then;

/// Create a copy of PaginatedSpotDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? data = null,Object? count = null,}) {
  return _then(PaginatedSpotDto(
data: null == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as List<SpotDto>,count: null == count ? _self.count : count // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [PaginatedSpotDto].
extension PaginatedSpotDtoPatterns on PaginatedSpotDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PaginatedSpotDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PaginatedSpotDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PaginatedSpotDto value)  $default,){
final _that = this;
switch (_that) {
case _PaginatedSpotDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PaginatedSpotDto value)?  $default,){
final _that = this;
switch (_that) {
case _PaginatedSpotDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<SpotDto> data,  int count)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PaginatedSpotDto() when $default != null:
return $default(_that.data,_that.count);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<SpotDto> data,  int count)  $default,) {final _that = this;
switch (_that) {
case _PaginatedSpotDto():
return $default(_that.data,_that.count);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<SpotDto> data,  int count)?  $default,) {final _that = this;
switch (_that) {
case _PaginatedSpotDto() when $default != null:
return $default(_that.data,_that.count);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PaginatedSpotDto implements PaginatedSpotDto {
  const _PaginatedSpotDto({required  List<SpotDto> data, required this.count}): _data = data;
  factory _PaginatedSpotDto.fromJson(Map<String, dynamic> json) => _$PaginatedSpotDtoFromJson(json);

 final  List<SpotDto> _data;
@override List<SpotDto> get data {
  if (_data is EqualUnmodifiableListView) return _data;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_data);
}

@override final  int count;

/// Create a copy of PaginatedSpotDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PaginatedSpotDtoCopyWith<_PaginatedSpotDto> get copyWith => __$PaginatedSpotDtoCopyWithImpl<_PaginatedSpotDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PaginatedSpotDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PaginatedSpotDto&&const DeepCollectionEquality().equals(other._data, _data)&&(identical(other.count, count) || other.count == count));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_data),count);

@override
String toString() {
  return 'PaginatedSpotDto(data: $data, count: $count)';
}


}

/// @nodoc
abstract mixin class _$PaginatedSpotDtoCopyWith<$Res> implements $PaginatedSpotDtoCopyWith<$Res> {
  factory _$PaginatedSpotDtoCopyWith(_PaginatedSpotDto value, $Res Function(_PaginatedSpotDto) _then) = __$PaginatedSpotDtoCopyWithImpl;
@override @useResult
$Res call({
 List<SpotDto> data, int count
});




}
/// @nodoc
class __$PaginatedSpotDtoCopyWithImpl<$Res>
    implements _$PaginatedSpotDtoCopyWith<$Res> {
  __$PaginatedSpotDtoCopyWithImpl(this._self, this._then);

  final _PaginatedSpotDto _self;
  final $Res Function(_PaginatedSpotDto) _then;

/// Create a copy of PaginatedSpotDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? data = null,Object? count = null,}) {
  return _then(_PaginatedSpotDto(
data: null == data ? _self._data : data // ignore: cast_nullable_to_non_nullable
as List<SpotDto>,count: null == count ? _self.count : count // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$SpotCreateDto {

 String? get spotName; String? get address; String? get category; String? get notes; bool? get hasVisited;
/// Create a copy of SpotCreateDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SpotCreateDtoCopyWith<SpotCreateDto> get copyWith => _$SpotCreateDtoCopyWithImpl<SpotCreateDto>(this as SpotCreateDto, _$identity);

  /// Serializes this SpotCreateDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SpotCreateDto&&(identical(other.spotName, spotName) || other.spotName == spotName)&&(identical(other.address, address) || other.address == address)&&(identical(other.category, category) || other.category == category)&&(identical(other.notes, notes) || other.notes == notes)&&(identical(other.hasVisited, hasVisited) || other.hasVisited == hasVisited));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,spotName,address,category,notes,hasVisited);

@override
String toString() {
  return 'SpotCreateDto(spotName: $spotName, address: $address, category: $category, notes: $notes, hasVisited: $hasVisited)';
}


}

/// @nodoc
abstract mixin class $SpotCreateDtoCopyWith<$Res>  {
  factory $SpotCreateDtoCopyWith(SpotCreateDto value, $Res Function(SpotCreateDto) _then) = _$SpotCreateDtoCopyWithImpl;
@useResult
$Res call({
 String? spotName, String? address, String? category, String? notes, bool? hasVisited
});




}
/// @nodoc
class _$SpotCreateDtoCopyWithImpl<$Res>
    implements $SpotCreateDtoCopyWith<$Res> {
  _$SpotCreateDtoCopyWithImpl(this._self, this._then);

  final SpotCreateDto _self;
  final $Res Function(SpotCreateDto) _then;

/// Create a copy of SpotCreateDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? spotName = freezed,Object? address = freezed,Object? category = freezed,Object? notes = freezed,Object? hasVisited = freezed,}) {
  return _then(SpotCreateDto(
spotName: freezed == spotName ? _self.spotName : spotName // ignore: cast_nullable_to_non_nullable
as String?,address: freezed == address ? _self.address : address // ignore: cast_nullable_to_non_nullable
as String?,category: freezed == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String?,notes: freezed == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String?,hasVisited: freezed == hasVisited ? _self.hasVisited : hasVisited // ignore: cast_nullable_to_non_nullable
as bool?,
  ));
}

}


/// Adds pattern-matching-related methods to [SpotCreateDto].
extension SpotCreateDtoPatterns on SpotCreateDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SpotCreateDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SpotCreateDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SpotCreateDto value)  $default,){
final _that = this;
switch (_that) {
case _SpotCreateDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SpotCreateDto value)?  $default,){
final _that = this;
switch (_that) {
case _SpotCreateDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? spotName,  String? address,  String? category,  String? notes,  bool? hasVisited)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SpotCreateDto() when $default != null:
return $default(_that.spotName,_that.address,_that.category,_that.notes,_that.hasVisited);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? spotName,  String? address,  String? category,  String? notes,  bool? hasVisited)  $default,) {final _that = this;
switch (_that) {
case _SpotCreateDto():
return $default(_that.spotName,_that.address,_that.category,_that.notes,_that.hasVisited);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? spotName,  String? address,  String? category,  String? notes,  bool? hasVisited)?  $default,) {final _that = this;
switch (_that) {
case _SpotCreateDto() when $default != null:
return $default(_that.spotName,_that.address,_that.category,_that.notes,_that.hasVisited);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SpotCreateDto implements SpotCreateDto {
  const _SpotCreateDto({this.spotName, this.address, this.category, this.notes, this.hasVisited});
  factory _SpotCreateDto.fromJson(Map<String, dynamic> json) => _$SpotCreateDtoFromJson(json);

@override final  String? spotName;
@override final  String? address;
@override final  String? category;
@override final  String? notes;
@override final  bool? hasVisited;

/// Create a copy of SpotCreateDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SpotCreateDtoCopyWith<_SpotCreateDto> get copyWith => __$SpotCreateDtoCopyWithImpl<_SpotCreateDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SpotCreateDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SpotCreateDto&&(identical(other.spotName, spotName) || other.spotName == spotName)&&(identical(other.address, address) || other.address == address)&&(identical(other.category, category) || other.category == category)&&(identical(other.notes, notes) || other.notes == notes)&&(identical(other.hasVisited, hasVisited) || other.hasVisited == hasVisited));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,spotName,address,category,notes,hasVisited);

@override
String toString() {
  return 'SpotCreateDto(spotName: $spotName, address: $address, category: $category, notes: $notes, hasVisited: $hasVisited)';
}


}

/// @nodoc
abstract mixin class _$SpotCreateDtoCopyWith<$Res> implements $SpotCreateDtoCopyWith<$Res> {
  factory _$SpotCreateDtoCopyWith(_SpotCreateDto value, $Res Function(_SpotCreateDto) _then) = __$SpotCreateDtoCopyWithImpl;
@override @useResult
$Res call({
 String? spotName, String? address, String? category, String? notes, bool? hasVisited
});




}
/// @nodoc
class __$SpotCreateDtoCopyWithImpl<$Res>
    implements _$SpotCreateDtoCopyWith<$Res> {
  __$SpotCreateDtoCopyWithImpl(this._self, this._then);

  final _SpotCreateDto _self;
  final $Res Function(_SpotCreateDto) _then;

/// Create a copy of SpotCreateDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? spotName = freezed,Object? address = freezed,Object? category = freezed,Object? notes = freezed,Object? hasVisited = freezed,}) {
  return _then(_SpotCreateDto(
spotName: freezed == spotName ? _self.spotName : spotName // ignore: cast_nullable_to_non_nullable
as String?,address: freezed == address ? _self.address : address // ignore: cast_nullable_to_non_nullable
as String?,category: freezed == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String?,notes: freezed == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String?,hasVisited: freezed == hasVisited ? _self.hasVisited : hasVisited // ignore: cast_nullable_to_non_nullable
as bool?,
  ));
}


}


/// @nodoc
mixin _$SpotUpdateDto {

 String? get spotName; String? get address; String? get category; String? get notes; bool? get hasVisited;
/// Create a copy of SpotUpdateDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SpotUpdateDtoCopyWith<SpotUpdateDto> get copyWith => _$SpotUpdateDtoCopyWithImpl<SpotUpdateDto>(this as SpotUpdateDto, _$identity);

  /// Serializes this SpotUpdateDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SpotUpdateDto&&(identical(other.spotName, spotName) || other.spotName == spotName)&&(identical(other.address, address) || other.address == address)&&(identical(other.category, category) || other.category == category)&&(identical(other.notes, notes) || other.notes == notes)&&(identical(other.hasVisited, hasVisited) || other.hasVisited == hasVisited));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,spotName,address,category,notes,hasVisited);

@override
String toString() {
  return 'SpotUpdateDto(spotName: $spotName, address: $address, category: $category, notes: $notes, hasVisited: $hasVisited)';
}


}

/// @nodoc
abstract mixin class $SpotUpdateDtoCopyWith<$Res>  {
  factory $SpotUpdateDtoCopyWith(SpotUpdateDto value, $Res Function(SpotUpdateDto) _then) = _$SpotUpdateDtoCopyWithImpl;
@useResult
$Res call({
 String? spotName, String? address, String? category, String? notes, bool? hasVisited
});




}
/// @nodoc
class _$SpotUpdateDtoCopyWithImpl<$Res>
    implements $SpotUpdateDtoCopyWith<$Res> {
  _$SpotUpdateDtoCopyWithImpl(this._self, this._then);

  final SpotUpdateDto _self;
  final $Res Function(SpotUpdateDto) _then;

/// Create a copy of SpotUpdateDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? spotName = freezed,Object? address = freezed,Object? category = freezed,Object? notes = freezed,Object? hasVisited = freezed,}) {
  return _then(SpotUpdateDto(
spotName: freezed == spotName ? _self.spotName : spotName // ignore: cast_nullable_to_non_nullable
as String?,address: freezed == address ? _self.address : address // ignore: cast_nullable_to_non_nullable
as String?,category: freezed == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String?,notes: freezed == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String?,hasVisited: freezed == hasVisited ? _self.hasVisited : hasVisited // ignore: cast_nullable_to_non_nullable
as bool?,
  ));
}

}


/// Adds pattern-matching-related methods to [SpotUpdateDto].
extension SpotUpdateDtoPatterns on SpotUpdateDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SpotUpdateDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SpotUpdateDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SpotUpdateDto value)  $default,){
final _that = this;
switch (_that) {
case _SpotUpdateDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SpotUpdateDto value)?  $default,){
final _that = this;
switch (_that) {
case _SpotUpdateDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? spotName,  String? address,  String? category,  String? notes,  bool? hasVisited)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SpotUpdateDto() when $default != null:
return $default(_that.spotName,_that.address,_that.category,_that.notes,_that.hasVisited);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? spotName,  String? address,  String? category,  String? notes,  bool? hasVisited)  $default,) {final _that = this;
switch (_that) {
case _SpotUpdateDto():
return $default(_that.spotName,_that.address,_that.category,_that.notes,_that.hasVisited);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? spotName,  String? address,  String? category,  String? notes,  bool? hasVisited)?  $default,) {final _that = this;
switch (_that) {
case _SpotUpdateDto() when $default != null:
return $default(_that.spotName,_that.address,_that.category,_that.notes,_that.hasVisited);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SpotUpdateDto implements SpotUpdateDto {
  const _SpotUpdateDto({this.spotName, this.address, this.category, this.notes, this.hasVisited});
  factory _SpotUpdateDto.fromJson(Map<String, dynamic> json) => _$SpotUpdateDtoFromJson(json);

@override final  String? spotName;
@override final  String? address;
@override final  String? category;
@override final  String? notes;
@override final  bool? hasVisited;

/// Create a copy of SpotUpdateDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SpotUpdateDtoCopyWith<_SpotUpdateDto> get copyWith => __$SpotUpdateDtoCopyWithImpl<_SpotUpdateDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SpotUpdateDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SpotUpdateDto&&(identical(other.spotName, spotName) || other.spotName == spotName)&&(identical(other.address, address) || other.address == address)&&(identical(other.category, category) || other.category == category)&&(identical(other.notes, notes) || other.notes == notes)&&(identical(other.hasVisited, hasVisited) || other.hasVisited == hasVisited));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,spotName,address,category,notes,hasVisited);

@override
String toString() {
  return 'SpotUpdateDto(spotName: $spotName, address: $address, category: $category, notes: $notes, hasVisited: $hasVisited)';
}


}

/// @nodoc
abstract mixin class _$SpotUpdateDtoCopyWith<$Res> implements $SpotUpdateDtoCopyWith<$Res> {
  factory _$SpotUpdateDtoCopyWith(_SpotUpdateDto value, $Res Function(_SpotUpdateDto) _then) = __$SpotUpdateDtoCopyWithImpl;
@override @useResult
$Res call({
 String? spotName, String? address, String? category, String? notes, bool? hasVisited
});




}
/// @nodoc
class __$SpotUpdateDtoCopyWithImpl<$Res>
    implements _$SpotUpdateDtoCopyWith<$Res> {
  __$SpotUpdateDtoCopyWithImpl(this._self, this._then);

  final _SpotUpdateDto _self;
  final $Res Function(_SpotUpdateDto) _then;

/// Create a copy of SpotUpdateDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? spotName = freezed,Object? address = freezed,Object? category = freezed,Object? notes = freezed,Object? hasVisited = freezed,}) {
  return _then(_SpotUpdateDto(
spotName: freezed == spotName ? _self.spotName : spotName // ignore: cast_nullable_to_non_nullable
as String?,address: freezed == address ? _self.address : address // ignore: cast_nullable_to_non_nullable
as String?,category: freezed == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String?,notes: freezed == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String?,hasVisited: freezed == hasVisited ? _self.hasVisited : hasVisited // ignore: cast_nullable_to_non_nullable
as bool?,
  ));
}


}


/// @nodoc
mixin _$ApiSpotResponseDto {

 SpotDto get data;
/// Create a copy of ApiSpotResponseDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ApiSpotResponseDtoCopyWith<ApiSpotResponseDto> get copyWith => _$ApiSpotResponseDtoCopyWithImpl<ApiSpotResponseDto>(this as ApiSpotResponseDto, _$identity);

  /// Serializes this ApiSpotResponseDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ApiSpotResponseDto&&(identical(other.data, data) || other.data == data));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,data);

@override
String toString() {
  return 'ApiSpotResponseDto(data: $data)';
}


}

/// @nodoc
abstract mixin class $ApiSpotResponseDtoCopyWith<$Res>  {
  factory $ApiSpotResponseDtoCopyWith(ApiSpotResponseDto value, $Res Function(ApiSpotResponseDto) _then) = _$ApiSpotResponseDtoCopyWithImpl;
@useResult
$Res call({
 SpotDto data
});


$SpotDtoCopyWith<$Res> get data;

}
/// @nodoc
class _$ApiSpotResponseDtoCopyWithImpl<$Res>
    implements $ApiSpotResponseDtoCopyWith<$Res> {
  _$ApiSpotResponseDtoCopyWithImpl(this._self, this._then);

  final ApiSpotResponseDto _self;
  final $Res Function(ApiSpotResponseDto) _then;

/// Create a copy of ApiSpotResponseDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? data = null,}) {
  return _then(ApiSpotResponseDto(
data: null == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as SpotDto,
  ));
}
/// Create a copy of ApiSpotResponseDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SpotDtoCopyWith<$Res> get data {
  
  return $SpotDtoCopyWith<$Res>(_self.data, (value) {
    return _then(_self.copyWith(data: value));
  });
}
}


/// Adds pattern-matching-related methods to [ApiSpotResponseDto].
extension ApiSpotResponseDtoPatterns on ApiSpotResponseDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ApiSpotResponseDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ApiSpotResponseDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ApiSpotResponseDto value)  $default,){
final _that = this;
switch (_that) {
case _ApiSpotResponseDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ApiSpotResponseDto value)?  $default,){
final _that = this;
switch (_that) {
case _ApiSpotResponseDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( SpotDto data)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ApiSpotResponseDto() when $default != null:
return $default(_that.data);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( SpotDto data)  $default,) {final _that = this;
switch (_that) {
case _ApiSpotResponseDto():
return $default(_that.data);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( SpotDto data)?  $default,) {final _that = this;
switch (_that) {
case _ApiSpotResponseDto() when $default != null:
return $default(_that.data);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ApiSpotResponseDto implements ApiSpotResponseDto {
  const _ApiSpotResponseDto({required this.data});
  factory _ApiSpotResponseDto.fromJson(Map<String, dynamic> json) => _$ApiSpotResponseDtoFromJson(json);

@override final  SpotDto data;

/// Create a copy of ApiSpotResponseDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ApiSpotResponseDtoCopyWith<_ApiSpotResponseDto> get copyWith => __$ApiSpotResponseDtoCopyWithImpl<_ApiSpotResponseDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ApiSpotResponseDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ApiSpotResponseDto&&(identical(other.data, data) || other.data == data));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,data);

@override
String toString() {
  return 'ApiSpotResponseDto(data: $data)';
}


}

/// @nodoc
abstract mixin class _$ApiSpotResponseDtoCopyWith<$Res> implements $ApiSpotResponseDtoCopyWith<$Res> {
  factory _$ApiSpotResponseDtoCopyWith(_ApiSpotResponseDto value, $Res Function(_ApiSpotResponseDto) _then) = __$ApiSpotResponseDtoCopyWithImpl;
@override @useResult
$Res call({
 SpotDto data
});


@override $SpotDtoCopyWith<$Res> get data;

}
/// @nodoc
class __$ApiSpotResponseDtoCopyWithImpl<$Res>
    implements _$ApiSpotResponseDtoCopyWith<$Res> {
  __$ApiSpotResponseDtoCopyWithImpl(this._self, this._then);

  final _ApiSpotResponseDto _self;
  final $Res Function(_ApiSpotResponseDto) _then;

/// Create a copy of ApiSpotResponseDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? data = null,}) {
  return _then(_ApiSpotResponseDto(
data: null == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as SpotDto,
  ));
}

/// Create a copy of ApiSpotResponseDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SpotDtoCopyWith<$Res> get data {
  
  return $SpotDtoCopyWith<$Res>(_self.data, (value) {
    return _then(_self.copyWith(data: value));
  });
}
}

// dart format on
