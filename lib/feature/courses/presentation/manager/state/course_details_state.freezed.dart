// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'course_details_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$CourseDetailsState {

 CourseDetailsStatus get status; CourseModel? get course; List<CourseChapterModel> get chapters; bool get isChaptersLoading; String? get error;
/// Create a copy of CourseDetailsState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CourseDetailsStateCopyWith<CourseDetailsState> get copyWith => _$CourseDetailsStateCopyWithImpl<CourseDetailsState>(this as CourseDetailsState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CourseDetailsState&&(identical(other.status, status) || other.status == status)&&(identical(other.course, course) || other.course == course)&&const DeepCollectionEquality().equals(other.chapters, chapters)&&(identical(other.isChaptersLoading, isChaptersLoading) || other.isChaptersLoading == isChaptersLoading)&&(identical(other.error, error) || other.error == error));
}


@override
int get hashCode => Object.hash(runtimeType,status,course,const DeepCollectionEquality().hash(chapters),isChaptersLoading,error);

@override
String toString() {
  return 'CourseDetailsState(status: $status, course: $course, chapters: $chapters, isChaptersLoading: $isChaptersLoading, error: $error)';
}


}

/// @nodoc
abstract mixin class $CourseDetailsStateCopyWith<$Res>  {
  factory $CourseDetailsStateCopyWith(CourseDetailsState value, $Res Function(CourseDetailsState) _then) = _$CourseDetailsStateCopyWithImpl;
@useResult
$Res call({
 CourseDetailsStatus status, CourseModel? course, List<CourseChapterModel> chapters, bool isChaptersLoading, String? error
});


$CourseModelCopyWith<$Res>? get course;

}
/// @nodoc
class _$CourseDetailsStateCopyWithImpl<$Res>
    implements $CourseDetailsStateCopyWith<$Res> {
  _$CourseDetailsStateCopyWithImpl(this._self, this._then);

  final CourseDetailsState _self;
  final $Res Function(CourseDetailsState) _then;

/// Create a copy of CourseDetailsState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? status = null,Object? course = freezed,Object? chapters = null,Object? isChaptersLoading = null,Object? error = freezed,}) {
  return _then(_self.copyWith(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as CourseDetailsStatus,course: freezed == course ? _self.course : course // ignore: cast_nullable_to_non_nullable
as CourseModel?,chapters: null == chapters ? _self.chapters : chapters // ignore: cast_nullable_to_non_nullable
as List<CourseChapterModel>,isChaptersLoading: null == isChaptersLoading ? _self.isChaptersLoading : isChaptersLoading // ignore: cast_nullable_to_non_nullable
as bool,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}
/// Create a copy of CourseDetailsState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CourseModelCopyWith<$Res>? get course {
    if (_self.course == null) {
    return null;
  }

  return $CourseModelCopyWith<$Res>(_self.course!, (value) {
    return _then(_self.copyWith(course: value));
  });
}
}


/// Adds pattern-matching-related methods to [CourseDetailsState].
extension CourseDetailsStatePatterns on CourseDetailsState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CourseDetailsState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CourseDetailsState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CourseDetailsState value)  $default,){
final _that = this;
switch (_that) {
case _CourseDetailsState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CourseDetailsState value)?  $default,){
final _that = this;
switch (_that) {
case _CourseDetailsState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( CourseDetailsStatus status,  CourseModel? course,  List<CourseChapterModel> chapters,  bool isChaptersLoading,  String? error)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CourseDetailsState() when $default != null:
return $default(_that.status,_that.course,_that.chapters,_that.isChaptersLoading,_that.error);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( CourseDetailsStatus status,  CourseModel? course,  List<CourseChapterModel> chapters,  bool isChaptersLoading,  String? error)  $default,) {final _that = this;
switch (_that) {
case _CourseDetailsState():
return $default(_that.status,_that.course,_that.chapters,_that.isChaptersLoading,_that.error);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( CourseDetailsStatus status,  CourseModel? course,  List<CourseChapterModel> chapters,  bool isChaptersLoading,  String? error)?  $default,) {final _that = this;
switch (_that) {
case _CourseDetailsState() when $default != null:
return $default(_that.status,_that.course,_that.chapters,_that.isChaptersLoading,_that.error);case _:
  return null;

}
}

}

/// @nodoc


class _CourseDetailsState implements CourseDetailsState {
  const _CourseDetailsState({this.status = CourseDetailsStatus.initial, this.course, final  List<CourseChapterModel> chapters = const [], this.isChaptersLoading = false, this.error}): _chapters = chapters;
  

@override@JsonKey() final  CourseDetailsStatus status;
@override final  CourseModel? course;
 final  List<CourseChapterModel> _chapters;
@override@JsonKey() List<CourseChapterModel> get chapters {
  if (_chapters is EqualUnmodifiableListView) return _chapters;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_chapters);
}

@override@JsonKey() final  bool isChaptersLoading;
@override final  String? error;

/// Create a copy of CourseDetailsState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CourseDetailsStateCopyWith<_CourseDetailsState> get copyWith => __$CourseDetailsStateCopyWithImpl<_CourseDetailsState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CourseDetailsState&&(identical(other.status, status) || other.status == status)&&(identical(other.course, course) || other.course == course)&&const DeepCollectionEquality().equals(other._chapters, _chapters)&&(identical(other.isChaptersLoading, isChaptersLoading) || other.isChaptersLoading == isChaptersLoading)&&(identical(other.error, error) || other.error == error));
}


@override
int get hashCode => Object.hash(runtimeType,status,course,const DeepCollectionEquality().hash(_chapters),isChaptersLoading,error);

@override
String toString() {
  return 'CourseDetailsState(status: $status, course: $course, chapters: $chapters, isChaptersLoading: $isChaptersLoading, error: $error)';
}


}

/// @nodoc
abstract mixin class _$CourseDetailsStateCopyWith<$Res> implements $CourseDetailsStateCopyWith<$Res> {
  factory _$CourseDetailsStateCopyWith(_CourseDetailsState value, $Res Function(_CourseDetailsState) _then) = __$CourseDetailsStateCopyWithImpl;
@override @useResult
$Res call({
 CourseDetailsStatus status, CourseModel? course, List<CourseChapterModel> chapters, bool isChaptersLoading, String? error
});


@override $CourseModelCopyWith<$Res>? get course;

}
/// @nodoc
class __$CourseDetailsStateCopyWithImpl<$Res>
    implements _$CourseDetailsStateCopyWith<$Res> {
  __$CourseDetailsStateCopyWithImpl(this._self, this._then);

  final _CourseDetailsState _self;
  final $Res Function(_CourseDetailsState) _then;

/// Create a copy of CourseDetailsState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? status = null,Object? course = freezed,Object? chapters = null,Object? isChaptersLoading = null,Object? error = freezed,}) {
  return _then(_CourseDetailsState(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as CourseDetailsStatus,course: freezed == course ? _self.course : course // ignore: cast_nullable_to_non_nullable
as CourseModel?,chapters: null == chapters ? _self._chapters : chapters // ignore: cast_nullable_to_non_nullable
as List<CourseChapterModel>,isChaptersLoading: null == isChaptersLoading ? _self.isChaptersLoading : isChaptersLoading // ignore: cast_nullable_to_non_nullable
as bool,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

/// Create a copy of CourseDetailsState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CourseModelCopyWith<$Res>? get course {
    if (_self.course == null) {
    return null;
  }

  return $CourseModelCopyWith<$Res>(_self.course!, (value) {
    return _then(_self.copyWith(course: value));
  });
}
}

// dart format on
