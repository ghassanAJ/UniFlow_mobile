// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'announecement_model_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$AnnounecementModelResponse {

 int get id; String get title; String get description;@JsonKey(name: 'published_at') String get createdAt;@JsonKey(name: 'image_url') String get imageUrl;
/// Create a copy of AnnounecementModelResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AnnounecementModelResponseCopyWith<AnnounecementModelResponse> get copyWith => _$AnnounecementModelResponseCopyWithImpl<AnnounecementModelResponse>(this as AnnounecementModelResponse, _$identity);

  /// Serializes this AnnounecementModelResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AnnounecementModelResponse&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.description, description) || other.description == description)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.imageUrl, imageUrl) || other.imageUrl == imageUrl));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,title,description,createdAt,imageUrl);

@override
String toString() {
  return 'AnnounecementModelResponse(id: $id, title: $title, description: $description, createdAt: $createdAt, imageUrl: $imageUrl)';
}


}

/// @nodoc
abstract mixin class $AnnounecementModelResponseCopyWith<$Res>  {
  factory $AnnounecementModelResponseCopyWith(AnnounecementModelResponse value, $Res Function(AnnounecementModelResponse) _then) = _$AnnounecementModelResponseCopyWithImpl;
@useResult
$Res call({
 int id, String title, String description,@JsonKey(name: 'published_at') String createdAt,@JsonKey(name: 'image_url') String imageUrl
});




}
/// @nodoc
class _$AnnounecementModelResponseCopyWithImpl<$Res>
    implements $AnnounecementModelResponseCopyWith<$Res> {
  _$AnnounecementModelResponseCopyWithImpl(this._self, this._then);

  final AnnounecementModelResponse _self;
  final $Res Function(AnnounecementModelResponse) _then;

/// Create a copy of AnnounecementModelResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? title = null,Object? description = null,Object? createdAt = null,Object? imageUrl = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as String,imageUrl: null == imageUrl ? _self.imageUrl : imageUrl // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [AnnounecementModelResponse].
extension AnnounecementModelResponsePatterns on AnnounecementModelResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AnnounecementModelResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AnnounecementModelResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AnnounecementModelResponse value)  $default,){
final _that = this;
switch (_that) {
case _AnnounecementModelResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AnnounecementModelResponse value)?  $default,){
final _that = this;
switch (_that) {
case _AnnounecementModelResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String title,  String description, @JsonKey(name: 'published_at')  String createdAt, @JsonKey(name: 'image_url')  String imageUrl)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AnnounecementModelResponse() when $default != null:
return $default(_that.id,_that.title,_that.description,_that.createdAt,_that.imageUrl);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String title,  String description, @JsonKey(name: 'published_at')  String createdAt, @JsonKey(name: 'image_url')  String imageUrl)  $default,) {final _that = this;
switch (_that) {
case _AnnounecementModelResponse():
return $default(_that.id,_that.title,_that.description,_that.createdAt,_that.imageUrl);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String title,  String description, @JsonKey(name: 'published_at')  String createdAt, @JsonKey(name: 'image_url')  String imageUrl)?  $default,) {final _that = this;
switch (_that) {
case _AnnounecementModelResponse() when $default != null:
return $default(_that.id,_that.title,_that.description,_that.createdAt,_that.imageUrl);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AnnounecementModelResponse implements AnnounecementModelResponse {
  const _AnnounecementModelResponse({required this.id, required this.title, required this.description, @JsonKey(name: 'published_at') required this.createdAt, @JsonKey(name: 'image_url') required this.imageUrl});
  factory _AnnounecementModelResponse.fromJson(Map<String, dynamic> json) => _$AnnounecementModelResponseFromJson(json);

@override final  int id;
@override final  String title;
@override final  String description;
@override@JsonKey(name: 'published_at') final  String createdAt;
@override@JsonKey(name: 'image_url') final  String imageUrl;

/// Create a copy of AnnounecementModelResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AnnounecementModelResponseCopyWith<_AnnounecementModelResponse> get copyWith => __$AnnounecementModelResponseCopyWithImpl<_AnnounecementModelResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AnnounecementModelResponseToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AnnounecementModelResponse&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.description, description) || other.description == description)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.imageUrl, imageUrl) || other.imageUrl == imageUrl));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,title,description,createdAt,imageUrl);

@override
String toString() {
  return 'AnnounecementModelResponse(id: $id, title: $title, description: $description, createdAt: $createdAt, imageUrl: $imageUrl)';
}


}

/// @nodoc
abstract mixin class _$AnnounecementModelResponseCopyWith<$Res> implements $AnnounecementModelResponseCopyWith<$Res> {
  factory _$AnnounecementModelResponseCopyWith(_AnnounecementModelResponse value, $Res Function(_AnnounecementModelResponse) _then) = __$AnnounecementModelResponseCopyWithImpl;
@override @useResult
$Res call({
 int id, String title, String description,@JsonKey(name: 'published_at') String createdAt,@JsonKey(name: 'image_url') String imageUrl
});




}
/// @nodoc
class __$AnnounecementModelResponseCopyWithImpl<$Res>
    implements _$AnnounecementModelResponseCopyWith<$Res> {
  __$AnnounecementModelResponseCopyWithImpl(this._self, this._then);

  final _AnnounecementModelResponse _self;
  final $Res Function(_AnnounecementModelResponse) _then;

/// Create a copy of AnnounecementModelResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? title = null,Object? description = null,Object? createdAt = null,Object? imageUrl = null,}) {
  return _then(_AnnounecementModelResponse(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as String,imageUrl: null == imageUrl ? _self.imageUrl : imageUrl // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
