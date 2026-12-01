// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'card.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$FlightCard {

 String get id; String get tripId; String get userId; String get cardType; DateTime get createdAt; DateTime get updatedAt; int get schemaVersion; bool get isDeleted; String? get direction; String? get airline; String? get flightNumber; String? get confirmationCode; String? get departureAirport; String? get terminal; String? get gate; TimeTriplet? get scheduledDeparture; String? get arrivalAirport; TimeTriplet? get scheduledArrival; String? get seat; String? get boardingGroup; bool? get hasCheckedBag; List<String>? get passengerNames;
/// Create a copy of FlightCard
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FlightCardCopyWith<FlightCard> get copyWith => _$FlightCardCopyWithImpl<FlightCard>(this as FlightCard, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FlightCard&&(identical(other.id, id) || other.id == id)&&(identical(other.tripId, tripId) || other.tripId == tripId)&&(identical(other.userId, userId) || other.userId == userId)&&(identical(other.cardType, cardType) || other.cardType == cardType)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.schemaVersion, schemaVersion) || other.schemaVersion == schemaVersion)&&(identical(other.isDeleted, isDeleted) || other.isDeleted == isDeleted)&&(identical(other.direction, direction) || other.direction == direction)&&(identical(other.airline, airline) || other.airline == airline)&&(identical(other.flightNumber, flightNumber) || other.flightNumber == flightNumber)&&(identical(other.confirmationCode, confirmationCode) || other.confirmationCode == confirmationCode)&&(identical(other.departureAirport, departureAirport) || other.departureAirport == departureAirport)&&(identical(other.terminal, terminal) || other.terminal == terminal)&&(identical(other.gate, gate) || other.gate == gate)&&(identical(other.scheduledDeparture, scheduledDeparture) || other.scheduledDeparture == scheduledDeparture)&&(identical(other.arrivalAirport, arrivalAirport) || other.arrivalAirport == arrivalAirport)&&(identical(other.scheduledArrival, scheduledArrival) || other.scheduledArrival == scheduledArrival)&&(identical(other.seat, seat) || other.seat == seat)&&(identical(other.boardingGroup, boardingGroup) || other.boardingGroup == boardingGroup)&&(identical(other.hasCheckedBag, hasCheckedBag) || other.hasCheckedBag == hasCheckedBag)&&const DeepCollectionEquality().equals(other.passengerNames, passengerNames));
}


@override
int get hashCode => Object.hashAll([runtimeType,id,tripId,userId,cardType,createdAt,updatedAt,schemaVersion,isDeleted,direction,airline,flightNumber,confirmationCode,departureAirport,terminal,gate,scheduledDeparture,arrivalAirport,scheduledArrival,seat,boardingGroup,hasCheckedBag,const DeepCollectionEquality().hash(passengerNames)]);

@override
String toString() {
  return 'FlightCard(id: $id, tripId: $tripId, userId: $userId, cardType: $cardType, createdAt: $createdAt, updatedAt: $updatedAt, schemaVersion: $schemaVersion, isDeleted: $isDeleted, direction: $direction, airline: $airline, flightNumber: $flightNumber, confirmationCode: $confirmationCode, departureAirport: $departureAirport, terminal: $terminal, gate: $gate, scheduledDeparture: $scheduledDeparture, arrivalAirport: $arrivalAirport, scheduledArrival: $scheduledArrival, seat: $seat, boardingGroup: $boardingGroup, hasCheckedBag: $hasCheckedBag, passengerNames: $passengerNames)';
}


}

/// @nodoc
abstract mixin class $FlightCardCopyWith<$Res>  {
  factory $FlightCardCopyWith(FlightCard value, $Res Function(FlightCard) _then) = _$FlightCardCopyWithImpl;
@useResult
$Res call({
 String id, String tripId, String userId, String cardType, DateTime createdAt, DateTime updatedAt, int schemaVersion, bool isDeleted, String? direction, String? airline, String? flightNumber, String? confirmationCode, String? departureAirport, String? terminal, String? gate, TimeTriplet? scheduledDeparture, String? arrivalAirport, TimeTriplet? scheduledArrival, String? seat, String? boardingGroup, bool? hasCheckedBag, List<String>? passengerNames
});


$TimeTripletCopyWith<$Res>? get scheduledDeparture;$TimeTripletCopyWith<$Res>? get scheduledArrival;

}
/// @nodoc
class _$FlightCardCopyWithImpl<$Res>
    implements $FlightCardCopyWith<$Res> {
  _$FlightCardCopyWithImpl(this._self, this._then);

  final FlightCard _self;
  final $Res Function(FlightCard) _then;

/// Create a copy of FlightCard
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? tripId = null,Object? userId = null,Object? cardType = null,Object? createdAt = null,Object? updatedAt = null,Object? schemaVersion = null,Object? isDeleted = null,Object? direction = freezed,Object? airline = freezed,Object? flightNumber = freezed,Object? confirmationCode = freezed,Object? departureAirport = freezed,Object? terminal = freezed,Object? gate = freezed,Object? scheduledDeparture = freezed,Object? arrivalAirport = freezed,Object? scheduledArrival = freezed,Object? seat = freezed,Object? boardingGroup = freezed,Object? hasCheckedBag = freezed,Object? passengerNames = freezed,}) {
  return _then(FlightCard(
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
/// Create a copy of FlightCard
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
}/// Create a copy of FlightCard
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


/// Adds pattern-matching-related methods to [FlightCard].
extension FlightCardPatterns on FlightCard {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _FlightCard value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _FlightCard() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _FlightCard value)  $default,){
final _that = this;
switch (_that) {
case _FlightCard():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _FlightCard value)?  $default,){
final _that = this;
switch (_that) {
case _FlightCard() when $default != null:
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
case _FlightCard() when $default != null:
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
case _FlightCard():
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
case _FlightCard() when $default != null:
return $default(_that.id,_that.tripId,_that.userId,_that.cardType,_that.createdAt,_that.updatedAt,_that.schemaVersion,_that.isDeleted,_that.direction,_that.airline,_that.flightNumber,_that.confirmationCode,_that.departureAirport,_that.terminal,_that.gate,_that.scheduledDeparture,_that.arrivalAirport,_that.scheduledArrival,_that.seat,_that.boardingGroup,_that.hasCheckedBag,_that.passengerNames);case _:
  return null;

}
}

}

/// @nodoc


class _FlightCard implements FlightCard {
  const _FlightCard({required this.id, required this.tripId, required this.userId, required this.cardType, required this.createdAt, required this.updatedAt, required this.schemaVersion, required this.isDeleted, this.direction, this.airline, this.flightNumber, this.confirmationCode, this.departureAirport, this.terminal, this.gate, this.scheduledDeparture, this.arrivalAirport, this.scheduledArrival, this.seat, this.boardingGroup, this.hasCheckedBag,  List<String>? passengerNames}): _passengerNames = passengerNames;
  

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


/// Create a copy of FlightCard
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FlightCardCopyWith<_FlightCard> get copyWith => __$FlightCardCopyWithImpl<_FlightCard>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _FlightCard&&(identical(other.id, id) || other.id == id)&&(identical(other.tripId, tripId) || other.tripId == tripId)&&(identical(other.userId, userId) || other.userId == userId)&&(identical(other.cardType, cardType) || other.cardType == cardType)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.schemaVersion, schemaVersion) || other.schemaVersion == schemaVersion)&&(identical(other.isDeleted, isDeleted) || other.isDeleted == isDeleted)&&(identical(other.direction, direction) || other.direction == direction)&&(identical(other.airline, airline) || other.airline == airline)&&(identical(other.flightNumber, flightNumber) || other.flightNumber == flightNumber)&&(identical(other.confirmationCode, confirmationCode) || other.confirmationCode == confirmationCode)&&(identical(other.departureAirport, departureAirport) || other.departureAirport == departureAirport)&&(identical(other.terminal, terminal) || other.terminal == terminal)&&(identical(other.gate, gate) || other.gate == gate)&&(identical(other.scheduledDeparture, scheduledDeparture) || other.scheduledDeparture == scheduledDeparture)&&(identical(other.arrivalAirport, arrivalAirport) || other.arrivalAirport == arrivalAirport)&&(identical(other.scheduledArrival, scheduledArrival) || other.scheduledArrival == scheduledArrival)&&(identical(other.seat, seat) || other.seat == seat)&&(identical(other.boardingGroup, boardingGroup) || other.boardingGroup == boardingGroup)&&(identical(other.hasCheckedBag, hasCheckedBag) || other.hasCheckedBag == hasCheckedBag)&&const DeepCollectionEquality().equals(other._passengerNames, _passengerNames));
}


@override
int get hashCode => Object.hashAll([runtimeType,id,tripId,userId,cardType,createdAt,updatedAt,schemaVersion,isDeleted,direction,airline,flightNumber,confirmationCode,departureAirport,terminal,gate,scheduledDeparture,arrivalAirport,scheduledArrival,seat,boardingGroup,hasCheckedBag,const DeepCollectionEquality().hash(_passengerNames)]);

@override
String toString() {
  return 'FlightCard(id: $id, tripId: $tripId, userId: $userId, cardType: $cardType, createdAt: $createdAt, updatedAt: $updatedAt, schemaVersion: $schemaVersion, isDeleted: $isDeleted, direction: $direction, airline: $airline, flightNumber: $flightNumber, confirmationCode: $confirmationCode, departureAirport: $departureAirport, terminal: $terminal, gate: $gate, scheduledDeparture: $scheduledDeparture, arrivalAirport: $arrivalAirport, scheduledArrival: $scheduledArrival, seat: $seat, boardingGroup: $boardingGroup, hasCheckedBag: $hasCheckedBag, passengerNames: $passengerNames)';
}


}

/// @nodoc
abstract mixin class _$FlightCardCopyWith<$Res> implements $FlightCardCopyWith<$Res> {
  factory _$FlightCardCopyWith(_FlightCard value, $Res Function(_FlightCard) _then) = __$FlightCardCopyWithImpl;
@override @useResult
$Res call({
 String id, String tripId, String userId, String cardType, DateTime createdAt, DateTime updatedAt, int schemaVersion, bool isDeleted, String? direction, String? airline, String? flightNumber, String? confirmationCode, String? departureAirport, String? terminal, String? gate, TimeTriplet? scheduledDeparture, String? arrivalAirport, TimeTriplet? scheduledArrival, String? seat, String? boardingGroup, bool? hasCheckedBag, List<String>? passengerNames
});


@override $TimeTripletCopyWith<$Res>? get scheduledDeparture;@override $TimeTripletCopyWith<$Res>? get scheduledArrival;

}
/// @nodoc
class __$FlightCardCopyWithImpl<$Res>
    implements _$FlightCardCopyWith<$Res> {
  __$FlightCardCopyWithImpl(this._self, this._then);

  final _FlightCard _self;
  final $Res Function(_FlightCard) _then;

/// Create a copy of FlightCard
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? tripId = null,Object? userId = null,Object? cardType = null,Object? createdAt = null,Object? updatedAt = null,Object? schemaVersion = null,Object? isDeleted = null,Object? direction = freezed,Object? airline = freezed,Object? flightNumber = freezed,Object? confirmationCode = freezed,Object? departureAirport = freezed,Object? terminal = freezed,Object? gate = freezed,Object? scheduledDeparture = freezed,Object? arrivalAirport = freezed,Object? scheduledArrival = freezed,Object? seat = freezed,Object? boardingGroup = freezed,Object? hasCheckedBag = freezed,Object? passengerNames = freezed,}) {
  return _then(_FlightCard(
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

/// Create a copy of FlightCard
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
}/// Create a copy of FlightCard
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
mixin _$ParkingCard {

 String get id; String get tripId; String get userId; String get cardType; DateTime get createdAt; DateTime get updatedAt; int get schemaVersion; bool get isDeleted; String? get lotName; String? get address; String? get spotNumber; String? get landmark; TimeTriplet? get entryTime; TimeTriplet? get exitTime; double? get dailyRate; bool? get hasShuttle; String? get shuttleFrequency; bool? get needsPhoneReservation; String? get shuttlePhone;
/// Create a copy of ParkingCard
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ParkingCardCopyWith<ParkingCard> get copyWith => _$ParkingCardCopyWithImpl<ParkingCard>(this as ParkingCard, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ParkingCard&&(identical(other.id, id) || other.id == id)&&(identical(other.tripId, tripId) || other.tripId == tripId)&&(identical(other.userId, userId) || other.userId == userId)&&(identical(other.cardType, cardType) || other.cardType == cardType)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.schemaVersion, schemaVersion) || other.schemaVersion == schemaVersion)&&(identical(other.isDeleted, isDeleted) || other.isDeleted == isDeleted)&&(identical(other.lotName, lotName) || other.lotName == lotName)&&(identical(other.address, address) || other.address == address)&&(identical(other.spotNumber, spotNumber) || other.spotNumber == spotNumber)&&(identical(other.landmark, landmark) || other.landmark == landmark)&&(identical(other.entryTime, entryTime) || other.entryTime == entryTime)&&(identical(other.exitTime, exitTime) || other.exitTime == exitTime)&&(identical(other.dailyRate, dailyRate) || other.dailyRate == dailyRate)&&(identical(other.hasShuttle, hasShuttle) || other.hasShuttle == hasShuttle)&&(identical(other.shuttleFrequency, shuttleFrequency) || other.shuttleFrequency == shuttleFrequency)&&(identical(other.needsPhoneReservation, needsPhoneReservation) || other.needsPhoneReservation == needsPhoneReservation)&&(identical(other.shuttlePhone, shuttlePhone) || other.shuttlePhone == shuttlePhone));
}


@override
int get hashCode => Object.hashAll([runtimeType,id,tripId,userId,cardType,createdAt,updatedAt,schemaVersion,isDeleted,lotName,address,spotNumber,landmark,entryTime,exitTime,dailyRate,hasShuttle,shuttleFrequency,needsPhoneReservation,shuttlePhone]);

@override
String toString() {
  return 'ParkingCard(id: $id, tripId: $tripId, userId: $userId, cardType: $cardType, createdAt: $createdAt, updatedAt: $updatedAt, schemaVersion: $schemaVersion, isDeleted: $isDeleted, lotName: $lotName, address: $address, spotNumber: $spotNumber, landmark: $landmark, entryTime: $entryTime, exitTime: $exitTime, dailyRate: $dailyRate, hasShuttle: $hasShuttle, shuttleFrequency: $shuttleFrequency, needsPhoneReservation: $needsPhoneReservation, shuttlePhone: $shuttlePhone)';
}


}

/// @nodoc
abstract mixin class $ParkingCardCopyWith<$Res>  {
  factory $ParkingCardCopyWith(ParkingCard value, $Res Function(ParkingCard) _then) = _$ParkingCardCopyWithImpl;
@useResult
$Res call({
 String id, String tripId, String userId, String cardType, DateTime createdAt, DateTime updatedAt, int schemaVersion, bool isDeleted, String? lotName, String? address, String? spotNumber, String? landmark, TimeTriplet? entryTime, TimeTriplet? exitTime, double? dailyRate, bool? hasShuttle, String? shuttleFrequency, bool? needsPhoneReservation, String? shuttlePhone
});


$TimeTripletCopyWith<$Res>? get entryTime;$TimeTripletCopyWith<$Res>? get exitTime;

}
/// @nodoc
class _$ParkingCardCopyWithImpl<$Res>
    implements $ParkingCardCopyWith<$Res> {
  _$ParkingCardCopyWithImpl(this._self, this._then);

  final ParkingCard _self;
  final $Res Function(ParkingCard) _then;

/// Create a copy of ParkingCard
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? tripId = null,Object? userId = null,Object? cardType = null,Object? createdAt = null,Object? updatedAt = null,Object? schemaVersion = null,Object? isDeleted = null,Object? lotName = freezed,Object? address = freezed,Object? spotNumber = freezed,Object? landmark = freezed,Object? entryTime = freezed,Object? exitTime = freezed,Object? dailyRate = freezed,Object? hasShuttle = freezed,Object? shuttleFrequency = freezed,Object? needsPhoneReservation = freezed,Object? shuttlePhone = freezed,}) {
  return _then(ParkingCard(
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
/// Create a copy of ParkingCard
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
}/// Create a copy of ParkingCard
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


/// Adds pattern-matching-related methods to [ParkingCard].
extension ParkingCardPatterns on ParkingCard {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ParkingCard value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ParkingCard() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ParkingCard value)  $default,){
final _that = this;
switch (_that) {
case _ParkingCard():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ParkingCard value)?  $default,){
final _that = this;
switch (_that) {
case _ParkingCard() when $default != null:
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
case _ParkingCard() when $default != null:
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
case _ParkingCard():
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
case _ParkingCard() when $default != null:
return $default(_that.id,_that.tripId,_that.userId,_that.cardType,_that.createdAt,_that.updatedAt,_that.schemaVersion,_that.isDeleted,_that.lotName,_that.address,_that.spotNumber,_that.landmark,_that.entryTime,_that.exitTime,_that.dailyRate,_that.hasShuttle,_that.shuttleFrequency,_that.needsPhoneReservation,_that.shuttlePhone);case _:
  return null;

}
}

}

/// @nodoc


class _ParkingCard implements ParkingCard {
  const _ParkingCard({required this.id, required this.tripId, required this.userId, required this.cardType, required this.createdAt, required this.updatedAt, required this.schemaVersion, required this.isDeleted, this.lotName, this.address, this.spotNumber, this.landmark, this.entryTime, this.exitTime, this.dailyRate, this.hasShuttle, this.shuttleFrequency, this.needsPhoneReservation, this.shuttlePhone});
  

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

/// Create a copy of ParkingCard
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ParkingCardCopyWith<_ParkingCard> get copyWith => __$ParkingCardCopyWithImpl<_ParkingCard>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ParkingCard&&(identical(other.id, id) || other.id == id)&&(identical(other.tripId, tripId) || other.tripId == tripId)&&(identical(other.userId, userId) || other.userId == userId)&&(identical(other.cardType, cardType) || other.cardType == cardType)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.schemaVersion, schemaVersion) || other.schemaVersion == schemaVersion)&&(identical(other.isDeleted, isDeleted) || other.isDeleted == isDeleted)&&(identical(other.lotName, lotName) || other.lotName == lotName)&&(identical(other.address, address) || other.address == address)&&(identical(other.spotNumber, spotNumber) || other.spotNumber == spotNumber)&&(identical(other.landmark, landmark) || other.landmark == landmark)&&(identical(other.entryTime, entryTime) || other.entryTime == entryTime)&&(identical(other.exitTime, exitTime) || other.exitTime == exitTime)&&(identical(other.dailyRate, dailyRate) || other.dailyRate == dailyRate)&&(identical(other.hasShuttle, hasShuttle) || other.hasShuttle == hasShuttle)&&(identical(other.shuttleFrequency, shuttleFrequency) || other.shuttleFrequency == shuttleFrequency)&&(identical(other.needsPhoneReservation, needsPhoneReservation) || other.needsPhoneReservation == needsPhoneReservation)&&(identical(other.shuttlePhone, shuttlePhone) || other.shuttlePhone == shuttlePhone));
}


@override
int get hashCode => Object.hashAll([runtimeType,id,tripId,userId,cardType,createdAt,updatedAt,schemaVersion,isDeleted,lotName,address,spotNumber,landmark,entryTime,exitTime,dailyRate,hasShuttle,shuttleFrequency,needsPhoneReservation,shuttlePhone]);

@override
String toString() {
  return 'ParkingCard(id: $id, tripId: $tripId, userId: $userId, cardType: $cardType, createdAt: $createdAt, updatedAt: $updatedAt, schemaVersion: $schemaVersion, isDeleted: $isDeleted, lotName: $lotName, address: $address, spotNumber: $spotNumber, landmark: $landmark, entryTime: $entryTime, exitTime: $exitTime, dailyRate: $dailyRate, hasShuttle: $hasShuttle, shuttleFrequency: $shuttleFrequency, needsPhoneReservation: $needsPhoneReservation, shuttlePhone: $shuttlePhone)';
}


}

/// @nodoc
abstract mixin class _$ParkingCardCopyWith<$Res> implements $ParkingCardCopyWith<$Res> {
  factory _$ParkingCardCopyWith(_ParkingCard value, $Res Function(_ParkingCard) _then) = __$ParkingCardCopyWithImpl;
@override @useResult
$Res call({
 String id, String tripId, String userId, String cardType, DateTime createdAt, DateTime updatedAt, int schemaVersion, bool isDeleted, String? lotName, String? address, String? spotNumber, String? landmark, TimeTriplet? entryTime, TimeTriplet? exitTime, double? dailyRate, bool? hasShuttle, String? shuttleFrequency, bool? needsPhoneReservation, String? shuttlePhone
});


@override $TimeTripletCopyWith<$Res>? get entryTime;@override $TimeTripletCopyWith<$Res>? get exitTime;

}
/// @nodoc
class __$ParkingCardCopyWithImpl<$Res>
    implements _$ParkingCardCopyWith<$Res> {
  __$ParkingCardCopyWithImpl(this._self, this._then);

  final _ParkingCard _self;
  final $Res Function(_ParkingCard) _then;

/// Create a copy of ParkingCard
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? tripId = null,Object? userId = null,Object? cardType = null,Object? createdAt = null,Object? updatedAt = null,Object? schemaVersion = null,Object? isDeleted = null,Object? lotName = freezed,Object? address = freezed,Object? spotNumber = freezed,Object? landmark = freezed,Object? entryTime = freezed,Object? exitTime = freezed,Object? dailyRate = freezed,Object? hasShuttle = freezed,Object? shuttleFrequency = freezed,Object? needsPhoneReservation = freezed,Object? shuttlePhone = freezed,}) {
  return _then(_ParkingCard(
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

/// Create a copy of ParkingCard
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
}/// Create a copy of ParkingCard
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
mixin _$CarRentalCard {

 String get id; String get tripId; String get userId; String get cardType; DateTime get createdAt; DateTime get updatedAt; int get schemaVersion; bool get isDeleted; String? get company; String? get confirmationCode; TimeTriplet? get pickupTime; String? get pickupAddress; TimeTriplet? get returnTime; String? get returnAddress; String? get carType; bool? get isAirportLocation; String? get phone;
/// Create a copy of CarRentalCard
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CarRentalCardCopyWith<CarRentalCard> get copyWith => _$CarRentalCardCopyWithImpl<CarRentalCard>(this as CarRentalCard, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CarRentalCard&&(identical(other.id, id) || other.id == id)&&(identical(other.tripId, tripId) || other.tripId == tripId)&&(identical(other.userId, userId) || other.userId == userId)&&(identical(other.cardType, cardType) || other.cardType == cardType)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.schemaVersion, schemaVersion) || other.schemaVersion == schemaVersion)&&(identical(other.isDeleted, isDeleted) || other.isDeleted == isDeleted)&&(identical(other.company, company) || other.company == company)&&(identical(other.confirmationCode, confirmationCode) || other.confirmationCode == confirmationCode)&&(identical(other.pickupTime, pickupTime) || other.pickupTime == pickupTime)&&(identical(other.pickupAddress, pickupAddress) || other.pickupAddress == pickupAddress)&&(identical(other.returnTime, returnTime) || other.returnTime == returnTime)&&(identical(other.returnAddress, returnAddress) || other.returnAddress == returnAddress)&&(identical(other.carType, carType) || other.carType == carType)&&(identical(other.isAirportLocation, isAirportLocation) || other.isAirportLocation == isAirportLocation)&&(identical(other.phone, phone) || other.phone == phone));
}


@override
int get hashCode => Object.hash(runtimeType,id,tripId,userId,cardType,createdAt,updatedAt,schemaVersion,isDeleted,company,confirmationCode,pickupTime,pickupAddress,returnTime,returnAddress,carType,isAirportLocation,phone);

@override
String toString() {
  return 'CarRentalCard(id: $id, tripId: $tripId, userId: $userId, cardType: $cardType, createdAt: $createdAt, updatedAt: $updatedAt, schemaVersion: $schemaVersion, isDeleted: $isDeleted, company: $company, confirmationCode: $confirmationCode, pickupTime: $pickupTime, pickupAddress: $pickupAddress, returnTime: $returnTime, returnAddress: $returnAddress, carType: $carType, isAirportLocation: $isAirportLocation, phone: $phone)';
}


}

/// @nodoc
abstract mixin class $CarRentalCardCopyWith<$Res>  {
  factory $CarRentalCardCopyWith(CarRentalCard value, $Res Function(CarRentalCard) _then) = _$CarRentalCardCopyWithImpl;
@useResult
$Res call({
 String id, String tripId, String userId, String cardType, DateTime createdAt, DateTime updatedAt, int schemaVersion, bool isDeleted, String? company, String? confirmationCode, TimeTriplet? pickupTime, String? pickupAddress, TimeTriplet? returnTime, String? returnAddress, String? carType, bool? isAirportLocation, String? phone
});


$TimeTripletCopyWith<$Res>? get pickupTime;$TimeTripletCopyWith<$Res>? get returnTime;

}
/// @nodoc
class _$CarRentalCardCopyWithImpl<$Res>
    implements $CarRentalCardCopyWith<$Res> {
  _$CarRentalCardCopyWithImpl(this._self, this._then);

  final CarRentalCard _self;
  final $Res Function(CarRentalCard) _then;

/// Create a copy of CarRentalCard
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? tripId = null,Object? userId = null,Object? cardType = null,Object? createdAt = null,Object? updatedAt = null,Object? schemaVersion = null,Object? isDeleted = null,Object? company = freezed,Object? confirmationCode = freezed,Object? pickupTime = freezed,Object? pickupAddress = freezed,Object? returnTime = freezed,Object? returnAddress = freezed,Object? carType = freezed,Object? isAirportLocation = freezed,Object? phone = freezed,}) {
  return _then(CarRentalCard(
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
/// Create a copy of CarRentalCard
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
}/// Create a copy of CarRentalCard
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


/// Adds pattern-matching-related methods to [CarRentalCard].
extension CarRentalCardPatterns on CarRentalCard {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CarRentalCard value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CarRentalCard() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CarRentalCard value)  $default,){
final _that = this;
switch (_that) {
case _CarRentalCard():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CarRentalCard value)?  $default,){
final _that = this;
switch (_that) {
case _CarRentalCard() when $default != null:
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
case _CarRentalCard() when $default != null:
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
case _CarRentalCard():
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
case _CarRentalCard() when $default != null:
return $default(_that.id,_that.tripId,_that.userId,_that.cardType,_that.createdAt,_that.updatedAt,_that.schemaVersion,_that.isDeleted,_that.company,_that.confirmationCode,_that.pickupTime,_that.pickupAddress,_that.returnTime,_that.returnAddress,_that.carType,_that.isAirportLocation,_that.phone);case _:
  return null;

}
}

}

/// @nodoc


class _CarRentalCard implements CarRentalCard {
  const _CarRentalCard({required this.id, required this.tripId, required this.userId, required this.cardType, required this.createdAt, required this.updatedAt, required this.schemaVersion, required this.isDeleted, this.company, this.confirmationCode, this.pickupTime, this.pickupAddress, this.returnTime, this.returnAddress, this.carType, this.isAirportLocation, this.phone});
  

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

/// Create a copy of CarRentalCard
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CarRentalCardCopyWith<_CarRentalCard> get copyWith => __$CarRentalCardCopyWithImpl<_CarRentalCard>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CarRentalCard&&(identical(other.id, id) || other.id == id)&&(identical(other.tripId, tripId) || other.tripId == tripId)&&(identical(other.userId, userId) || other.userId == userId)&&(identical(other.cardType, cardType) || other.cardType == cardType)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.schemaVersion, schemaVersion) || other.schemaVersion == schemaVersion)&&(identical(other.isDeleted, isDeleted) || other.isDeleted == isDeleted)&&(identical(other.company, company) || other.company == company)&&(identical(other.confirmationCode, confirmationCode) || other.confirmationCode == confirmationCode)&&(identical(other.pickupTime, pickupTime) || other.pickupTime == pickupTime)&&(identical(other.pickupAddress, pickupAddress) || other.pickupAddress == pickupAddress)&&(identical(other.returnTime, returnTime) || other.returnTime == returnTime)&&(identical(other.returnAddress, returnAddress) || other.returnAddress == returnAddress)&&(identical(other.carType, carType) || other.carType == carType)&&(identical(other.isAirportLocation, isAirportLocation) || other.isAirportLocation == isAirportLocation)&&(identical(other.phone, phone) || other.phone == phone));
}


@override
int get hashCode => Object.hash(runtimeType,id,tripId,userId,cardType,createdAt,updatedAt,schemaVersion,isDeleted,company,confirmationCode,pickupTime,pickupAddress,returnTime,returnAddress,carType,isAirportLocation,phone);

@override
String toString() {
  return 'CarRentalCard(id: $id, tripId: $tripId, userId: $userId, cardType: $cardType, createdAt: $createdAt, updatedAt: $updatedAt, schemaVersion: $schemaVersion, isDeleted: $isDeleted, company: $company, confirmationCode: $confirmationCode, pickupTime: $pickupTime, pickupAddress: $pickupAddress, returnTime: $returnTime, returnAddress: $returnAddress, carType: $carType, isAirportLocation: $isAirportLocation, phone: $phone)';
}


}

/// @nodoc
abstract mixin class _$CarRentalCardCopyWith<$Res> implements $CarRentalCardCopyWith<$Res> {
  factory _$CarRentalCardCopyWith(_CarRentalCard value, $Res Function(_CarRentalCard) _then) = __$CarRentalCardCopyWithImpl;
@override @useResult
$Res call({
 String id, String tripId, String userId, String cardType, DateTime createdAt, DateTime updatedAt, int schemaVersion, bool isDeleted, String? company, String? confirmationCode, TimeTriplet? pickupTime, String? pickupAddress, TimeTriplet? returnTime, String? returnAddress, String? carType, bool? isAirportLocation, String? phone
});


@override $TimeTripletCopyWith<$Res>? get pickupTime;@override $TimeTripletCopyWith<$Res>? get returnTime;

}
/// @nodoc
class __$CarRentalCardCopyWithImpl<$Res>
    implements _$CarRentalCardCopyWith<$Res> {
  __$CarRentalCardCopyWithImpl(this._self, this._then);

  final _CarRentalCard _self;
  final $Res Function(_CarRentalCard) _then;

/// Create a copy of CarRentalCard
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? tripId = null,Object? userId = null,Object? cardType = null,Object? createdAt = null,Object? updatedAt = null,Object? schemaVersion = null,Object? isDeleted = null,Object? company = freezed,Object? confirmationCode = freezed,Object? pickupTime = freezed,Object? pickupAddress = freezed,Object? returnTime = freezed,Object? returnAddress = freezed,Object? carType = freezed,Object? isAirportLocation = freezed,Object? phone = freezed,}) {
  return _then(_CarRentalCard(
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

/// Create a copy of CarRentalCard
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
}/// Create a copy of CarRentalCard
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
mixin _$HotelCard {

 String get id; String get tripId; String get userId; String get cardType; DateTime get createdAt; DateTime get updatedAt; int get schemaVersion; bool get isDeleted; String? get hotelName; String? get address; TimeTriplet? get checkInTime; TimeTriplet? get checkOutTime; String? get phone; String? get confirmationCode; bool? get includesBreakfast; bool? get includesParking;
/// Create a copy of HotelCard
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$HotelCardCopyWith<HotelCard> get copyWith => _$HotelCardCopyWithImpl<HotelCard>(this as HotelCard, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is HotelCard&&(identical(other.id, id) || other.id == id)&&(identical(other.tripId, tripId) || other.tripId == tripId)&&(identical(other.userId, userId) || other.userId == userId)&&(identical(other.cardType, cardType) || other.cardType == cardType)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.schemaVersion, schemaVersion) || other.schemaVersion == schemaVersion)&&(identical(other.isDeleted, isDeleted) || other.isDeleted == isDeleted)&&(identical(other.hotelName, hotelName) || other.hotelName == hotelName)&&(identical(other.address, address) || other.address == address)&&(identical(other.checkInTime, checkInTime) || other.checkInTime == checkInTime)&&(identical(other.checkOutTime, checkOutTime) || other.checkOutTime == checkOutTime)&&(identical(other.phone, phone) || other.phone == phone)&&(identical(other.confirmationCode, confirmationCode) || other.confirmationCode == confirmationCode)&&(identical(other.includesBreakfast, includesBreakfast) || other.includesBreakfast == includesBreakfast)&&(identical(other.includesParking, includesParking) || other.includesParking == includesParking));
}


@override
int get hashCode => Object.hash(runtimeType,id,tripId,userId,cardType,createdAt,updatedAt,schemaVersion,isDeleted,hotelName,address,checkInTime,checkOutTime,phone,confirmationCode,includesBreakfast,includesParking);

@override
String toString() {
  return 'HotelCard(id: $id, tripId: $tripId, userId: $userId, cardType: $cardType, createdAt: $createdAt, updatedAt: $updatedAt, schemaVersion: $schemaVersion, isDeleted: $isDeleted, hotelName: $hotelName, address: $address, checkInTime: $checkInTime, checkOutTime: $checkOutTime, phone: $phone, confirmationCode: $confirmationCode, includesBreakfast: $includesBreakfast, includesParking: $includesParking)';
}


}

/// @nodoc
abstract mixin class $HotelCardCopyWith<$Res>  {
  factory $HotelCardCopyWith(HotelCard value, $Res Function(HotelCard) _then) = _$HotelCardCopyWithImpl;
@useResult
$Res call({
 String id, String tripId, String userId, String cardType, DateTime createdAt, DateTime updatedAt, int schemaVersion, bool isDeleted, String? hotelName, String? address, TimeTriplet? checkInTime, TimeTriplet? checkOutTime, String? phone, String? confirmationCode, bool? includesBreakfast, bool? includesParking
});


$TimeTripletCopyWith<$Res>? get checkInTime;$TimeTripletCopyWith<$Res>? get checkOutTime;

}
/// @nodoc
class _$HotelCardCopyWithImpl<$Res>
    implements $HotelCardCopyWith<$Res> {
  _$HotelCardCopyWithImpl(this._self, this._then);

  final HotelCard _self;
  final $Res Function(HotelCard) _then;

/// Create a copy of HotelCard
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? tripId = null,Object? userId = null,Object? cardType = null,Object? createdAt = null,Object? updatedAt = null,Object? schemaVersion = null,Object? isDeleted = null,Object? hotelName = freezed,Object? address = freezed,Object? checkInTime = freezed,Object? checkOutTime = freezed,Object? phone = freezed,Object? confirmationCode = freezed,Object? includesBreakfast = freezed,Object? includesParking = freezed,}) {
  return _then(HotelCard(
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
/// Create a copy of HotelCard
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
}/// Create a copy of HotelCard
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


/// Adds pattern-matching-related methods to [HotelCard].
extension HotelCardPatterns on HotelCard {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _HotelCard value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _HotelCard() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _HotelCard value)  $default,){
final _that = this;
switch (_that) {
case _HotelCard():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _HotelCard value)?  $default,){
final _that = this;
switch (_that) {
case _HotelCard() when $default != null:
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
case _HotelCard() when $default != null:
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
case _HotelCard():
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
case _HotelCard() when $default != null:
return $default(_that.id,_that.tripId,_that.userId,_that.cardType,_that.createdAt,_that.updatedAt,_that.schemaVersion,_that.isDeleted,_that.hotelName,_that.address,_that.checkInTime,_that.checkOutTime,_that.phone,_that.confirmationCode,_that.includesBreakfast,_that.includesParking);case _:
  return null;

}
}

}

/// @nodoc


class _HotelCard implements HotelCard {
  const _HotelCard({required this.id, required this.tripId, required this.userId, required this.cardType, required this.createdAt, required this.updatedAt, required this.schemaVersion, required this.isDeleted, this.hotelName, this.address, this.checkInTime, this.checkOutTime, this.phone, this.confirmationCode, this.includesBreakfast, this.includesParking});
  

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

/// Create a copy of HotelCard
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$HotelCardCopyWith<_HotelCard> get copyWith => __$HotelCardCopyWithImpl<_HotelCard>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _HotelCard&&(identical(other.id, id) || other.id == id)&&(identical(other.tripId, tripId) || other.tripId == tripId)&&(identical(other.userId, userId) || other.userId == userId)&&(identical(other.cardType, cardType) || other.cardType == cardType)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.schemaVersion, schemaVersion) || other.schemaVersion == schemaVersion)&&(identical(other.isDeleted, isDeleted) || other.isDeleted == isDeleted)&&(identical(other.hotelName, hotelName) || other.hotelName == hotelName)&&(identical(other.address, address) || other.address == address)&&(identical(other.checkInTime, checkInTime) || other.checkInTime == checkInTime)&&(identical(other.checkOutTime, checkOutTime) || other.checkOutTime == checkOutTime)&&(identical(other.phone, phone) || other.phone == phone)&&(identical(other.confirmationCode, confirmationCode) || other.confirmationCode == confirmationCode)&&(identical(other.includesBreakfast, includesBreakfast) || other.includesBreakfast == includesBreakfast)&&(identical(other.includesParking, includesParking) || other.includesParking == includesParking));
}


@override
int get hashCode => Object.hash(runtimeType,id,tripId,userId,cardType,createdAt,updatedAt,schemaVersion,isDeleted,hotelName,address,checkInTime,checkOutTime,phone,confirmationCode,includesBreakfast,includesParking);

@override
String toString() {
  return 'HotelCard(id: $id, tripId: $tripId, userId: $userId, cardType: $cardType, createdAt: $createdAt, updatedAt: $updatedAt, schemaVersion: $schemaVersion, isDeleted: $isDeleted, hotelName: $hotelName, address: $address, checkInTime: $checkInTime, checkOutTime: $checkOutTime, phone: $phone, confirmationCode: $confirmationCode, includesBreakfast: $includesBreakfast, includesParking: $includesParking)';
}


}

/// @nodoc
abstract mixin class _$HotelCardCopyWith<$Res> implements $HotelCardCopyWith<$Res> {
  factory _$HotelCardCopyWith(_HotelCard value, $Res Function(_HotelCard) _then) = __$HotelCardCopyWithImpl;
@override @useResult
$Res call({
 String id, String tripId, String userId, String cardType, DateTime createdAt, DateTime updatedAt, int schemaVersion, bool isDeleted, String? hotelName, String? address, TimeTriplet? checkInTime, TimeTriplet? checkOutTime, String? phone, String? confirmationCode, bool? includesBreakfast, bool? includesParking
});


@override $TimeTripletCopyWith<$Res>? get checkInTime;@override $TimeTripletCopyWith<$Res>? get checkOutTime;

}
/// @nodoc
class __$HotelCardCopyWithImpl<$Res>
    implements _$HotelCardCopyWith<$Res> {
  __$HotelCardCopyWithImpl(this._self, this._then);

  final _HotelCard _self;
  final $Res Function(_HotelCard) _then;

/// Create a copy of HotelCard
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? tripId = null,Object? userId = null,Object? cardType = null,Object? createdAt = null,Object? updatedAt = null,Object? schemaVersion = null,Object? isDeleted = null,Object? hotelName = freezed,Object? address = freezed,Object? checkInTime = freezed,Object? checkOutTime = freezed,Object? phone = freezed,Object? confirmationCode = freezed,Object? includesBreakfast = freezed,Object? includesParking = freezed,}) {
  return _then(_HotelCard(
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

/// Create a copy of HotelCard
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
}/// Create a copy of HotelCard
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
mixin _$SpotCard {

 String get id; String get tripId; String get userId; String get cardType; DateTime get createdAt; DateTime get updatedAt; int get schemaVersion; bool get isDeleted; String? get spotName; String? get address; String? get category; String? get notes; bool? get hasVisited;
/// Create a copy of SpotCard
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SpotCardCopyWith<SpotCard> get copyWith => _$SpotCardCopyWithImpl<SpotCard>(this as SpotCard, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SpotCard&&(identical(other.id, id) || other.id == id)&&(identical(other.tripId, tripId) || other.tripId == tripId)&&(identical(other.userId, userId) || other.userId == userId)&&(identical(other.cardType, cardType) || other.cardType == cardType)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.schemaVersion, schemaVersion) || other.schemaVersion == schemaVersion)&&(identical(other.isDeleted, isDeleted) || other.isDeleted == isDeleted)&&(identical(other.spotName, spotName) || other.spotName == spotName)&&(identical(other.address, address) || other.address == address)&&(identical(other.category, category) || other.category == category)&&(identical(other.notes, notes) || other.notes == notes)&&(identical(other.hasVisited, hasVisited) || other.hasVisited == hasVisited));
}


@override
int get hashCode => Object.hash(runtimeType,id,tripId,userId,cardType,createdAt,updatedAt,schemaVersion,isDeleted,spotName,address,category,notes,hasVisited);

@override
String toString() {
  return 'SpotCard(id: $id, tripId: $tripId, userId: $userId, cardType: $cardType, createdAt: $createdAt, updatedAt: $updatedAt, schemaVersion: $schemaVersion, isDeleted: $isDeleted, spotName: $spotName, address: $address, category: $category, notes: $notes, hasVisited: $hasVisited)';
}


}

/// @nodoc
abstract mixin class $SpotCardCopyWith<$Res>  {
  factory $SpotCardCopyWith(SpotCard value, $Res Function(SpotCard) _then) = _$SpotCardCopyWithImpl;
@useResult
$Res call({
 String id, String tripId, String userId, String cardType, DateTime createdAt, DateTime updatedAt, int schemaVersion, bool isDeleted, String? spotName, String? address, String? category, String? notes, bool? hasVisited
});




}
/// @nodoc
class _$SpotCardCopyWithImpl<$Res>
    implements $SpotCardCopyWith<$Res> {
  _$SpotCardCopyWithImpl(this._self, this._then);

  final SpotCard _self;
  final $Res Function(SpotCard) _then;

/// Create a copy of SpotCard
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? tripId = null,Object? userId = null,Object? cardType = null,Object? createdAt = null,Object? updatedAt = null,Object? schemaVersion = null,Object? isDeleted = null,Object? spotName = freezed,Object? address = freezed,Object? category = freezed,Object? notes = freezed,Object? hasVisited = freezed,}) {
  return _then(SpotCard(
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


/// Adds pattern-matching-related methods to [SpotCard].
extension SpotCardPatterns on SpotCard {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SpotCard value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SpotCard() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SpotCard value)  $default,){
final _that = this;
switch (_that) {
case _SpotCard():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SpotCard value)?  $default,){
final _that = this;
switch (_that) {
case _SpotCard() when $default != null:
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
case _SpotCard() when $default != null:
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
case _SpotCard():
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
case _SpotCard() when $default != null:
return $default(_that.id,_that.tripId,_that.userId,_that.cardType,_that.createdAt,_that.updatedAt,_that.schemaVersion,_that.isDeleted,_that.spotName,_that.address,_that.category,_that.notes,_that.hasVisited);case _:
  return null;

}
}

}

/// @nodoc


class _SpotCard implements SpotCard {
  const _SpotCard({required this.id, required this.tripId, required this.userId, required this.cardType, required this.createdAt, required this.updatedAt, required this.schemaVersion, required this.isDeleted, this.spotName, this.address, this.category, this.notes, this.hasVisited});
  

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

/// Create a copy of SpotCard
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SpotCardCopyWith<_SpotCard> get copyWith => __$SpotCardCopyWithImpl<_SpotCard>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SpotCard&&(identical(other.id, id) || other.id == id)&&(identical(other.tripId, tripId) || other.tripId == tripId)&&(identical(other.userId, userId) || other.userId == userId)&&(identical(other.cardType, cardType) || other.cardType == cardType)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.schemaVersion, schemaVersion) || other.schemaVersion == schemaVersion)&&(identical(other.isDeleted, isDeleted) || other.isDeleted == isDeleted)&&(identical(other.spotName, spotName) || other.spotName == spotName)&&(identical(other.address, address) || other.address == address)&&(identical(other.category, category) || other.category == category)&&(identical(other.notes, notes) || other.notes == notes)&&(identical(other.hasVisited, hasVisited) || other.hasVisited == hasVisited));
}


@override
int get hashCode => Object.hash(runtimeType,id,tripId,userId,cardType,createdAt,updatedAt,schemaVersion,isDeleted,spotName,address,category,notes,hasVisited);

@override
String toString() {
  return 'SpotCard(id: $id, tripId: $tripId, userId: $userId, cardType: $cardType, createdAt: $createdAt, updatedAt: $updatedAt, schemaVersion: $schemaVersion, isDeleted: $isDeleted, spotName: $spotName, address: $address, category: $category, notes: $notes, hasVisited: $hasVisited)';
}


}

/// @nodoc
abstract mixin class _$SpotCardCopyWith<$Res> implements $SpotCardCopyWith<$Res> {
  factory _$SpotCardCopyWith(_SpotCard value, $Res Function(_SpotCard) _then) = __$SpotCardCopyWithImpl;
@override @useResult
$Res call({
 String id, String tripId, String userId, String cardType, DateTime createdAt, DateTime updatedAt, int schemaVersion, bool isDeleted, String? spotName, String? address, String? category, String? notes, bool? hasVisited
});




}
/// @nodoc
class __$SpotCardCopyWithImpl<$Res>
    implements _$SpotCardCopyWith<$Res> {
  __$SpotCardCopyWithImpl(this._self, this._then);

  final _SpotCard _self;
  final $Res Function(_SpotCard) _then;

/// Create a copy of SpotCard
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? tripId = null,Object? userId = null,Object? cardType = null,Object? createdAt = null,Object? updatedAt = null,Object? schemaVersion = null,Object? isDeleted = null,Object? spotName = freezed,Object? address = freezed,Object? category = freezed,Object? notes = freezed,Object? hasVisited = freezed,}) {
  return _then(_SpotCard(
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

// dart format on
