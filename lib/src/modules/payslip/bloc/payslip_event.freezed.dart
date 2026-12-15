// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'payslip_event.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$PayslipEvent {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is PayslipEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'PayslipEvent()';
}


}

/// @nodoc
class $PayslipEventCopyWith<$Res>  {
$PayslipEventCopyWith(PayslipEvent _, $Res Function(PayslipEvent) __);
}


/// Adds pattern-matching-related methods to [PayslipEvent].
extension PayslipEventPatterns on PayslipEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _FindByFilter value)?  findByFilter,TResult Function( _FindByID value)?  findByID,TResult Function( _Download value)?  download,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _FindByFilter() when findByFilter != null:
return findByFilter(_that);case _FindByID() when findByID != null:
return findByID(_that);case _Download() when download != null:
return download(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _FindByFilter value)  findByFilter,required TResult Function( _FindByID value)  findByID,required TResult Function( _Download value)  download,}){
final _that = this;
switch (_that) {
case _FindByFilter():
return findByFilter(_that);case _FindByID():
return findByID(_that);case _Download():
return download(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _FindByFilter value)?  findByFilter,TResult? Function( _FindByID value)?  findByID,TResult? Function( _Download value)?  download,}){
final _that = this;
switch (_that) {
case _FindByFilter() when findByFilter != null:
return findByFilter(_that);case _FindByID() when findByID != null:
return findByID(_that);case _Download() when download != null:
return download(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( PayslipFilterReq params)?  findByFilter,TResult Function( String id)?  findByID,TResult Function( String id,  PayslipDownloadDto data)?  download,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _FindByFilter() when findByFilter != null:
return findByFilter(_that.params);case _FindByID() when findByID != null:
return findByID(_that.id);case _Download() when download != null:
return download(_that.id,_that.data);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( PayslipFilterReq params)  findByFilter,required TResult Function( String id)  findByID,required TResult Function( String id,  PayslipDownloadDto data)  download,}) {final _that = this;
switch (_that) {
case _FindByFilter():
return findByFilter(_that.params);case _FindByID():
return findByID(_that.id);case _Download():
return download(_that.id,_that.data);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( PayslipFilterReq params)?  findByFilter,TResult? Function( String id)?  findByID,TResult? Function( String id,  PayslipDownloadDto data)?  download,}) {final _that = this;
switch (_that) {
case _FindByFilter() when findByFilter != null:
return findByFilter(_that.params);case _FindByID() when findByID != null:
return findByID(_that.id);case _Download() when download != null:
return download(_that.id,_that.data);case _:
  return null;

}
}

}

/// @nodoc


class _FindByFilter implements PayslipEvent {
  const _FindByFilter({required this.params});
  

 final  PayslipFilterReq params;

/// Create a copy of PayslipEvent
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
    return 'PayslipEvent.findByFilter(params: $params)';
}


}

/// @nodoc
abstract mixin class _$FindByFilterCopyWith<$Res> implements $PayslipEventCopyWith<$Res> {
  factory _$FindByFilterCopyWith(_FindByFilter value, $Res Function(_FindByFilter) _then) = __$FindByFilterCopyWithImpl;
@useResult
$Res call({
 PayslipFilterReq params
});




}
/// @nodoc
class __$FindByFilterCopyWithImpl<$Res>
    implements _$FindByFilterCopyWith<$Res> {
  __$FindByFilterCopyWithImpl(this._self, this._then);

  final _FindByFilter _self;
  final $Res Function(_FindByFilter) _then;

/// Create a copy of PayslipEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? params = null,}) {
  return _then(_FindByFilter(
params: null == params ? _self.params : params // ignore: cast_nullable_to_non_nullable
as PayslipFilterReq,
  ));
}


}

/// @nodoc


class _FindByID implements PayslipEvent {
  const _FindByID({required this.id});
  

 final  String id;

/// Create a copy of PayslipEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FindByIDCopyWith<_FindByID> get copyWith => __$FindByIDCopyWithImpl<_FindByID>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _FindByID&&(identical(other.id, id) || other.id == id));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id);
}

@override
String toString() {
    return 'PayslipEvent.findByID(id: $id)';
}


}

/// @nodoc
abstract mixin class _$FindByIDCopyWith<$Res> implements $PayslipEventCopyWith<$Res> {
  factory _$FindByIDCopyWith(_FindByID value, $Res Function(_FindByID) _then) = __$FindByIDCopyWithImpl;
@useResult
$Res call({
 String id
});




}
/// @nodoc
class __$FindByIDCopyWithImpl<$Res>
    implements _$FindByIDCopyWith<$Res> {
  __$FindByIDCopyWithImpl(this._self, this._then);

  final _FindByID _self;
  final $Res Function(_FindByID) _then;

/// Create a copy of PayslipEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? id = null,}) {
  return _then(_FindByID(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _Download implements PayslipEvent {
  const _Download({required this.id, required this.data});
  

 final  String id;
 final  PayslipDownloadDto data;

/// Create a copy of PayslipEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DownloadCopyWith<_Download> get copyWith => __$DownloadCopyWithImpl<_Download>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Download&&(identical(other.id, id) || other.id == id)&&(identical(other.data, data) || other.data == data));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,data);
}

@override
String toString() {
    return 'PayslipEvent.download(id: $id, data: $data)';
}


}

/// @nodoc
abstract mixin class _$DownloadCopyWith<$Res> implements $PayslipEventCopyWith<$Res> {
  factory _$DownloadCopyWith(_Download value, $Res Function(_Download) _then) = __$DownloadCopyWithImpl;
@useResult
$Res call({
 String id, PayslipDownloadDto data
});




}
/// @nodoc
class __$DownloadCopyWithImpl<$Res>
    implements _$DownloadCopyWith<$Res> {
  __$DownloadCopyWithImpl(this._self, this._then);

  final _Download _self;
  final $Res Function(_Download) _then;

/// Create a copy of PayslipEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? id = null,Object? data = null,}) {
  return _then(_Download(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,data: null == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as PayslipDownloadDto,
  ));
}


}

// dart format on
