// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'notification_event.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$NotificationEvent {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is NotificationEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'NotificationEvent()';
}


}

/// @nodoc
class $NotificationEventCopyWith<$Res>  {
$NotificationEventCopyWith(NotificationEvent _, $Res Function(NotificationEvent) __);
}


/// Adds pattern-matching-related methods to [NotificationEvent].
extension NotificationEventPatterns on NotificationEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _FindByFilter value)?  findByFilter,TResult Function( _FindUnreadCount value)?  findUnreadCount,TResult Function( _Read value)?  read,TResult Function( _ReadAll value)?  readAll,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _FindByFilter() when findByFilter != null:
return findByFilter(_that);case _FindUnreadCount() when findUnreadCount != null:
return findUnreadCount(_that);case _Read() when read != null:
return read(_that);case _ReadAll() when readAll != null:
return readAll(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _FindByFilter value)  findByFilter,required TResult Function( _FindUnreadCount value)  findUnreadCount,required TResult Function( _Read value)  read,required TResult Function( _ReadAll value)  readAll,}){
final _that = this;
switch (_that) {
case _FindByFilter():
return findByFilter(_that);case _FindUnreadCount():
return findUnreadCount(_that);case _Read():
return read(_that);case _ReadAll():
return readAll(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _FindByFilter value)?  findByFilter,TResult? Function( _FindUnreadCount value)?  findUnreadCount,TResult? Function( _Read value)?  read,TResult? Function( _ReadAll value)?  readAll,}){
final _that = this;
switch (_that) {
case _FindByFilter() when findByFilter != null:
return findByFilter(_that);case _FindUnreadCount() when findUnreadCount != null:
return findUnreadCount(_that);case _Read() when read != null:
return read(_that);case _ReadAll() when readAll != null:
return readAll(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( NotificationFilterReq params)?  findByFilter,TResult Function()?  findUnreadCount,TResult Function( String id)?  read,TResult Function()?  readAll,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _FindByFilter() when findByFilter != null:
return findByFilter(_that.params);case _FindUnreadCount() when findUnreadCount != null:
return findUnreadCount();case _Read() when read != null:
return read(_that.id);case _ReadAll() when readAll != null:
return readAll();case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( NotificationFilterReq params)  findByFilter,required TResult Function()  findUnreadCount,required TResult Function( String id)  read,required TResult Function()  readAll,}) {final _that = this;
switch (_that) {
case _FindByFilter():
return findByFilter(_that.params);case _FindUnreadCount():
return findUnreadCount();case _Read():
return read(_that.id);case _ReadAll():
return readAll();}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( NotificationFilterReq params)?  findByFilter,TResult? Function()?  findUnreadCount,TResult? Function( String id)?  read,TResult? Function()?  readAll,}) {final _that = this;
switch (_that) {
case _FindByFilter() when findByFilter != null:
return findByFilter(_that.params);case _FindUnreadCount() when findUnreadCount != null:
return findUnreadCount();case _Read() when read != null:
return read(_that.id);case _ReadAll() when readAll != null:
return readAll();case _:
  return null;

}
}

}

/// @nodoc


class _FindByFilter implements NotificationEvent {
  const _FindByFilter({required this.params});
  

 final  NotificationFilterReq params;

/// Create a copy of NotificationEvent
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
    return 'NotificationEvent.findByFilter(params: $params)';
}


}

/// @nodoc
abstract mixin class _$FindByFilterCopyWith<$Res> implements $NotificationEventCopyWith<$Res> {
  factory _$FindByFilterCopyWith(_FindByFilter value, $Res Function(_FindByFilter) _then) = __$FindByFilterCopyWithImpl;
@useResult
$Res call({
 NotificationFilterReq params
});




}
/// @nodoc
class __$FindByFilterCopyWithImpl<$Res>
    implements _$FindByFilterCopyWith<$Res> {
  __$FindByFilterCopyWithImpl(this._self, this._then);

  final _FindByFilter _self;
  final $Res Function(_FindByFilter) _then;

/// Create a copy of NotificationEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? params = null,}) {
  return _then(_FindByFilter(
params: null == params ? _self.params : params // ignore: cast_nullable_to_non_nullable
as NotificationFilterReq,
  ));
}


}

/// @nodoc


class _FindUnreadCount implements NotificationEvent {
  const _FindUnreadCount();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _FindUnreadCount);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'NotificationEvent.findUnreadCount()';
}


}




/// @nodoc


class _Read implements NotificationEvent {
  const _Read({required this.id});
  

 final  String id;

/// Create a copy of NotificationEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ReadCopyWith<_Read> get copyWith => __$ReadCopyWithImpl<_Read>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Read&&(identical(other.id, id) || other.id == id));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id);
}

@override
String toString() {
    return 'NotificationEvent.read(id: $id)';
}


}

/// @nodoc
abstract mixin class _$ReadCopyWith<$Res> implements $NotificationEventCopyWith<$Res> {
  factory _$ReadCopyWith(_Read value, $Res Function(_Read) _then) = __$ReadCopyWithImpl;
@useResult
$Res call({
 String id
});




}
/// @nodoc
class __$ReadCopyWithImpl<$Res>
    implements _$ReadCopyWith<$Res> {
  __$ReadCopyWithImpl(this._self, this._then);

  final _Read _self;
  final $Res Function(_Read) _then;

/// Create a copy of NotificationEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? id = null,}) {
  return _then(_Read(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _ReadAll implements NotificationEvent {
  const _ReadAll();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ReadAll);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'NotificationEvent.readAll()';
}


}




// dart format on
