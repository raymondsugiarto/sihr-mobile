// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'attendance_event.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$AttendanceEvent {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is AttendanceEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'AttendanceEvent()';
}


}

/// @nodoc
class $AttendanceEventCopyWith<$Res>  {
$AttendanceEventCopyWith(AttendanceEvent _, $Res Function(AttendanceEvent) __);
}


/// Adds pattern-matching-related methods to [AttendanceEvent].
extension AttendanceEventPatterns on AttendanceEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _ClockIn value)?  clockIn,TResult Function( _ClockOut value)?  clockOut,TResult Function( _FindByFilter value)?  findByFilter,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ClockIn() when clockIn != null:
return clockIn(_that);case _ClockOut() when clockOut != null:
return clockOut(_that);case _FindByFilter() when findByFilter != null:
return findByFilter(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _ClockIn value)  clockIn,required TResult Function( _ClockOut value)  clockOut,required TResult Function( _FindByFilter value)  findByFilter,}){
final _that = this;
switch (_that) {
case _ClockIn():
return clockIn(_that);case _ClockOut():
return clockOut(_that);case _FindByFilter():
return findByFilter(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _ClockIn value)?  clockIn,TResult? Function( _ClockOut value)?  clockOut,TResult? Function( _FindByFilter value)?  findByFilter,}){
final _that = this;
switch (_that) {
case _ClockIn() when clockIn != null:
return clockIn(_that);case _ClockOut() when clockOut != null:
return clockOut(_that);case _FindByFilter() when findByFilter != null:
return findByFilter(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( String? reason)?  clockIn,TResult Function( String? reason)?  clockOut,TResult Function( AttendanceDayFilterReq params)?  findByFilter,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ClockIn() when clockIn != null:
return clockIn(_that.reason);case _ClockOut() when clockOut != null:
return clockOut(_that.reason);case _FindByFilter() when findByFilter != null:
return findByFilter(_that.params);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( String? reason)  clockIn,required TResult Function( String? reason)  clockOut,required TResult Function( AttendanceDayFilterReq params)  findByFilter,}) {final _that = this;
switch (_that) {
case _ClockIn():
return clockIn(_that.reason);case _ClockOut():
return clockOut(_that.reason);case _FindByFilter():
return findByFilter(_that.params);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( String? reason)?  clockIn,TResult? Function( String? reason)?  clockOut,TResult? Function( AttendanceDayFilterReq params)?  findByFilter,}) {final _that = this;
switch (_that) {
case _ClockIn() when clockIn != null:
return clockIn(_that.reason);case _ClockOut() when clockOut != null:
return clockOut(_that.reason);case _FindByFilter() when findByFilter != null:
return findByFilter(_that.params);case _:
  return null;

}
}

}

/// @nodoc


class _ClockIn implements AttendanceEvent {
  const _ClockIn({this.reason});
  

 final  String? reason;

/// Create a copy of AttendanceEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ClockInCopyWith<_ClockIn> get copyWith => __$ClockInCopyWithImpl<_ClockIn>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ClockIn&&(identical(other.reason, reason) || other.reason == reason));
}


@override
int get hashCode {
    return Object.hash(runtimeType,reason);
}

@override
String toString() {
    return 'AttendanceEvent.clockIn(reason: $reason)';
}


}

/// @nodoc
abstract mixin class _$ClockInCopyWith<$Res> implements $AttendanceEventCopyWith<$Res> {
  factory _$ClockInCopyWith(_ClockIn value, $Res Function(_ClockIn) _then) = __$ClockInCopyWithImpl;
@useResult
$Res call({
 String? reason
});




}
/// @nodoc
class __$ClockInCopyWithImpl<$Res>
    implements _$ClockInCopyWith<$Res> {
  __$ClockInCopyWithImpl(this._self, this._then);

  final _ClockIn _self;
  final $Res Function(_ClockIn) _then;

/// Create a copy of AttendanceEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? reason = freezed,}) {
  return _then(_ClockIn(
reason: freezed == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

/// @nodoc


class _ClockOut implements AttendanceEvent {
  const _ClockOut({this.reason});
  

 final  String? reason;

/// Create a copy of AttendanceEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ClockOutCopyWith<_ClockOut> get copyWith => __$ClockOutCopyWithImpl<_ClockOut>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ClockOut&&(identical(other.reason, reason) || other.reason == reason));
}


@override
int get hashCode {
    return Object.hash(runtimeType,reason);
}

@override
String toString() {
    return 'AttendanceEvent.clockOut(reason: $reason)';
}


}

/// @nodoc
abstract mixin class _$ClockOutCopyWith<$Res> implements $AttendanceEventCopyWith<$Res> {
  factory _$ClockOutCopyWith(_ClockOut value, $Res Function(_ClockOut) _then) = __$ClockOutCopyWithImpl;
@useResult
$Res call({
 String? reason
});




}
/// @nodoc
class __$ClockOutCopyWithImpl<$Res>
    implements _$ClockOutCopyWith<$Res> {
  __$ClockOutCopyWithImpl(this._self, this._then);

  final _ClockOut _self;
  final $Res Function(_ClockOut) _then;

/// Create a copy of AttendanceEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? reason = freezed,}) {
  return _then(_ClockOut(
reason: freezed == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

/// @nodoc


class _FindByFilter implements AttendanceEvent {
  const _FindByFilter({required this.params});
  

 final  AttendanceDayFilterReq params;

/// Create a copy of AttendanceEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FindByFilterCopyWith<_FindByFilter> get copyWith => __$FindByFilterCopyWithImpl<_FindByFilter>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _FindByFilter&&(identical(other.params, params) || other.params == params));
}


@override
int get hashCode {
    return Object.hash(runtimeType,params);
}

@override
String toString() {
    return 'AttendanceEvent.findByFilter(params: $params)';
}


}

/// @nodoc
abstract mixin class _$FindByFilterCopyWith<$Res> implements $AttendanceEventCopyWith<$Res> {
  factory _$FindByFilterCopyWith(_FindByFilter value, $Res Function(_FindByFilter) _then) = __$FindByFilterCopyWithImpl;
@useResult
$Res call({
 AttendanceDayFilterReq params
});




}
/// @nodoc
class __$FindByFilterCopyWithImpl<$Res>
    implements _$FindByFilterCopyWith<$Res> {
  __$FindByFilterCopyWithImpl(this._self, this._then);

  final _FindByFilter _self;
  final $Res Function(_FindByFilter) _then;

/// Create a copy of AttendanceEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? params = null,}) {
  return _then(_FindByFilter(
params: null == params ? _self.params : params // ignore: cast_nullable_to_non_nullable
as AttendanceDayFilterReq,
  ));
}


}

// dart format on
