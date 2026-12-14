// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'leave_event.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$LeaveEvent {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is LeaveEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'LeaveEvent()';
}


}

/// @nodoc
class $LeaveEventCopyWith<$Res>  {
$LeaveEventCopyWith(LeaveEvent _, $Res Function(LeaveEvent) __);
}


/// Adds pattern-matching-related methods to [LeaveEvent].
extension LeaveEventPatterns on LeaveEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _FindByFilter value)?  findByFilter,TResult Function( _FindByID value)?  findByID,TResult Function( _Create value)?  create,TResult Function( _Cancel value)?  cancel,TResult Function( _DownloadAttachment value)?  downloadAttachment,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _FindByFilter() when findByFilter != null:
return findByFilter(_that);case _FindByID() when findByID != null:
return findByID(_that);case _Create() when create != null:
return create(_that);case _Cancel() when cancel != null:
return cancel(_that);case _DownloadAttachment() when downloadAttachment != null:
return downloadAttachment(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _FindByFilter value)  findByFilter,required TResult Function( _FindByID value)  findByID,required TResult Function( _Create value)  create,required TResult Function( _Cancel value)  cancel,required TResult Function( _DownloadAttachment value)  downloadAttachment,}){
final _that = this;
switch (_that) {
case _FindByFilter():
return findByFilter(_that);case _FindByID():
return findByID(_that);case _Create():
return create(_that);case _Cancel():
return cancel(_that);case _DownloadAttachment():
return downloadAttachment(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _FindByFilter value)?  findByFilter,TResult? Function( _FindByID value)?  findByID,TResult? Function( _Create value)?  create,TResult? Function( _Cancel value)?  cancel,TResult? Function( _DownloadAttachment value)?  downloadAttachment,}){
final _that = this;
switch (_that) {
case _FindByFilter() when findByFilter != null:
return findByFilter(_that);case _FindByID() when findByID != null:
return findByID(_that);case _Create() when create != null:
return create(_that);case _Cancel() when cancel != null:
return cancel(_that);case _DownloadAttachment() when downloadAttachment != null:
return downloadAttachment(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( LeaveRequestFilterReq params)?  findByFilter,TResult Function( String id)?  findByID,TResult Function( LeaveRequestCreateReq data)?  create,TResult Function( String id)?  cancel,TResult Function( String id,  String name)?  downloadAttachment,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _FindByFilter() when findByFilter != null:
return findByFilter(_that.params);case _FindByID() when findByID != null:
return findByID(_that.id);case _Create() when create != null:
return create(_that.data);case _Cancel() when cancel != null:
return cancel(_that.id);case _DownloadAttachment() when downloadAttachment != null:
return downloadAttachment(_that.id,_that.name);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( LeaveRequestFilterReq params)  findByFilter,required TResult Function( String id)  findByID,required TResult Function( LeaveRequestCreateReq data)  create,required TResult Function( String id)  cancel,required TResult Function( String id,  String name)  downloadAttachment,}) {final _that = this;
switch (_that) {
case _FindByFilter():
return findByFilter(_that.params);case _FindByID():
return findByID(_that.id);case _Create():
return create(_that.data);case _Cancel():
return cancel(_that.id);case _DownloadAttachment():
return downloadAttachment(_that.id,_that.name);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( LeaveRequestFilterReq params)?  findByFilter,TResult? Function( String id)?  findByID,TResult? Function( LeaveRequestCreateReq data)?  create,TResult? Function( String id)?  cancel,TResult? Function( String id,  String name)?  downloadAttachment,}) {final _that = this;
switch (_that) {
case _FindByFilter() when findByFilter != null:
return findByFilter(_that.params);case _FindByID() when findByID != null:
return findByID(_that.id);case _Create() when create != null:
return create(_that.data);case _Cancel() when cancel != null:
return cancel(_that.id);case _DownloadAttachment() when downloadAttachment != null:
return downloadAttachment(_that.id,_that.name);case _:
  return null;

}
}

}

/// @nodoc


class _FindByFilter implements LeaveEvent {
  const _FindByFilter({required this.params});
  

 final  LeaveRequestFilterReq params;

/// Create a copy of LeaveEvent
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
    return 'LeaveEvent.findByFilter(params: $params)';
}


}

/// @nodoc
abstract mixin class _$FindByFilterCopyWith<$Res> implements $LeaveEventCopyWith<$Res> {
  factory _$FindByFilterCopyWith(_FindByFilter value, $Res Function(_FindByFilter) _then) = __$FindByFilterCopyWithImpl;
@useResult
$Res call({
 LeaveRequestFilterReq params
});




}
/// @nodoc
class __$FindByFilterCopyWithImpl<$Res>
    implements _$FindByFilterCopyWith<$Res> {
  __$FindByFilterCopyWithImpl(this._self, this._then);

  final _FindByFilter _self;
  final $Res Function(_FindByFilter) _then;

/// Create a copy of LeaveEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? params = null,}) {
  return _then(_FindByFilter(
params: null == params ? _self.params : params // ignore: cast_nullable_to_non_nullable
as LeaveRequestFilterReq,
  ));
}


}

/// @nodoc


class _FindByID implements LeaveEvent {
  const _FindByID({required this.id});
  

 final  String id;

/// Create a copy of LeaveEvent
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
    return 'LeaveEvent.findByID(id: $id)';
}


}

/// @nodoc
abstract mixin class _$FindByIDCopyWith<$Res> implements $LeaveEventCopyWith<$Res> {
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

/// Create a copy of LeaveEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? id = null,}) {
  return _then(_FindByID(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _Create implements LeaveEvent {
  const _Create({required this.data});
  

 final  LeaveRequestCreateReq data;

/// Create a copy of LeaveEvent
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
    return 'LeaveEvent.create(data: $data)';
}


}

/// @nodoc
abstract mixin class _$CreateCopyWith<$Res> implements $LeaveEventCopyWith<$Res> {
  factory _$CreateCopyWith(_Create value, $Res Function(_Create) _then) = __$CreateCopyWithImpl;
@useResult
$Res call({
 LeaveRequestCreateReq data
});




}
/// @nodoc
class __$CreateCopyWithImpl<$Res>
    implements _$CreateCopyWith<$Res> {
  __$CreateCopyWithImpl(this._self, this._then);

  final _Create _self;
  final $Res Function(_Create) _then;

/// Create a copy of LeaveEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? data = null,}) {
  return _then(_Create(
data: null == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as LeaveRequestCreateReq,
  ));
}


}

/// @nodoc


class _Cancel implements LeaveEvent {
  const _Cancel({required this.id});
  

 final  String id;

/// Create a copy of LeaveEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CancelCopyWith<_Cancel> get copyWith => __$CancelCopyWithImpl<_Cancel>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Cancel&&(identical(other.id, id) || other.id == id));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id);
}

@override
String toString() {
    return 'LeaveEvent.cancel(id: $id)';
}


}

/// @nodoc
abstract mixin class _$CancelCopyWith<$Res> implements $LeaveEventCopyWith<$Res> {
  factory _$CancelCopyWith(_Cancel value, $Res Function(_Cancel) _then) = __$CancelCopyWithImpl;
@useResult
$Res call({
 String id
});




}
/// @nodoc
class __$CancelCopyWithImpl<$Res>
    implements _$CancelCopyWith<$Res> {
  __$CancelCopyWithImpl(this._self, this._then);

  final _Cancel _self;
  final $Res Function(_Cancel) _then;

/// Create a copy of LeaveEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? id = null,}) {
  return _then(_Cancel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _DownloadAttachment implements LeaveEvent {
  const _DownloadAttachment({required this.id, required this.name});
  

 final  String id;
 final  String name;

/// Create a copy of LeaveEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DownloadAttachmentCopyWith<_DownloadAttachment> get copyWith => __$DownloadAttachmentCopyWithImpl<_DownloadAttachment>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _DownloadAttachment&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,name);
}

@override
String toString() {
    return 'LeaveEvent.downloadAttachment(id: $id, name: $name)';
}


}

/// @nodoc
abstract mixin class _$DownloadAttachmentCopyWith<$Res> implements $LeaveEventCopyWith<$Res> {
  factory _$DownloadAttachmentCopyWith(_DownloadAttachment value, $Res Function(_DownloadAttachment) _then) = __$DownloadAttachmentCopyWithImpl;
@useResult
$Res call({
 String id, String name
});




}
/// @nodoc
class __$DownloadAttachmentCopyWithImpl<$Res>
    implements _$DownloadAttachmentCopyWith<$Res> {
  __$DownloadAttachmentCopyWithImpl(this._self, this._then);

  final _DownloadAttachment _self;
  final $Res Function(_DownloadAttachment) _then;

/// Create a copy of LeaveEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,}) {
  return _then(_DownloadAttachment(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
