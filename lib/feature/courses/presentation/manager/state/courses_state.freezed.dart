// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'courses_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$CoursesState {

 CoursesStatus get status; List<CourseModel> get courses; String? get error; int get selectedCategory; Set<String> get bookmarked;
/// Create a copy of CoursesState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CoursesStateCopyWith<CoursesState> get copyWith => _$CoursesStateCopyWithImpl<CoursesState>(this as CoursesState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CoursesState&&(identical(other.status, status) || other.status == status)&&const DeepCollectionEquality().equals(other.courses, courses)&&(identical(other.error, error) || other.error == error)&&(identical(other.selectedCategory, selectedCategory) || other.selectedCategory == selectedCategory)&&const DeepCollectionEquality().equals(other.bookmarked, bookmarked));
}


@override
int get hashCode => Object.hash(runtimeType,status,const DeepCollectionEquality().hash(courses),error,selectedCategory,const DeepCollectionEquality().hash(bookmarked));

@override
String toString() {
  return 'CoursesState(status: $status, courses: $courses, error: $error, selectedCategory: $selectedCategory, bookmarked: $bookmarked)';
}


}

/// @nodoc
abstract mixin class $CoursesStateCopyWith<$Res>  {
  factory $CoursesStateCopyWith(CoursesState value, $Res Function(CoursesState) _then) = _$CoursesStateCopyWithImpl;
@useResult
$Res call({
 CoursesStatus status, List<CourseModel> courses, String? error, int selectedCategory, Set<String> bookmarked
});




}
/// @nodoc
class _$CoursesStateCopyWithImpl<$Res>
    implements $CoursesStateCopyWith<$Res> {
  _$CoursesStateCopyWithImpl(this._self, this._then);

  final CoursesState _self;
  final $Res Function(CoursesState) _then;

/// Create a copy of CoursesState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? status = null,Object? courses = null,Object? error = freezed,Object? selectedCategory = null,Object? bookmarked = null,}) {
  return _then(_self.copyWith(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as CoursesStatus,courses: null == courses ? _self.courses : courses // ignore: cast_nullable_to_non_nullable
as List<CourseModel>,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,selectedCategory: null == selectedCategory ? _self.selectedCategory : selectedCategory // ignore: cast_nullable_to_non_nullable
as int,bookmarked: null == bookmarked ? _self.bookmarked : bookmarked // ignore: cast_nullable_to_non_nullable
as Set<String>,
  ));
}

}


/// Adds pattern-matching-related methods to [CoursesState].
extension CoursesStatePatterns on CoursesState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CoursesState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CoursesState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CoursesState value)  $default,){
final _that = this;
switch (_that) {
case _CoursesState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CoursesState value)?  $default,){
final _that = this;
switch (_that) {
case _CoursesState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( CoursesStatus status,  List<CourseModel> courses,  String? error,  int selectedCategory,  Set<String> bookmarked)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CoursesState() when $default != null:
return $default(_that.status,_that.courses,_that.error,_that.selectedCategory,_that.bookmarked);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( CoursesStatus status,  List<CourseModel> courses,  String? error,  int selectedCategory,  Set<String> bookmarked)  $default,) {final _that = this;
switch (_that) {
case _CoursesState():
return $default(_that.status,_that.courses,_that.error,_that.selectedCategory,_that.bookmarked);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( CoursesStatus status,  List<CourseModel> courses,  String? error,  int selectedCategory,  Set<String> bookmarked)?  $default,) {final _that = this;
switch (_that) {
case _CoursesState() when $default != null:
return $default(_that.status,_that.courses,_that.error,_that.selectedCategory,_that.bookmarked);case _:
  return null;

}
}

}

/// @nodoc


class _CoursesState implements CoursesState {
  const _CoursesState({this.status = CoursesStatus.initial, final  List<CourseModel> courses = const [], this.error, this.selectedCategory = 0, final  Set<String> bookmarked = const {}}): _courses = courses,_bookmarked = bookmarked;
  

@override@JsonKey() final  CoursesStatus status;
 final  List<CourseModel> _courses;
@override@JsonKey() List<CourseModel> get courses {
  if (_courses is EqualUnmodifiableListView) return _courses;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_courses);
}

@override final  String? error;
@override@JsonKey() final  int selectedCategory;
 final  Set<String> _bookmarked;
@override@JsonKey() Set<String> get bookmarked {
  if (_bookmarked is EqualUnmodifiableSetView) return _bookmarked;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableSetView(_bookmarked);
}


/// Create a copy of CoursesState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CoursesStateCopyWith<_CoursesState> get copyWith => __$CoursesStateCopyWithImpl<_CoursesState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CoursesState&&(identical(other.status, status) || other.status == status)&&const DeepCollectionEquality().equals(other._courses, _courses)&&(identical(other.error, error) || other.error == error)&&(identical(other.selectedCategory, selectedCategory) || other.selectedCategory == selectedCategory)&&const DeepCollectionEquality().equals(other._bookmarked, _bookmarked));
}


@override
int get hashCode => Object.hash(runtimeType,status,const DeepCollectionEquality().hash(_courses),error,selectedCategory,const DeepCollectionEquality().hash(_bookmarked));

@override
String toString() {
  return 'CoursesState(status: $status, courses: $courses, error: $error, selectedCategory: $selectedCategory, bookmarked: $bookmarked)';
}


}

/// @nodoc
abstract mixin class _$CoursesStateCopyWith<$Res> implements $CoursesStateCopyWith<$Res> {
  factory _$CoursesStateCopyWith(_CoursesState value, $Res Function(_CoursesState) _then) = __$CoursesStateCopyWithImpl;
@override @useResult
$Res call({
 CoursesStatus status, List<CourseModel> courses, String? error, int selectedCategory, Set<String> bookmarked
});




}
/// @nodoc
class __$CoursesStateCopyWithImpl<$Res>
    implements _$CoursesStateCopyWith<$Res> {
  __$CoursesStateCopyWithImpl(this._self, this._then);

  final _CoursesState _self;
  final $Res Function(_CoursesState) _then;

/// Create a copy of CoursesState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? status = null,Object? courses = null,Object? error = freezed,Object? selectedCategory = null,Object? bookmarked = null,}) {
  return _then(_CoursesState(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as CoursesStatus,courses: null == courses ? _self._courses : courses // ignore: cast_nullable_to_non_nullable
as List<CourseModel>,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,selectedCategory: null == selectedCategory ? _self.selectedCategory : selectedCategory // ignore: cast_nullable_to_non_nullable
as int,bookmarked: null == bookmarked ? _self._bookmarked : bookmarked // ignore: cast_nullable_to_non_nullable
as Set<String>,
  ));
}


}

// dart format on
