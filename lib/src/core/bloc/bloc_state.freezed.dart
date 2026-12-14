// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'bloc_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$BlocState<T,V> {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is BlocState<T, V>);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'BlocState<$T, $V>()';
}


}

/// @nodoc
class $BlocStateCopyWith<T,V,$Res>  {
$BlocStateCopyWith(BlocState<T, V> _, $Res Function(BlocState<T, V>) __);
}


/// Adds pattern-matching-related methods to [BlocState].
extension BlocStatePatterns<T,V> on BlocState<T, V> {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _Initial<T, V> value)?  initial,TResult Function( _Loading<T, V> value)?  loading,TResult Function( _Success<T, V> value)?  success,TResult Function( _Error<T, V> value)?  error,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial(_that);case _Loading() when loading != null:
return loading(_that);case _Success() when success != null:
return success(_that);case _Error() when error != null:
return error(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _Initial<T, V> value)  initial,required TResult Function( _Loading<T, V> value)  loading,required TResult Function( _Success<T, V> value)  success,required TResult Function( _Error<T, V> value)  error,}){
final _that = this;
switch (_that) {
case _Initial():
return initial(_that);case _Loading():
return loading(_that);case _Success():
return success(_that);case _Error():
return error(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _Initial<T, V> value)?  initial,TResult? Function( _Loading<T, V> value)?  loading,TResult? Function( _Success<T, V> value)?  success,TResult? Function( _Error<T, V> value)?  error,}){
final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial(_that);case _Loading() when loading != null:
return loading(_that);case _Success() when success != null:
return success(_that);case _Error() when error != null:
return error(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  initial,TResult Function()?  loading,TResult Function( T? data,  V event)?  success,TResult Function( AppError error)?  error,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial();case _Loading() when loading != null:
return loading();case _Success() when success != null:
return success(_that.data,_that.event);case _Error() when error != null:
return error(_that.error);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  initial,required TResult Function()  loading,required TResult Function( T? data,  V event)  success,required TResult Function( AppError error)  error,}) {final _that = this;
switch (_that) {
case _Initial():
return initial();case _Loading():
return loading();case _Success():
return success(_that.data,_that.event);case _Error():
return error(_that.error);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  initial,TResult? Function()?  loading,TResult? Function( T? data,  V event)?  success,TResult? Function( AppError error)?  error,}) {final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial();case _Loading() when loading != null:
return loading();case _Success() when success != null:
return success(_that.data,_that.event);case _Error() when error != null:
return error(_that.error);case _:
  return null;

}
}

}

/// @nodoc


class _Initial<T,V> implements BlocState<T, V> {
  const _Initial();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Initial<T, V>);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'BlocState<$T, $V>.initial()';
}


}




/// @nodoc


class _Loading<T,V> implements BlocState<T, V> {
  const _Loading();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Loading<T, V>);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'BlocState<$T, $V>.loading()';
}


}




/// @nodoc


class _Success<T,V> implements BlocState<T, V> {
  const _Success({this.data, required this.event});
  

 final  T? data;
 final  V event;

/// Create a copy of BlocState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SuccessCopyWith<T, V, _Success<T, V>> get copyWith => __$SuccessCopyWithImpl<T, V, _Success<T, V>>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Success<T, V>&&const DeepCollectionEquality().equals(other.data, data)&&const DeepCollectionEquality().equals(other.event, event));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(data),const DeepCollectionEquality().hash(event));
}

@override
String toString() {
    return 'BlocState<$T, $V>.success(data: $data, event: $event)';
}


}

/// @nodoc
abstract mixin class _$SuccessCopyWith<T,V,$Res> implements $BlocStateCopyWith<T, V, $Res> {
  factory _$SuccessCopyWith(_Success<T, V> value, $Res Function(_Success<T, V>) _then) = __$SuccessCopyWithImpl;
@useResult
$Res call({
 T? data, V event
});




}
/// @nodoc
class __$SuccessCopyWithImpl<T,V,$Res>
    implements _$SuccessCopyWith<T, V, $Res> {
  __$SuccessCopyWithImpl(this._self, this._then);

  final _Success<T, V> _self;
  final $Res Function(_Success<T, V>) _then;

/// Create a copy of BlocState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? data = freezed,Object? event = freezed,}) {
  return _then(_Success<T, V>(
data: freezed == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as T?,event: freezed == event ? _self.event : event // ignore: cast_nullable_to_non_nullable
as V,
  ));
}


}

/// @nodoc


class _Error<T,V> implements BlocState<T, V> {
  const _Error(this.error);
  

 final  AppError error;

/// Create a copy of BlocState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ErrorCopyWith<T, V, _Error<T, V>> get copyWith => __$ErrorCopyWithImpl<T, V, _Error<T, V>>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Error<T, V>&&(identical(other.error, error) || other.error == error));
}


@override
int get hashCode {
    return Object.hash(runtimeType,error);
}

@override
String toString() {
    return 'BlocState<$T, $V>.error(error: $error)';
}


}

/// @nodoc
abstract mixin class _$ErrorCopyWith<T,V,$Res> implements $BlocStateCopyWith<T, V, $Res> {
  factory _$ErrorCopyWith(_Error<T, V> value, $Res Function(_Error<T, V>) _then) = __$ErrorCopyWithImpl;
@useResult
$Res call({
 AppError error
});




}
/// @nodoc
class __$ErrorCopyWithImpl<T,V,$Res>
    implements _$ErrorCopyWith<T, V, $Res> {
  __$ErrorCopyWithImpl(this._self, this._then);

  final _Error<T, V> _self;
  final $Res Function(_Error<T, V>) _then;

/// Create a copy of BlocState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? error = null,}) {
  return _then(_Error<T, V>(
null == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as AppError,
  ));
}


}

// dart format on
