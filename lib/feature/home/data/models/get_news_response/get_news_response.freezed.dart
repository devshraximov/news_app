// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'get_news_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$GetNewsResponse {

 String? get status; int? get totalResults; List<NewsModel>? get articles;
/// Create a copy of GetNewsResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GetNewsResponseCopyWith<GetNewsResponse> get copyWith => _$GetNewsResponseCopyWithImpl<GetNewsResponse>(this as GetNewsResponse, _$identity);

  /// Serializes this GetNewsResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GetNewsResponse&&(identical(other.status, status) || other.status == status)&&(identical(other.totalResults, totalResults) || other.totalResults == totalResults)&&const DeepCollectionEquality().equals(other.articles, articles));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,status,totalResults,const DeepCollectionEquality().hash(articles));

@override
String toString() {
  return 'GetNewsResponse(status: $status, totalResults: $totalResults, articles: $articles)';
}


}

/// @nodoc
abstract mixin class $GetNewsResponseCopyWith<$Res>  {
  factory $GetNewsResponseCopyWith(GetNewsResponse value, $Res Function(GetNewsResponse) _then) = _$GetNewsResponseCopyWithImpl;
@useResult
$Res call({
 String? status, int? totalResults, List<NewsModel>? articles
});




}
/// @nodoc
class _$GetNewsResponseCopyWithImpl<$Res>
    implements $GetNewsResponseCopyWith<$Res> {
  _$GetNewsResponseCopyWithImpl(this._self, this._then);

  final GetNewsResponse _self;
  final $Res Function(GetNewsResponse) _then;

/// Create a copy of GetNewsResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? status = freezed,Object? totalResults = freezed,Object? articles = freezed,}) {
  return _then(_self.copyWith(
status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String?,totalResults: freezed == totalResults ? _self.totalResults : totalResults // ignore: cast_nullable_to_non_nullable
as int?,articles: freezed == articles ? _self.articles : articles // ignore: cast_nullable_to_non_nullable
as List<NewsModel>?,
  ));
}

}


/// Adds pattern-matching-related methods to [GetNewsResponse].
extension GetNewsResponsePatterns on GetNewsResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _GetNewsResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _GetNewsResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _GetNewsResponse value)  $default,){
final _that = this;
switch (_that) {
case _GetNewsResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _GetNewsResponse value)?  $default,){
final _that = this;
switch (_that) {
case _GetNewsResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? status,  int? totalResults,  List<NewsModel>? articles)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _GetNewsResponse() when $default != null:
return $default(_that.status,_that.totalResults,_that.articles);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? status,  int? totalResults,  List<NewsModel>? articles)  $default,) {final _that = this;
switch (_that) {
case _GetNewsResponse():
return $default(_that.status,_that.totalResults,_that.articles);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? status,  int? totalResults,  List<NewsModel>? articles)?  $default,) {final _that = this;
switch (_that) {
case _GetNewsResponse() when $default != null:
return $default(_that.status,_that.totalResults,_that.articles);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _GetNewsResponse implements GetNewsResponse {
  const _GetNewsResponse({this.status, this.totalResults, final  List<NewsModel>? articles}): _articles = articles;
  factory _GetNewsResponse.fromJson(Map<String, dynamic> json) => _$GetNewsResponseFromJson(json);

@override final  String? status;
@override final  int? totalResults;
 final  List<NewsModel>? _articles;
@override List<NewsModel>? get articles {
  final value = _articles;
  if (value == null) return null;
  if (_articles is EqualUnmodifiableListView) return _articles;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}


/// Create a copy of GetNewsResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$GetNewsResponseCopyWith<_GetNewsResponse> get copyWith => __$GetNewsResponseCopyWithImpl<_GetNewsResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$GetNewsResponseToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _GetNewsResponse&&(identical(other.status, status) || other.status == status)&&(identical(other.totalResults, totalResults) || other.totalResults == totalResults)&&const DeepCollectionEquality().equals(other._articles, _articles));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,status,totalResults,const DeepCollectionEquality().hash(_articles));

@override
String toString() {
  return 'GetNewsResponse(status: $status, totalResults: $totalResults, articles: $articles)';
}


}

/// @nodoc
abstract mixin class _$GetNewsResponseCopyWith<$Res> implements $GetNewsResponseCopyWith<$Res> {
  factory _$GetNewsResponseCopyWith(_GetNewsResponse value, $Res Function(_GetNewsResponse) _then) = __$GetNewsResponseCopyWithImpl;
@override @useResult
$Res call({
 String? status, int? totalResults, List<NewsModel>? articles
});




}
/// @nodoc
class __$GetNewsResponseCopyWithImpl<$Res>
    implements _$GetNewsResponseCopyWith<$Res> {
  __$GetNewsResponseCopyWithImpl(this._self, this._then);

  final _GetNewsResponse _self;
  final $Res Function(_GetNewsResponse) _then;

/// Create a copy of GetNewsResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? status = freezed,Object? totalResults = freezed,Object? articles = freezed,}) {
  return _then(_GetNewsResponse(
status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String?,totalResults: freezed == totalResults ? _self.totalResults : totalResults // ignore: cast_nullable_to_non_nullable
as int?,articles: freezed == articles ? _self._articles : articles // ignore: cast_nullable_to_non_nullable
as List<NewsModel>?,
  ));
}


}

// dart format on
