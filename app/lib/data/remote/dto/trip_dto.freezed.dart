// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'trip_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$TripDto {

 String get tripId; String get userId; String get cardType; DateTime get createdAt; DateTime get updatedAt; int get schemaVersion; bool get isDeleted; String? get name; String? get destination; TimeTriplet? get departureTime; TimeTriplet? get arrivalTime; List<ChecklistItem>? get checklist;
/// Create a copy of TripDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TripDtoCopyWith<TripDto> get copyWith => _$TripDtoCopyWithImpl<TripDto>(this as TripDto, _$identity);

  /// Serializes this TripDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TripDto&&(identical(other.tripId, tripId) || other.tripId == tripId)&&(identical(other.userId, userId) || other.userId == userId)&&(identical(other.cardType, cardType) || other.cardType == cardType)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.schemaVersion, schemaVersion) || other.schemaVersion == schemaVersion)&&(identical(other.isDeleted, isDeleted) || other.isDeleted == isDeleted)&&(identical(other.name, name) || other.name == name)&&(identical(other.destination, destination) || other.destination == destination)&&(identical(other.departureTime, departureTime) || other.departureTime == departureTime)&&(identical(other.arrivalTime, arrivalTime) || other.arrivalTime == arrivalTime)&&const DeepCollectionEquality().equals(other.checklist, checklist));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,tripId,userId,cardType,createdAt,updatedAt,schemaVersion,isDeleted,name,destination,departureTime,arrivalTime,const DeepCollectionEquality().hash(checklist));

@override
String toString() {
  return 'TripDto(tripId: $tripId, userId: $userId, cardType: $cardType, createdAt: $createdAt, updatedAt: $updatedAt, schemaVersion: $schemaVersion, isDeleted: $isDeleted, name: $name, destination: $destination, departureTime: $departureTime, arrivalTime: $arrivalTime, checklist: $checklist)';
}


}

/// @nodoc
abstract mixin class $TripDtoCopyWith<$Res>  {
  factory $TripDtoCopyWith(TripDto value, $Res Function(TripDto) _then) = _$TripDtoCopyWithImpl;
@useResult
$Res call({
 String tripId, String userId, String cardType, DateTime createdAt, DateTime updatedAt, int schemaVersion, bool isDeleted, String? name, String? destination, TimeTriplet? departureTime, TimeTriplet? arrivalTime, List<ChecklistItem>? checklist
});


$TimeTripletCopyWith<$Res>? get departureTime;$TimeTripletCopyWith<$Res>? get arrivalTime;

}
/// @nodoc
class _$TripDtoCopyWithImpl<$Res>
    implements $TripDtoCopyWith<$Res> {
  _$TripDtoCopyWithImpl(this._self, this._then);

  final TripDto _self;
  final $Res Function(TripDto) _then;

/// Create a copy of TripDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? tripId = null,Object? userId = null,Object? cardType = null,Object? createdAt = null,Object? updatedAt = null,Object? schemaVersion = null,Object? isDeleted = null,Object? name = freezed,Object? destination = freezed,Object? departureTime = freezed,Object? arrivalTime = freezed,Object? checklist = freezed,}) {
  return _then(TripDto(
tripId: null == tripId ? _self.tripId : tripId // ignore: cast_nullable_to_non_nullable
as String,userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String,cardType: null == cardType ? _self.cardType : cardType // ignore: cast_nullable_to_non_nullable
as String,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,schemaVersion: null == schemaVersion ? _self.schemaVersion : schemaVersion // ignore: cast_nullable_to_non_nullable
as int,isDeleted: null == isDeleted ? _self.isDeleted : isDeleted // ignore: cast_nullable_to_non_nullable
as bool,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,destination: freezed == destination ? _self.destination : destination // ignore: cast_nullable_to_non_nullable
as String?,departureTime: freezed == departureTime ? _self.departureTime : departureTime // ignore: cast_nullable_to_non_nullable
as TimeTriplet?,arrivalTime: freezed == arrivalTime ? _self.arrivalTime : arrivalTime // ignore: cast_nullable_to_non_nullable
as TimeTriplet?,checklist: freezed == checklist ? _self.checklist : checklist // ignore: cast_nullable_to_non_nullable
as List<ChecklistItem>?,
  ));
}
/// Create a copy of TripDto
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
}/// Create a copy of TripDto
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


/// Adds pattern-matching-related methods to [TripDto].
extension TripDtoPatterns on TripDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TripDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TripDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TripDto value)  $default,){
final _that = this;
switch (_that) {
case _TripDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TripDto value)?  $default,){
final _that = this;
switch (_that) {
case _TripDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String tripId,  String userId,  String cardType,  DateTime createdAt,  DateTime updatedAt,  int schemaVersion,  bool isDeleted,  String? name,  String? destination,  TimeTriplet? departureTime,  TimeTriplet? arrivalTime,  List<ChecklistItem>? checklist)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TripDto() when $default != null:
return $default(_that.tripId,_that.userId,_that.cardType,_that.createdAt,_that.updatedAt,_that.schemaVersion,_that.isDeleted,_that.name,_that.destination,_that.departureTime,_that.arrivalTime,_that.checklist);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String tripId,  String userId,  String cardType,  DateTime createdAt,  DateTime updatedAt,  int schemaVersion,  bool isDeleted,  String? name,  String? destination,  TimeTriplet? departureTime,  TimeTriplet? arrivalTime,  List<ChecklistItem>? checklist)  $default,) {final _that = this;
switch (_that) {
case _TripDto():
return $default(_that.tripId,_that.userId,_that.cardType,_that.createdAt,_that.updatedAt,_that.schemaVersion,_that.isDeleted,_that.name,_that.destination,_that.departureTime,_that.arrivalTime,_that.checklist);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String tripId,  String userId,  String cardType,  DateTime createdAt,  DateTime updatedAt,  int schemaVersion,  bool isDeleted,  String? name,  String? destination,  TimeTriplet? departureTime,  TimeTriplet? arrivalTime,  List<ChecklistItem>? checklist)?  $default,) {final _that = this;
switch (_that) {
case _TripDto() when $default != null:
return $default(_that.tripId,_that.userId,_that.cardType,_that.createdAt,_that.updatedAt,_that.schemaVersion,_that.isDeleted,_that.name,_that.destination,_that.departureTime,_that.arrivalTime,_that.checklist);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _TripDto implements TripDto {
  const _TripDto({required this.tripId, required this.userId, required this.cardType, required this.createdAt, required this.updatedAt, required this.schemaVersion, required this.isDeleted, this.name, this.destination, this.departureTime, this.arrivalTime,  List<ChecklistItem>? checklist}): _checklist = checklist;
  factory _TripDto.fromJson(Map<String, dynamic> json) => _$TripDtoFromJson(json);

@override final  String tripId;
@override final  String userId;
@override final  String cardType;
@override final  DateTime createdAt;
@override final  DateTime updatedAt;
@override final  int schemaVersion;
@override final  bool isDeleted;
@override final  String? name;
@override final  String? destination;
@override final  TimeTriplet? departureTime;
@override final  TimeTriplet? arrivalTime;
 final  List<ChecklistItem>? _checklist;
@override List<ChecklistItem>? get checklist {
  final value = _checklist;
  if (value == null) return null;
  if (_checklist is EqualUnmodifiableListView) return _checklist;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}


/// Create a copy of TripDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TripDtoCopyWith<_TripDto> get copyWith => __$TripDtoCopyWithImpl<_TripDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TripDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _TripDto&&(identical(other.tripId, tripId) || other.tripId == tripId)&&(identical(other.userId, userId) || other.userId == userId)&&(identical(other.cardType, cardType) || other.cardType == cardType)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.schemaVersion, schemaVersion) || other.schemaVersion == schemaVersion)&&(identical(other.isDeleted, isDeleted) || other.isDeleted == isDeleted)&&(identical(other.name, name) || other.name == name)&&(identical(other.destination, destination) || other.destination == destination)&&(identical(other.departureTime, departureTime) || other.departureTime == departureTime)&&(identical(other.arrivalTime, arrivalTime) || other.arrivalTime == arrivalTime)&&const DeepCollectionEquality().equals(other._checklist, _checklist));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,tripId,userId,cardType,createdAt,updatedAt,schemaVersion,isDeleted,name,destination,departureTime,arrivalTime,const DeepCollectionEquality().hash(_checklist));

@override
String toString() {
  return 'TripDto(tripId: $tripId, userId: $userId, cardType: $cardType, createdAt: $createdAt, updatedAt: $updatedAt, schemaVersion: $schemaVersion, isDeleted: $isDeleted, name: $name, destination: $destination, departureTime: $departureTime, arrivalTime: $arrivalTime, checklist: $checklist)';
}


}

/// @nodoc
abstract mixin class _$TripDtoCopyWith<$Res> implements $TripDtoCopyWith<$Res> {
  factory _$TripDtoCopyWith(_TripDto value, $Res Function(_TripDto) _then) = __$TripDtoCopyWithImpl;
@override @useResult
$Res call({
 String tripId, String userId, String cardType, DateTime createdAt, DateTime updatedAt, int schemaVersion, bool isDeleted, String? name, String? destination, TimeTriplet? departureTime, TimeTriplet? arrivalTime, List<ChecklistItem>? checklist
});


@override $TimeTripletCopyWith<$Res>? get departureTime;@override $TimeTripletCopyWith<$Res>? get arrivalTime;

}
/// @nodoc
class __$TripDtoCopyWithImpl<$Res>
    implements _$TripDtoCopyWith<$Res> {
  __$TripDtoCopyWithImpl(this._self, this._then);

  final _TripDto _self;
  final $Res Function(_TripDto) _then;

/// Create a copy of TripDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? tripId = null,Object? userId = null,Object? cardType = null,Object? createdAt = null,Object? updatedAt = null,Object? schemaVersion = null,Object? isDeleted = null,Object? name = freezed,Object? destination = freezed,Object? departureTime = freezed,Object? arrivalTime = freezed,Object? checklist = freezed,}) {
  return _then(_TripDto(
tripId: null == tripId ? _self.tripId : tripId // ignore: cast_nullable_to_non_nullable
as String,userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String,cardType: null == cardType ? _self.cardType : cardType // ignore: cast_nullable_to_non_nullable
as String,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,schemaVersion: null == schemaVersion ? _self.schemaVersion : schemaVersion // ignore: cast_nullable_to_non_nullable
as int,isDeleted: null == isDeleted ? _self.isDeleted : isDeleted // ignore: cast_nullable_to_non_nullable
as bool,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,destination: freezed == destination ? _self.destination : destination // ignore: cast_nullable_to_non_nullable
as String?,departureTime: freezed == departureTime ? _self.departureTime : departureTime // ignore: cast_nullable_to_non_nullable
as TimeTriplet?,arrivalTime: freezed == arrivalTime ? _self.arrivalTime : arrivalTime // ignore: cast_nullable_to_non_nullable
as TimeTriplet?,checklist: freezed == checklist ? _self._checklist : checklist // ignore: cast_nullable_to_non_nullable
as List<ChecklistItem>?,
  ));
}

/// Create a copy of TripDto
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
}/// Create a copy of TripDto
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


/// @nodoc
mixin _$PaginatedTripDto {

 List<TripDto> get data; int get count;
/// Create a copy of PaginatedTripDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PaginatedTripDtoCopyWith<PaginatedTripDto> get copyWith => _$PaginatedTripDtoCopyWithImpl<PaginatedTripDto>(this as PaginatedTripDto, _$identity);

  /// Serializes this PaginatedTripDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PaginatedTripDto&&const DeepCollectionEquality().equals(other.data, data)&&(identical(other.count, count) || other.count == count));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(data),count);

@override
String toString() {
  return 'PaginatedTripDto(data: $data, count: $count)';
}


}

/// @nodoc
abstract mixin class $PaginatedTripDtoCopyWith<$Res>  {
  factory $PaginatedTripDtoCopyWith(PaginatedTripDto value, $Res Function(PaginatedTripDto) _then) = _$PaginatedTripDtoCopyWithImpl;
@useResult
$Res call({
 List<TripDto> data, int count
});




}
/// @nodoc
class _$PaginatedTripDtoCopyWithImpl<$Res>
    implements $PaginatedTripDtoCopyWith<$Res> {
  _$PaginatedTripDtoCopyWithImpl(this._self, this._then);

  final PaginatedTripDto _self;
  final $Res Function(PaginatedTripDto) _then;

/// Create a copy of PaginatedTripDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? data = null,Object? count = null,}) {
  return _then(PaginatedTripDto(
data: null == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as List<TripDto>,count: null == count ? _self.count : count // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [PaginatedTripDto].
extension PaginatedTripDtoPatterns on PaginatedTripDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PaginatedTripDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PaginatedTripDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PaginatedTripDto value)  $default,){
final _that = this;
switch (_that) {
case _PaginatedTripDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PaginatedTripDto value)?  $default,){
final _that = this;
switch (_that) {
case _PaginatedTripDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<TripDto> data,  int count)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PaginatedTripDto() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<TripDto> data,  int count)  $default,) {final _that = this;
switch (_that) {
case _PaginatedTripDto():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<TripDto> data,  int count)?  $default,) {final _that = this;
switch (_that) {
case _PaginatedTripDto() when $default != null:
return $default(_that.data,_that.count);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PaginatedTripDto implements PaginatedTripDto {
  const _PaginatedTripDto({required  List<TripDto> data, required this.count}): _data = data;
  factory _PaginatedTripDto.fromJson(Map<String, dynamic> json) => _$PaginatedTripDtoFromJson(json);

 final  List<TripDto> _data;
@override List<TripDto> get data {
  if (_data is EqualUnmodifiableListView) return _data;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_data);
}

@override final  int count;

/// Create a copy of PaginatedTripDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PaginatedTripDtoCopyWith<_PaginatedTripDto> get copyWith => __$PaginatedTripDtoCopyWithImpl<_PaginatedTripDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PaginatedTripDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PaginatedTripDto&&const DeepCollectionEquality().equals(other._data, _data)&&(identical(other.count, count) || other.count == count));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_data),count);

@override
String toString() {
  return 'PaginatedTripDto(data: $data, count: $count)';
}


}

/// @nodoc
abstract mixin class _$PaginatedTripDtoCopyWith<$Res> implements $PaginatedTripDtoCopyWith<$Res> {
  factory _$PaginatedTripDtoCopyWith(_PaginatedTripDto value, $Res Function(_PaginatedTripDto) _then) = __$PaginatedTripDtoCopyWithImpl;
@override @useResult
$Res call({
 List<TripDto> data, int count
});




}
/// @nodoc
class __$PaginatedTripDtoCopyWithImpl<$Res>
    implements _$PaginatedTripDtoCopyWith<$Res> {
  __$PaginatedTripDtoCopyWithImpl(this._self, this._then);

  final _PaginatedTripDto _self;
  final $Res Function(_PaginatedTripDto) _then;

/// Create a copy of PaginatedTripDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? data = null,Object? count = null,}) {
  return _then(_PaginatedTripDto(
data: null == data ? _self._data : data // ignore: cast_nullable_to_non_nullable
as List<TripDto>,count: null == count ? _self.count : count // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$TripCreateDto {

 String? get name; String? get destination; TimeTriplet? get departureTime; TimeTriplet? get arrivalTime;
/// Create a copy of TripCreateDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TripCreateDtoCopyWith<TripCreateDto> get copyWith => _$TripCreateDtoCopyWithImpl<TripCreateDto>(this as TripCreateDto, _$identity);

  /// Serializes this TripCreateDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TripCreateDto&&(identical(other.name, name) || other.name == name)&&(identical(other.destination, destination) || other.destination == destination)&&(identical(other.departureTime, departureTime) || other.departureTime == departureTime)&&(identical(other.arrivalTime, arrivalTime) || other.arrivalTime == arrivalTime));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,name,destination,departureTime,arrivalTime);

@override
String toString() {
  return 'TripCreateDto(name: $name, destination: $destination, departureTime: $departureTime, arrivalTime: $arrivalTime)';
}


}

/// @nodoc
abstract mixin class $TripCreateDtoCopyWith<$Res>  {
  factory $TripCreateDtoCopyWith(TripCreateDto value, $Res Function(TripCreateDto) _then) = _$TripCreateDtoCopyWithImpl;
@useResult
$Res call({
 String? name, String? destination, TimeTriplet? departureTime, TimeTriplet? arrivalTime
});


$TimeTripletCopyWith<$Res>? get departureTime;$TimeTripletCopyWith<$Res>? get arrivalTime;

}
/// @nodoc
class _$TripCreateDtoCopyWithImpl<$Res>
    implements $TripCreateDtoCopyWith<$Res> {
  _$TripCreateDtoCopyWithImpl(this._self, this._then);

  final TripCreateDto _self;
  final $Res Function(TripCreateDto) _then;

/// Create a copy of TripCreateDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = freezed,Object? destination = freezed,Object? departureTime = freezed,Object? arrivalTime = freezed,}) {
  return _then(TripCreateDto(
name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,destination: freezed == destination ? _self.destination : destination // ignore: cast_nullable_to_non_nullable
as String?,departureTime: freezed == departureTime ? _self.departureTime : departureTime // ignore: cast_nullable_to_non_nullable
as TimeTriplet?,arrivalTime: freezed == arrivalTime ? _self.arrivalTime : arrivalTime // ignore: cast_nullable_to_non_nullable
as TimeTriplet?,
  ));
}
/// Create a copy of TripCreateDto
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
}/// Create a copy of TripCreateDto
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


/// Adds pattern-matching-related methods to [TripCreateDto].
extension TripCreateDtoPatterns on TripCreateDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TripCreateDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TripCreateDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TripCreateDto value)  $default,){
final _that = this;
switch (_that) {
case _TripCreateDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TripCreateDto value)?  $default,){
final _that = this;
switch (_that) {
case _TripCreateDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? name,  String? destination,  TimeTriplet? departureTime,  TimeTriplet? arrivalTime)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TripCreateDto() when $default != null:
return $default(_that.name,_that.destination,_that.departureTime,_that.arrivalTime);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? name,  String? destination,  TimeTriplet? departureTime,  TimeTriplet? arrivalTime)  $default,) {final _that = this;
switch (_that) {
case _TripCreateDto():
return $default(_that.name,_that.destination,_that.departureTime,_that.arrivalTime);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? name,  String? destination,  TimeTriplet? departureTime,  TimeTriplet? arrivalTime)?  $default,) {final _that = this;
switch (_that) {
case _TripCreateDto() when $default != null:
return $default(_that.name,_that.destination,_that.departureTime,_that.arrivalTime);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _TripCreateDto implements TripCreateDto {
  const _TripCreateDto({this.name, this.destination, this.departureTime, this.arrivalTime});
  factory _TripCreateDto.fromJson(Map<String, dynamic> json) => _$TripCreateDtoFromJson(json);

@override final  String? name;
@override final  String? destination;
@override final  TimeTriplet? departureTime;
@override final  TimeTriplet? arrivalTime;

/// Create a copy of TripCreateDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TripCreateDtoCopyWith<_TripCreateDto> get copyWith => __$TripCreateDtoCopyWithImpl<_TripCreateDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TripCreateDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _TripCreateDto&&(identical(other.name, name) || other.name == name)&&(identical(other.destination, destination) || other.destination == destination)&&(identical(other.departureTime, departureTime) || other.departureTime == departureTime)&&(identical(other.arrivalTime, arrivalTime) || other.arrivalTime == arrivalTime));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,name,destination,departureTime,arrivalTime);

@override
String toString() {
  return 'TripCreateDto(name: $name, destination: $destination, departureTime: $departureTime, arrivalTime: $arrivalTime)';
}


}

/// @nodoc
abstract mixin class _$TripCreateDtoCopyWith<$Res> implements $TripCreateDtoCopyWith<$Res> {
  factory _$TripCreateDtoCopyWith(_TripCreateDto value, $Res Function(_TripCreateDto) _then) = __$TripCreateDtoCopyWithImpl;
@override @useResult
$Res call({
 String? name, String? destination, TimeTriplet? departureTime, TimeTriplet? arrivalTime
});


@override $TimeTripletCopyWith<$Res>? get departureTime;@override $TimeTripletCopyWith<$Res>? get arrivalTime;

}
/// @nodoc
class __$TripCreateDtoCopyWithImpl<$Res>
    implements _$TripCreateDtoCopyWith<$Res> {
  __$TripCreateDtoCopyWithImpl(this._self, this._then);

  final _TripCreateDto _self;
  final $Res Function(_TripCreateDto) _then;

/// Create a copy of TripCreateDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = freezed,Object? destination = freezed,Object? departureTime = freezed,Object? arrivalTime = freezed,}) {
  return _then(_TripCreateDto(
name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,destination: freezed == destination ? _self.destination : destination // ignore: cast_nullable_to_non_nullable
as String?,departureTime: freezed == departureTime ? _self.departureTime : departureTime // ignore: cast_nullable_to_non_nullable
as TimeTriplet?,arrivalTime: freezed == arrivalTime ? _self.arrivalTime : arrivalTime // ignore: cast_nullable_to_non_nullable
as TimeTriplet?,
  ));
}

/// Create a copy of TripCreateDto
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
}/// Create a copy of TripCreateDto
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


/// @nodoc
mixin _$TripUpdateDto {

 String? get name; String? get destination; TimeTriplet? get departureTime; TimeTriplet? get arrivalTime; List<ChecklistItem>? get checklist;
/// Create a copy of TripUpdateDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TripUpdateDtoCopyWith<TripUpdateDto> get copyWith => _$TripUpdateDtoCopyWithImpl<TripUpdateDto>(this as TripUpdateDto, _$identity);

  /// Serializes this TripUpdateDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TripUpdateDto&&(identical(other.name, name) || other.name == name)&&(identical(other.destination, destination) || other.destination == destination)&&(identical(other.departureTime, departureTime) || other.departureTime == departureTime)&&(identical(other.arrivalTime, arrivalTime) || other.arrivalTime == arrivalTime)&&const DeepCollectionEquality().equals(other.checklist, checklist));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,name,destination,departureTime,arrivalTime,const DeepCollectionEquality().hash(checklist));

@override
String toString() {
  return 'TripUpdateDto(name: $name, destination: $destination, departureTime: $departureTime, arrivalTime: $arrivalTime, checklist: $checklist)';
}


}

/// @nodoc
abstract mixin class $TripUpdateDtoCopyWith<$Res>  {
  factory $TripUpdateDtoCopyWith(TripUpdateDto value, $Res Function(TripUpdateDto) _then) = _$TripUpdateDtoCopyWithImpl;
@useResult
$Res call({
 String? name, String? destination, TimeTriplet? departureTime, TimeTriplet? arrivalTime, List<ChecklistItem>? checklist
});


$TimeTripletCopyWith<$Res>? get departureTime;$TimeTripletCopyWith<$Res>? get arrivalTime;

}
/// @nodoc
class _$TripUpdateDtoCopyWithImpl<$Res>
    implements $TripUpdateDtoCopyWith<$Res> {
  _$TripUpdateDtoCopyWithImpl(this._self, this._then);

  final TripUpdateDto _self;
  final $Res Function(TripUpdateDto) _then;

/// Create a copy of TripUpdateDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = freezed,Object? destination = freezed,Object? departureTime = freezed,Object? arrivalTime = freezed,Object? checklist = freezed,}) {
  return _then(TripUpdateDto(
name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,destination: freezed == destination ? _self.destination : destination // ignore: cast_nullable_to_non_nullable
as String?,departureTime: freezed == departureTime ? _self.departureTime : departureTime // ignore: cast_nullable_to_non_nullable
as TimeTriplet?,arrivalTime: freezed == arrivalTime ? _self.arrivalTime : arrivalTime // ignore: cast_nullable_to_non_nullable
as TimeTriplet?,checklist: freezed == checklist ? _self.checklist : checklist // ignore: cast_nullable_to_non_nullable
as List<ChecklistItem>?,
  ));
}
/// Create a copy of TripUpdateDto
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
}/// Create a copy of TripUpdateDto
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


/// Adds pattern-matching-related methods to [TripUpdateDto].
extension TripUpdateDtoPatterns on TripUpdateDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TripUpdateDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TripUpdateDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TripUpdateDto value)  $default,){
final _that = this;
switch (_that) {
case _TripUpdateDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TripUpdateDto value)?  $default,){
final _that = this;
switch (_that) {
case _TripUpdateDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? name,  String? destination,  TimeTriplet? departureTime,  TimeTriplet? arrivalTime,  List<ChecklistItem>? checklist)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TripUpdateDto() when $default != null:
return $default(_that.name,_that.destination,_that.departureTime,_that.arrivalTime,_that.checklist);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? name,  String? destination,  TimeTriplet? departureTime,  TimeTriplet? arrivalTime,  List<ChecklistItem>? checklist)  $default,) {final _that = this;
switch (_that) {
case _TripUpdateDto():
return $default(_that.name,_that.destination,_that.departureTime,_that.arrivalTime,_that.checklist);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? name,  String? destination,  TimeTriplet? departureTime,  TimeTriplet? arrivalTime,  List<ChecklistItem>? checklist)?  $default,) {final _that = this;
switch (_that) {
case _TripUpdateDto() when $default != null:
return $default(_that.name,_that.destination,_that.departureTime,_that.arrivalTime,_that.checklist);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _TripUpdateDto implements TripUpdateDto {
  const _TripUpdateDto({this.name, this.destination, this.departureTime, this.arrivalTime,  List<ChecklistItem>? checklist}): _checklist = checklist;
  factory _TripUpdateDto.fromJson(Map<String, dynamic> json) => _$TripUpdateDtoFromJson(json);

@override final  String? name;
@override final  String? destination;
@override final  TimeTriplet? departureTime;
@override final  TimeTriplet? arrivalTime;
 final  List<ChecklistItem>? _checklist;
@override List<ChecklistItem>? get checklist {
  final value = _checklist;
  if (value == null) return null;
  if (_checklist is EqualUnmodifiableListView) return _checklist;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}


/// Create a copy of TripUpdateDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TripUpdateDtoCopyWith<_TripUpdateDto> get copyWith => __$TripUpdateDtoCopyWithImpl<_TripUpdateDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TripUpdateDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _TripUpdateDto&&(identical(other.name, name) || other.name == name)&&(identical(other.destination, destination) || other.destination == destination)&&(identical(other.departureTime, departureTime) || other.departureTime == departureTime)&&(identical(other.arrivalTime, arrivalTime) || other.arrivalTime == arrivalTime)&&const DeepCollectionEquality().equals(other._checklist, _checklist));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,name,destination,departureTime,arrivalTime,const DeepCollectionEquality().hash(_checklist));

@override
String toString() {
  return 'TripUpdateDto(name: $name, destination: $destination, departureTime: $departureTime, arrivalTime: $arrivalTime, checklist: $checklist)';
}


}

/// @nodoc
abstract mixin class _$TripUpdateDtoCopyWith<$Res> implements $TripUpdateDtoCopyWith<$Res> {
  factory _$TripUpdateDtoCopyWith(_TripUpdateDto value, $Res Function(_TripUpdateDto) _then) = __$TripUpdateDtoCopyWithImpl;
@override @useResult
$Res call({
 String? name, String? destination, TimeTriplet? departureTime, TimeTriplet? arrivalTime, List<ChecklistItem>? checklist
});


@override $TimeTripletCopyWith<$Res>? get departureTime;@override $TimeTripletCopyWith<$Res>? get arrivalTime;

}
/// @nodoc
class __$TripUpdateDtoCopyWithImpl<$Res>
    implements _$TripUpdateDtoCopyWith<$Res> {
  __$TripUpdateDtoCopyWithImpl(this._self, this._then);

  final _TripUpdateDto _self;
  final $Res Function(_TripUpdateDto) _then;

/// Create a copy of TripUpdateDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = freezed,Object? destination = freezed,Object? departureTime = freezed,Object? arrivalTime = freezed,Object? checklist = freezed,}) {
  return _then(_TripUpdateDto(
name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,destination: freezed == destination ? _self.destination : destination // ignore: cast_nullable_to_non_nullable
as String?,departureTime: freezed == departureTime ? _self.departureTime : departureTime // ignore: cast_nullable_to_non_nullable
as TimeTriplet?,arrivalTime: freezed == arrivalTime ? _self.arrivalTime : arrivalTime // ignore: cast_nullable_to_non_nullable
as TimeTriplet?,checklist: freezed == checklist ? _self._checklist : checklist // ignore: cast_nullable_to_non_nullable
as List<ChecklistItem>?,
  ));
}

/// Create a copy of TripUpdateDto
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
}/// Create a copy of TripUpdateDto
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


/// @nodoc
mixin _$ApiResponseDto {

 TripDto get data;
/// Create a copy of ApiResponseDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ApiResponseDtoCopyWith<ApiResponseDto> get copyWith => _$ApiResponseDtoCopyWithImpl<ApiResponseDto>(this as ApiResponseDto, _$identity);

  /// Serializes this ApiResponseDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ApiResponseDto&&(identical(other.data, data) || other.data == data));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,data);

@override
String toString() {
  return 'ApiResponseDto(data: $data)';
}


}

/// @nodoc
abstract mixin class $ApiResponseDtoCopyWith<$Res>  {
  factory $ApiResponseDtoCopyWith(ApiResponseDto value, $Res Function(ApiResponseDto) _then) = _$ApiResponseDtoCopyWithImpl;
@useResult
$Res call({
 TripDto data
});


$TripDtoCopyWith<$Res> get data;

}
/// @nodoc
class _$ApiResponseDtoCopyWithImpl<$Res>
    implements $ApiResponseDtoCopyWith<$Res> {
  _$ApiResponseDtoCopyWithImpl(this._self, this._then);

  final ApiResponseDto _self;
  final $Res Function(ApiResponseDto) _then;

/// Create a copy of ApiResponseDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? data = null,}) {
  return _then(ApiResponseDto(
data: null == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as TripDto,
  ));
}
/// Create a copy of ApiResponseDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TripDtoCopyWith<$Res> get data {
  
  return $TripDtoCopyWith<$Res>(_self.data, (value) {
    return _then(_self.copyWith(data: value));
  });
}
}


/// Adds pattern-matching-related methods to [ApiResponseDto].
extension ApiResponseDtoPatterns on ApiResponseDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ApiResponseDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ApiResponseDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ApiResponseDto value)  $default,){
final _that = this;
switch (_that) {
case _ApiResponseDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ApiResponseDto value)?  $default,){
final _that = this;
switch (_that) {
case _ApiResponseDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( TripDto data)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ApiResponseDto() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( TripDto data)  $default,) {final _that = this;
switch (_that) {
case _ApiResponseDto():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( TripDto data)?  $default,) {final _that = this;
switch (_that) {
case _ApiResponseDto() when $default != null:
return $default(_that.data);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ApiResponseDto implements ApiResponseDto {
  const _ApiResponseDto({required this.data});
  factory _ApiResponseDto.fromJson(Map<String, dynamic> json) => _$ApiResponseDtoFromJson(json);

@override final  TripDto data;

/// Create a copy of ApiResponseDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ApiResponseDtoCopyWith<_ApiResponseDto> get copyWith => __$ApiResponseDtoCopyWithImpl<_ApiResponseDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ApiResponseDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ApiResponseDto&&(identical(other.data, data) || other.data == data));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,data);

@override
String toString() {
  return 'ApiResponseDto(data: $data)';
}


}

/// @nodoc
abstract mixin class _$ApiResponseDtoCopyWith<$Res> implements $ApiResponseDtoCopyWith<$Res> {
  factory _$ApiResponseDtoCopyWith(_ApiResponseDto value, $Res Function(_ApiResponseDto) _then) = __$ApiResponseDtoCopyWithImpl;
@override @useResult
$Res call({
 TripDto data
});


@override $TripDtoCopyWith<$Res> get data;

}
/// @nodoc
class __$ApiResponseDtoCopyWithImpl<$Res>
    implements _$ApiResponseDtoCopyWith<$Res> {
  __$ApiResponseDtoCopyWithImpl(this._self, this._then);

  final _ApiResponseDto _self;
  final $Res Function(_ApiResponseDto) _then;

/// Create a copy of ApiResponseDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? data = null,}) {
  return _then(_ApiResponseDto(
data: null == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as TripDto,
  ));
}

/// Create a copy of ApiResponseDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TripDtoCopyWith<$Res> get data {
  
  return $TripDtoCopyWith<$Res>(_self.data, (value) {
    return _then(_self.copyWith(data: value));
  });
}
}

// dart format on
