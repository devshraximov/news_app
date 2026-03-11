// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'paged_value_notifier.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$PagedValue<Key,Value> {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PagedValue<Key, Value>);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'PagedValue<$Key, $Value>()';
}


}

/// @nodoc
class $PagedValueCopyWith<Key,Value,$Res>  {
$PagedValueCopyWith(PagedValue<Key, Value> _, $Res Function(PagedValue<Key, Value>) __);
}


/// Adds pattern-matching-related methods to [PagedValue].
extension PagedValuePatterns<Key,Value> on PagedValue<Key, Value> {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( Success<Key, Value> value)?  $default,{TResult Function( Loading<Key, Value> value)?  loading,TResult Function( Error<Key, Value> value)?  error,required TResult orElse(),}){
final _that = this;
switch (_that) {
case Success() when $default != null:
return $default(_that);case Loading() when loading != null:
return loading(_that);case Error() when error != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( Success<Key, Value> value)  $default,{required TResult Function( Loading<Key, Value> value)  loading,required TResult Function( Error<Key, Value> value)  error,}){
final _that = this;
switch (_that) {
case Success():
return $default(_that);case Loading():
return loading(_that);case Error():
return error(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( Success<Key, Value> value)?  $default,{TResult? Function( Loading<Key, Value> value)?  loading,TResult? Function( Error<Key, Value> value)?  error,}){
final _that = this;
switch (_that) {
case Success() when $default != null:
return $default(_that);case Loading() when loading != null:
return loading(_that);case Error() when error != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<Value> items,  Key? nextPageKey,  String? errorMessage)?  $default,{TResult Function()?  loading,TResult Function( String error)?  error,required TResult orElse(),}) {final _that = this;
switch (_that) {
case Success() when $default != null:
return $default(_that.items,_that.nextPageKey,_that.errorMessage);case Loading() when loading != null:
return loading();case Error() when error != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<Value> items,  Key? nextPageKey,  String? errorMessage)  $default,{required TResult Function()  loading,required TResult Function( String error)  error,}) {final _that = this;
switch (_that) {
case Success():
return $default(_that.items,_that.nextPageKey,_that.errorMessage);case Loading():
return loading();case Error():
return error(_that.error);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<Value> items,  Key? nextPageKey,  String? errorMessage)?  $default,{TResult? Function()?  loading,TResult? Function( String error)?  error,}) {final _that = this;
switch (_that) {
case Success() when $default != null:
return $default(_that.items,_that.nextPageKey,_that.errorMessage);case Loading() when loading != null:
return loading();case Error() when error != null:
return error(_that.error);case _:
  return null;

}
}

}

/// @nodoc


class Success<Key,Value> extends PagedValue<Key, Value> {
  const Success({required final  List<Value> items, this.nextPageKey, this.errorMessage}): _items = items,super._();
  

 final  List<Value> _items;
 List<Value> get items {
  if (_items is EqualUnmodifiableListView) return _items;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_items);
}

 final  Key? nextPageKey;
 final  String? errorMessage;

/// Create a copy of PagedValue
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SuccessCopyWith<Key, Value, Success<Key, Value>> get copyWith => _$SuccessCopyWithImpl<Key, Value, Success<Key, Value>>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Success<Key, Value>&&const DeepCollectionEquality().equals(other._items, _items)&&const DeepCollectionEquality().equals(other.nextPageKey, nextPageKey)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_items),const DeepCollectionEquality().hash(nextPageKey),errorMessage);

@override
String toString() {
  return 'PagedValue<$Key, $Value>(items: $items, nextPageKey: $nextPageKey, errorMessage: $errorMessage)';
}


}

/// @nodoc
abstract mixin class $SuccessCopyWith<Key,Value,$Res> implements $PagedValueCopyWith<Key, Value, $Res> {
  factory $SuccessCopyWith(Success<Key, Value> value, $Res Function(Success<Key, Value>) _then) = _$SuccessCopyWithImpl;
@useResult
$Res call({
 List<Value> items, Key? nextPageKey, String? errorMessage
});




}
/// @nodoc
class _$SuccessCopyWithImpl<Key,Value,$Res>
    implements $SuccessCopyWith<Key, Value, $Res> {
  _$SuccessCopyWithImpl(this._self, this._then);

  final Success<Key, Value> _self;
  final $Res Function(Success<Key, Value>) _then;

/// Create a copy of PagedValue
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? items = null,Object? nextPageKey = freezed,Object? errorMessage = freezed,}) {
  return _then(Success<Key, Value>(
items: null == items ? _self._items : items // ignore: cast_nullable_to_non_nullable
as List<Value>,nextPageKey: freezed == nextPageKey ? _self.nextPageKey : nextPageKey // ignore: cast_nullable_to_non_nullable
as Key?,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

/// @nodoc


class Loading<Key,Value> extends PagedValue<Key, Value> {
  const Loading(): super._();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Loading<Key, Value>);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'PagedValue<$Key, $Value>.loading()';
}


}




/// @nodoc


class Error<Key,Value> extends PagedValue<Key, Value> {
  const Error(this.error): super._();
  

 final  String error;

/// Create a copy of PagedValue
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ErrorCopyWith<Key, Value, Error<Key, Value>> get copyWith => _$ErrorCopyWithImpl<Key, Value, Error<Key, Value>>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Error<Key, Value>&&(identical(other.error, error) || other.error == error));
}


@override
int get hashCode => Object.hash(runtimeType,error);

@override
String toString() {
  return 'PagedValue<$Key, $Value>.error(error: $error)';
}


}

/// @nodoc
abstract mixin class $ErrorCopyWith<Key,Value,$Res> implements $PagedValueCopyWith<Key, Value, $Res> {
  factory $ErrorCopyWith(Error<Key, Value> value, $Res Function(Error<Key, Value>) _then) = _$ErrorCopyWithImpl;
@useResult
$Res call({
 String error
});




}
/// @nodoc
class _$ErrorCopyWithImpl<Key,Value,$Res>
    implements $ErrorCopyWith<Key, Value, $Res> {
  _$ErrorCopyWithImpl(this._self, this._then);

  final Error<Key, Value> _self;
  final $Res Function(Error<Key, Value>) _then;

/// Create a copy of PagedValue
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? error = null,}) {
  return _then(Error<Key, Value>(
null == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
