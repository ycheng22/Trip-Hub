// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'time_triplet.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$TimeTriplet {

 DateTime get utcInstant; String get ianaTimeZone; String get rawLocalText; bool get confirmedByUser;
/// Create a copy of TimeTriplet
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TimeTripletCopyWith<TimeTriplet> get copyWith => _$TimeTripletCopyWithImpl<TimeTriplet>(this as TimeTriplet, _$identity);

  /// Serializes this TimeTriplet to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TimeTriplet&&(identical(other.utcInstant, utcInstant) || other.utcInstant == utcInstant)&&(identical(other.ianaTimeZone, ianaTimeZone) || other.ianaTimeZone == ianaTimeZone)&&(identical(other.rawLocalText, rawLocalText) || other.rawLocalText == rawLocalText)&&(identical(other.confirmedByUser, confirmedByUser) || other.confirmedByUser == confirmedByUser));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,utcInstant,ianaTimeZone,rawLocalText,confirmedByUser);

@override
String toString() {
  return 'TimeTriplet(utcInstant: $utcInstant, ianaTimeZone: $ianaTimeZone, rawLocalText: $rawLocalText, confirmedByUser: $confirmedByUser)';
}


}

/// @nodoc
abstract mixin class $TimeTripletCopyWith<$Res>  {
  factory $TimeTripletCopyWith(TimeTriplet value, $Res Function(TimeTriplet) _then) = _$TimeTripletCopyWithImpl;
@useResult
$Res call({
 DateTime utcInstant, String ianaTimeZone, String rawLocalText, bool confirmedByUser
});




}
/// @nodoc
class _$TimeTripletCopyWithImpl<$Res>
    implements $TimeTripletCopyWith<$Res> {
  _$TimeTripletCopyWithImpl(this._self, this._then);

  final TimeTriplet _self;
  final $Res Function(TimeTriplet) _then;

/// Create a copy of TimeTriplet
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? utcInstant = null,Object? ianaTimeZone = null,Object? rawLocalText = null,Object? confirmedByUser = null,}) {
  return _then(TimeTriplet(
utcInstant: null == utcInstant ? _self.utcInstant : utcInstant // ignore: cast_nullable_to_non_nullable
as DateTime,ianaTimeZone: null == ianaTimeZone ? _self.ianaTimeZone : ianaTimeZone // ignore: cast_nullable_to_non_nullable
as String,rawLocalText: null == rawLocalText ? _self.rawLocalText : rawLocalText // ignore: cast_nullable_to_non_nullable
as String,confirmedByUser: null == confirmedByUser ? _self.confirmedByUser : confirmedByUser // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [TimeTriplet].
extension TimeTripletPatterns on TimeTriplet {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TimeTriplet value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TimeTriplet() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TimeTriplet value)  $default,){
final _that = this;
switch (_that) {
case _TimeTriplet():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TimeTriplet value)?  $default,){
final _that = this;
switch (_that) {
case _TimeTriplet() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( DateTime utcInstant,  String ianaTimeZone,  String rawLocalText,  bool confirmedByUser)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TimeTriplet() when $default != null:
return $default(_that.utcInstant,_that.ianaTimeZone,_that.rawLocalText,_that.confirmedByUser);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( DateTime utcInstant,  String ianaTimeZone,  String rawLocalText,  bool confirmedByUser)  $default,) {final _that = this;
switch (_that) {
case _TimeTriplet():
return $default(_that.utcInstant,_that.ianaTimeZone,_that.rawLocalText,_that.confirmedByUser);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( DateTime utcInstant,  String ianaTimeZone,  String rawLocalText,  bool confirmedByUser)?  $default,) {final _that = this;
switch (_that) {
case _TimeTriplet() when $default != null:
return $default(_that.utcInstant,_that.ianaTimeZone,_that.rawLocalText,_that.confirmedByUser);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _TimeTriplet implements TimeTriplet {
  const _TimeTriplet({required this.utcInstant, required this.ianaTimeZone, required this.rawLocalText, this.confirmedByUser = false});
  factory _TimeTriplet.fromJson(Map<String, dynamic> json) => _$TimeTripletFromJson(json);

@override final  DateTime utcInstant;
@override final  String ianaTimeZone;
@override final  String rawLocalText;
@override@JsonKey() final  bool confirmedByUser;

/// Create a copy of TimeTriplet
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TimeTripletCopyWith<_TimeTriplet> get copyWith => __$TimeTripletCopyWithImpl<_TimeTriplet>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TimeTripletToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _TimeTriplet&&(identical(other.utcInstant, utcInstant) || other.utcInstant == utcInstant)&&(identical(other.ianaTimeZone, ianaTimeZone) || other.ianaTimeZone == ianaTimeZone)&&(identical(other.rawLocalText, rawLocalText) || other.rawLocalText == rawLocalText)&&(identical(other.confirmedByUser, confirmedByUser) || other.confirmedByUser == confirmedByUser));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,utcInstant,ianaTimeZone,rawLocalText,confirmedByUser);

@override
String toString() {
  return 'TimeTriplet(utcInstant: $utcInstant, ianaTimeZone: $ianaTimeZone, rawLocalText: $rawLocalText, confirmedByUser: $confirmedByUser)';
}


}

/// @nodoc
abstract mixin class _$TimeTripletCopyWith<$Res> implements $TimeTripletCopyWith<$Res> {
  factory _$TimeTripletCopyWith(_TimeTriplet value, $Res Function(_TimeTriplet) _then) = __$TimeTripletCopyWithImpl;
@override @useResult
$Res call({
 DateTime utcInstant, String ianaTimeZone, String rawLocalText, bool confirmedByUser
});




}
/// @nodoc
class __$TimeTripletCopyWithImpl<$Res>
    implements _$TimeTripletCopyWith<$Res> {
  __$TimeTripletCopyWithImpl(this._self, this._then);

  final _TimeTriplet _self;
  final $Res Function(_TimeTriplet) _then;

/// Create a copy of TimeTriplet
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? utcInstant = null,Object? ianaTimeZone = null,Object? rawLocalText = null,Object? confirmedByUser = null,}) {
  return _then(_TimeTriplet(
utcInstant: null == utcInstant ? _self.utcInstant : utcInstant // ignore: cast_nullable_to_non_nullable
as DateTime,ianaTimeZone: null == ianaTimeZone ? _self.ianaTimeZone : ianaTimeZone // ignore: cast_nullable_to_non_nullable
as String,rawLocalText: null == rawLocalText ? _self.rawLocalText : rawLocalText // ignore: cast_nullable_to_non_nullable
as String,confirmedByUser: null == confirmedByUser ? _self.confirmedByUser : confirmedByUser // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
