// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'trip.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$Trip {

 String get tripId; String get userId; DateTime get createdAt; DateTime get updatedAt; bool get isDeleted; String? get name; String? get destination; TimeTriplet? get departureTime; TimeTriplet? get arrivalTime;/// null = never customized (the UI shows defaultChecklist()); [] = intentionally empty.
 List<ChecklistItem>? get checklist;
/// Create a copy of Trip
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TripCopyWith<Trip> get copyWith => _$TripCopyWithImpl<Trip>(this as Trip, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Trip&&(identical(other.tripId, tripId) || other.tripId == tripId)&&(identical(other.userId, userId) || other.userId == userId)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.isDeleted, isDeleted) || other.isDeleted == isDeleted)&&(identical(other.name, name) || other.name == name)&&(identical(other.destination, destination) || other.destination == destination)&&(identical(other.departureTime, departureTime) || other.departureTime == departureTime)&&(identical(other.arrivalTime, arrivalTime) || other.arrivalTime == arrivalTime)&&const DeepCollectionEquality().equals(other.checklist, checklist));
}


@override
int get hashCode => Object.hash(runtimeType,tripId,userId,createdAt,updatedAt,isDeleted,name,destination,departureTime,arrivalTime,const DeepCollectionEquality().hash(checklist));

@override
String toString() {
  return 'Trip(tripId: $tripId, userId: $userId, createdAt: $createdAt, updatedAt: $updatedAt, isDeleted: $isDeleted, name: $name, destination: $destination, departureTime: $departureTime, arrivalTime: $arrivalTime, checklist: $checklist)';
}


}

/// @nodoc
abstract mixin class $TripCopyWith<$Res>  {
  factory $TripCopyWith(Trip value, $Res Function(Trip) _then) = _$TripCopyWithImpl;
@useResult
$Res call({
 String tripId, String userId, DateTime createdAt, DateTime updatedAt, bool isDeleted, String? name, String? destination, TimeTriplet? departureTime, TimeTriplet? arrivalTime, List<ChecklistItem>? checklist
});


$TimeTripletCopyWith<$Res>? get departureTime;$TimeTripletCopyWith<$Res>? get arrivalTime;

}
/// @nodoc
class _$TripCopyWithImpl<$Res>
    implements $TripCopyWith<$Res> {
  _$TripCopyWithImpl(this._self, this._then);

  final Trip _self;
  final $Res Function(Trip) _then;

/// Create a copy of Trip
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? tripId = null,Object? userId = null,Object? createdAt = null,Object? updatedAt = null,Object? isDeleted = null,Object? name = freezed,Object? destination = freezed,Object? departureTime = freezed,Object? arrivalTime = freezed,Object? checklist = freezed,}) {
  return _then(Trip(
tripId: null == tripId ? _self.tripId : tripId // ignore: cast_nullable_to_non_nullable
as String,userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,isDeleted: null == isDeleted ? _self.isDeleted : isDeleted // ignore: cast_nullable_to_non_nullable
as bool,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,destination: freezed == destination ? _self.destination : destination // ignore: cast_nullable_to_non_nullable
as String?,departureTime: freezed == departureTime ? _self.departureTime : departureTime // ignore: cast_nullable_to_non_nullable
as TimeTriplet?,arrivalTime: freezed == arrivalTime ? _self.arrivalTime : arrivalTime // ignore: cast_nullable_to_non_nullable
as TimeTriplet?,checklist: freezed == checklist ? _self.checklist : checklist // ignore: cast_nullable_to_non_nullable
as List<ChecklistItem>?,
  ));
}
/// Create a copy of Trip
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TimeTripletCopyWith<$Res>? get departureTime {
    if (_self.departureTime == null) {
    return null;
  }

  return $TimeTripletCopyWith<$Res>(_self.departureTime!, (value) {
    return _then(_self.copyWith(departureTime: value));
  });
}/// Create a copy of Trip
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TimeTripletCopyWith<$Res>? get arrivalTime {
    if (_self.arrivalTime == null) {
    return null;
  }

  return $TimeTripletCopyWith<$Res>(_self.arrivalTime!, (value) {
    return _then(_self.copyWith(arrivalTime: value));
  });
}
}


/// Adds pattern-matching-related methods to [Trip].
extension TripPatterns on Trip {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Trip value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Trip() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Trip value)  $default,){
final _that = this;
switch (_that) {
case _Trip():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Trip value)?  $default,){
final _that = this;
switch (_that) {
case _Trip() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String tripId,  String userId,  DateTime createdAt,  DateTime updatedAt,  bool isDeleted,  String? name,  String? destination,  TimeTriplet? departureTime,  TimeTriplet? arrivalTime,  List<ChecklistItem>? checklist)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Trip() when $default != null:
return $default(_that.tripId,_that.userId,_that.createdAt,_that.updatedAt,_that.isDeleted,_that.name,_that.destination,_that.departureTime,_that.arrivalTime,_that.checklist);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String tripId,  String userId,  DateTime createdAt,  DateTime updatedAt,  bool isDeleted,  String? name,  String? destination,  TimeTriplet? departureTime,  TimeTriplet? arrivalTime,  List<ChecklistItem>? checklist)  $default,) {final _that = this;
switch (_that) {
case _Trip():
return $default(_that.tripId,_that.userId,_that.createdAt,_that.updatedAt,_that.isDeleted,_that.name,_that.destination,_that.departureTime,_that.arrivalTime,_that.checklist);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String tripId,  String userId,  DateTime createdAt,  DateTime updatedAt,  bool isDeleted,  String? name,  String? destination,  TimeTriplet? departureTime,  TimeTriplet? arrivalTime,  List<ChecklistItem>? checklist)?  $default,) {final _that = this;
switch (_that) {
case _Trip() when $default != null:
return $default(_that.tripId,_that.userId,_that.createdAt,_that.updatedAt,_that.isDeleted,_that.name,_that.destination,_that.departureTime,_that.arrivalTime,_that.checklist);case _:
  return null;

}
}

}

/// @nodoc


class _Trip implements Trip {
  const _Trip({required this.tripId, required this.userId, required this.createdAt, required this.updatedAt, required this.isDeleted, this.name, this.destination, this.departureTime, this.arrivalTime,  List<ChecklistItem>? checklist}): _checklist = checklist;
  

@override final  String tripId;
@override final  String userId;
@override final  DateTime createdAt;
@override final  DateTime updatedAt;
@override final  bool isDeleted;
@override final  String? name;
@override final  String? destination;
@override final  TimeTriplet? departureTime;
@override final  TimeTriplet? arrivalTime;
/// null = never customized (the UI shows defaultChecklist()); [] = intentionally empty.
 final  List<ChecklistItem>? _checklist;
/// null = never customized (the UI shows defaultChecklist()); [] = intentionally empty.
@override List<ChecklistItem>? get checklist {
  final value = _checklist;
  if (value == null) return null;
  if (_checklist is EqualUnmodifiableListView) return _checklist;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}


/// Create a copy of Trip
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TripCopyWith<_Trip> get copyWith => __$TripCopyWithImpl<_Trip>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Trip&&(identical(other.tripId, tripId) || other.tripId == tripId)&&(identical(other.userId, userId) || other.userId == userId)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.isDeleted, isDeleted) || other.isDeleted == isDeleted)&&(identical(other.name, name) || other.name == name)&&(identical(other.destination, destination) || other.destination == destination)&&(identical(other.departureTime, departureTime) || other.departureTime == departureTime)&&(identical(other.arrivalTime, arrivalTime) || other.arrivalTime == arrivalTime)&&const DeepCollectionEquality().equals(other._checklist, _checklist));
}


@override
int get hashCode => Object.hash(runtimeType,tripId,userId,createdAt,updatedAt,isDeleted,name,destination,departureTime,arrivalTime,const DeepCollectionEquality().hash(_checklist));

@override
String toString() {
  return 'Trip(tripId: $tripId, userId: $userId, createdAt: $createdAt, updatedAt: $updatedAt, isDeleted: $isDeleted, name: $name, destination: $destination, departureTime: $departureTime, arrivalTime: $arrivalTime, checklist: $checklist)';
}


}

/// @nodoc
abstract mixin class _$TripCopyWith<$Res> implements $TripCopyWith<$Res> {
  factory _$TripCopyWith(_Trip value, $Res Function(_Trip) _then) = __$TripCopyWithImpl;
@override @useResult
$Res call({
 String tripId, String userId, DateTime createdAt, DateTime updatedAt, bool isDeleted, String? name, String? destination, TimeTriplet? departureTime, TimeTriplet? arrivalTime, List<ChecklistItem>? checklist
});


@override $TimeTripletCopyWith<$Res>? get departureTime;@override $TimeTripletCopyWith<$Res>? get arrivalTime;

}
/// @nodoc
class __$TripCopyWithImpl<$Res>
    implements _$TripCopyWith<$Res> {
  __$TripCopyWithImpl(this._self, this._then);

  final _Trip _self;
  final $Res Function(_Trip) _then;

/// Create a copy of Trip
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? tripId = null,Object? userId = null,Object? createdAt = null,Object? updatedAt = null,Object? isDeleted = null,Object? name = freezed,Object? destination = freezed,Object? departureTime = freezed,Object? arrivalTime = freezed,Object? checklist = freezed,}) {
  return _then(_Trip(
tripId: null == tripId ? _self.tripId : tripId // ignore: cast_nullable_to_non_nullable
as String,userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,isDeleted: null == isDeleted ? _self.isDeleted : isDeleted // ignore: cast_nullable_to_non_nullable
as bool,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,destination: freezed == destination ? _self.destination : destination // ignore: cast_nullable_to_non_nullable
as String?,departureTime: freezed == departureTime ? _self.departureTime : departureTime // ignore: cast_nullable_to_non_nullable
as TimeTriplet?,arrivalTime: freezed == arrivalTime ? _self.arrivalTime : arrivalTime // ignore: cast_nullable_to_non_nullable
as TimeTriplet?,checklist: freezed == checklist ? _self._checklist : checklist // ignore: cast_nullable_to_non_nullable
as List<ChecklistItem>?,
  ));
}

/// Create a copy of Trip
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TimeTripletCopyWith<$Res>? get departureTime {
    if (_self.departureTime == null) {
    return null;
  }

  return $TimeTripletCopyWith<$Res>(_self.departureTime!, (value) {
    return _then(_self.copyWith(departureTime: value));
  });
}/// Create a copy of Trip
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TimeTripletCopyWith<$Res>? get arrivalTime {
    if (_self.arrivalTime == null) {
    return null;
  }

  return $TimeTripletCopyWith<$Res>(_self.arrivalTime!, (value) {
    return _then(_self.copyWith(arrivalTime: value));
  });
}
}

// dart format on
