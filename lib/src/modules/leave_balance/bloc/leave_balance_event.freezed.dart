// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'leave_balance_event.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$LeaveBalanceEvent {

 LeaveBalanceFilterReq get params;
/// Create a copy of LeaveBalanceEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LeaveBalanceEventCopyWith<LeaveBalanceEvent> get copyWith => _$LeaveBalanceEventCopyWithImpl<LeaveBalanceEvent>(this as LeaveBalanceEvent, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as LeaveBalanceEvent;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LeaveBalanceEvent&&(identical(other.params, _this.params) || other.params == _this.params));
}


@override
int get hashCode {
  final _this = this as LeaveBalanceEvent;
  return Object.hash(runtimeType,_this.params);
}

@override
String toString() {
  final _this = this as LeaveBalanceEvent;
  return 'LeaveBalanceEvent(params: ${_this.params})';
}


}

/// @nodoc
abstract mixin class $LeaveBalanceEventCopyWith<$Res>  {
  factory $LeaveBalanceEventCopyWith(LeaveBalanceEvent value, $Res Function(LeaveBalanceEvent) _then) = _$LeaveBalanceEventCopyWithImpl;
@useResult
$Res call({
 LeaveBalanceFilterReq params
});




}
/// @nodoc
class _$LeaveBalanceEventCopyWithImpl<$Res>
    implements $LeaveBalanceEventCopyWith<$Res> {
  _$LeaveBalanceEventCopyWithImpl(this._self, this._then);

  final LeaveBalanceEvent _self;
  final $Res Function(LeaveBalanceEvent) _then;

/// Create a copy of LeaveBalanceEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? params = null,}) {
  return _then(LeaveBalanceEvent.findByFilter(
params: null == params ? _self.params : params // ignore: cast_nullable_to_non_nullable
as LeaveBalanceFilterReq,
  ));
}

}


/// Adds pattern-matching-related methods to [LeaveBalanceEvent].
extension LeaveBalanceEventPatterns on LeaveBalanceEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _FindByFilter value)?  findByFilter,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _FindByFilter() when findByFilter != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _FindByFilter value)  findByFilter,}){
final _that = this;
switch (_that) {
case _FindByFilter():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _FindByFilter value)?  findByFilter,}){
final _that = this;
switch (_that) {
case _FindByFilter() when findByFilter != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( LeaveBalanceFilterReq params)?  findByFilter,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _FindByFilter() when findByFilter != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( LeaveBalanceFilterReq params)  findByFilter,}) {final _that = this;
switch (_that) {
case _FindByFilter():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( LeaveBalanceFilterReq params)?  findByFilter,}) {final _that = this;
switch (_that) {
case _FindByFilter() when findByFilter != null:
return findByFilter(_that.params);case _:
  return null;

}
}

}

/// @nodoc


class _FindByFilter implements LeaveBalanceEvent {
  const _FindByFilter({required this.params});
  

@override final  LeaveBalanceFilterReq params;

/// Create a copy of LeaveBalanceEvent
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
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
    return 'LeaveBalanceEvent.findByFilter(params: $params)';
}


}

/// @nodoc
abstract mixin class _$FindByFilterCopyWith<$Res> implements $LeaveBalanceEventCopyWith<$Res> {
  factory _$FindByFilterCopyWith(_FindByFilter value, $Res Function(_FindByFilter) _then) = __$FindByFilterCopyWithImpl;
@override @useResult
$Res call({
 LeaveBalanceFilterReq params
});




}
/// @nodoc
class __$FindByFilterCopyWithImpl<$Res>
    implements _$FindByFilterCopyWith<$Res> {
  __$FindByFilterCopyWithImpl(this._self, this._then);

  final _FindByFilter _self;
  final $Res Function(_FindByFilter) _then;

/// Create a copy of LeaveBalanceEvent
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? params = null,}) {
  return _then(_FindByFilter(
params: null == params ? _self.params : params // ignore: cast_nullable_to_non_nullable
as LeaveBalanceFilterReq,
  ));
}


}

// dart format on
