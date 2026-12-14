// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'session_event.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$SessionEvent {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is SessionEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'SessionEvent()';
}


}

/// @nodoc
class $SessionEventCopyWith<$Res>  {
$SessionEventCopyWith(SessionEvent _, $Res Function(SessionEvent) __);
}


/// Adds pattern-matching-related methods to [SessionEvent].
extension SessionEventPatterns on SessionEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _Create value)?  create,TResult Function( _Delete value)?  delete,TResult Function( _FindCompanyCode value)?  findCompanyCode,TResult Function( _ForgotPassword value)?  forgotPassword,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Create() when create != null:
return create(_that);case _Delete() when delete != null:
return delete(_that);case _FindCompanyCode() when findCompanyCode != null:
return findCompanyCode(_that);case _ForgotPassword() when forgotPassword != null:
return forgotPassword(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _Create value)  create,required TResult Function( _Delete value)  delete,required TResult Function( _FindCompanyCode value)  findCompanyCode,required TResult Function( _ForgotPassword value)  forgotPassword,}){
final _that = this;
switch (_that) {
case _Create():
return create(_that);case _Delete():
return delete(_that);case _FindCompanyCode():
return findCompanyCode(_that);case _ForgotPassword():
return forgotPassword(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _Create value)?  create,TResult? Function( _Delete value)?  delete,TResult? Function( _FindCompanyCode value)?  findCompanyCode,TResult? Function( _ForgotPassword value)?  forgotPassword,}){
final _that = this;
switch (_that) {
case _Create() when create != null:
return create(_that);case _Delete() when delete != null:
return delete(_that);case _FindCompanyCode() when findCompanyCode != null:
return findCompanyCode(_that);case _ForgotPassword() when forgotPassword != null:
return forgotPassword(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( SessionCreateReq data)?  create,TResult Function()?  delete,TResult Function()?  findCompanyCode,TResult Function( PasswordForgotReq data)?  forgotPassword,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Create() when create != null:
return create(_that.data);case _Delete() when delete != null:
return delete();case _FindCompanyCode() when findCompanyCode != null:
return findCompanyCode();case _ForgotPassword() when forgotPassword != null:
return forgotPassword(_that.data);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( SessionCreateReq data)  create,required TResult Function()  delete,required TResult Function()  findCompanyCode,required TResult Function( PasswordForgotReq data)  forgotPassword,}) {final _that = this;
switch (_that) {
case _Create():
return create(_that.data);case _Delete():
return delete();case _FindCompanyCode():
return findCompanyCode();case _ForgotPassword():
return forgotPassword(_that.data);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( SessionCreateReq data)?  create,TResult? Function()?  delete,TResult? Function()?  findCompanyCode,TResult? Function( PasswordForgotReq data)?  forgotPassword,}) {final _that = this;
switch (_that) {
case _Create() when create != null:
return create(_that.data);case _Delete() when delete != null:
return delete();case _FindCompanyCode() when findCompanyCode != null:
return findCompanyCode();case _ForgotPassword() when forgotPassword != null:
return forgotPassword(_that.data);case _:
  return null;

}
}

}

/// @nodoc


class _Create implements SessionEvent {
  const _Create({required this.data});
  

 final  SessionCreateReq data;

/// Create a copy of SessionEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CreateCopyWith<_Create> get copyWith => __$CreateCopyWithImpl<_Create>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Create&&(identical(other.data, data) || other.data == data));
}


@override
int get hashCode {
    return Object.hash(runtimeType,data);
}

@override
String toString() {
    return 'SessionEvent.create(data: $data)';
}


}

/// @nodoc
abstract mixin class _$CreateCopyWith<$Res> implements $SessionEventCopyWith<$Res> {
  factory _$CreateCopyWith(_Create value, $Res Function(_Create) _then) = __$CreateCopyWithImpl;
@useResult
$Res call({
 SessionCreateReq data
});




}
/// @nodoc
class __$CreateCopyWithImpl<$Res>
    implements _$CreateCopyWith<$Res> {
  __$CreateCopyWithImpl(this._self, this._then);

  final _Create _self;
  final $Res Function(_Create) _then;

/// Create a copy of SessionEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? data = null,}) {
  return _then(_Create(
data: null == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as SessionCreateReq,
  ));
}


}

/// @nodoc


class _Delete implements SessionEvent {
  const _Delete();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Delete);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'SessionEvent.delete()';
}


}




/// @nodoc


class _FindCompanyCode implements SessionEvent {
  const _FindCompanyCode();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _FindCompanyCode);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'SessionEvent.findCompanyCode()';
}


}




/// @nodoc


class _ForgotPassword implements SessionEvent {
  const _ForgotPassword({required this.data});
  

 final  PasswordForgotReq data;

/// Create a copy of SessionEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ForgotPasswordCopyWith<_ForgotPassword> get copyWith => __$ForgotPasswordCopyWithImpl<_ForgotPassword>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ForgotPassword&&(identical(other.data, data) || other.data == data));
}


@override
int get hashCode {
    return Object.hash(runtimeType,data);
}

@override
String toString() {
    return 'SessionEvent.forgotPassword(data: $data)';
}


}

/// @nodoc
abstract mixin class _$ForgotPasswordCopyWith<$Res> implements $SessionEventCopyWith<$Res> {
  factory _$ForgotPasswordCopyWith(_ForgotPassword value, $Res Function(_ForgotPassword) _then) = __$ForgotPasswordCopyWithImpl;
@useResult
$Res call({
 PasswordForgotReq data
});




}
/// @nodoc
class __$ForgotPasswordCopyWithImpl<$Res>
    implements _$ForgotPasswordCopyWith<$Res> {
  __$ForgotPasswordCopyWithImpl(this._self, this._then);

  final _ForgotPassword _self;
  final $Res Function(_ForgotPassword) _then;

/// Create a copy of SessionEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? data = null,}) {
  return _then(_ForgotPassword(
data: null == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as PasswordForgotReq,
  ));
}


}

// dart format on
