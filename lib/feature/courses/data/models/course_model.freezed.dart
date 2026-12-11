// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'course_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$CoursesListResponse {

 List<CourseModel> get courses;
/// Create a copy of CoursesListResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CoursesListResponseCopyWith<CoursesListResponse> get copyWith => _$CoursesListResponseCopyWithImpl<CoursesListResponse>(this as CoursesListResponse, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CoursesListResponse&&const DeepCollectionEquality().equals(other.courses, courses));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(courses));

@override
String toString() {
  return 'CoursesListResponse(courses: $courses)';
}


}

/// @nodoc
abstract mixin class $CoursesListResponseCopyWith<$Res>  {
  factory $CoursesListResponseCopyWith(CoursesListResponse value, $Res Function(CoursesListResponse) _then) = _$CoursesListResponseCopyWithImpl;
@useResult
$Res call({
 List<CourseModel> courses
});




}
/// @nodoc
class _$CoursesListResponseCopyWithImpl<$Res>
    implements $CoursesListResponseCopyWith<$Res> {
  _$CoursesListResponseCopyWithImpl(this._self, this._then);

  final CoursesListResponse _self;
  final $Res Function(CoursesListResponse) _then;

/// Create a copy of CoursesListResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? courses = null,}) {
  return _then(_self.copyWith(
courses: null == courses ? _self.courses : courses // ignore: cast_nullable_to_non_nullable
as List<CourseModel>,
  ));
}

}


/// Adds pattern-matching-related methods to [CoursesListResponse].
extension CoursesListResponsePatterns on CoursesListResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CoursesListResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CoursesListResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CoursesListResponse value)  $default,){
final _that = this;
switch (_that) {
case _CoursesListResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CoursesListResponse value)?  $default,){
final _that = this;
switch (_that) {
case _CoursesListResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<CourseModel> courses)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CoursesListResponse() when $default != null:
return $default(_that.courses);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<CourseModel> courses)  $default,) {final _that = this;
switch (_that) {
case _CoursesListResponse():
return $default(_that.courses);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<CourseModel> courses)?  $default,) {final _that = this;
switch (_that) {
case _CoursesListResponse() when $default != null:
return $default(_that.courses);case _:
  return null;

}
}

}

/// @nodoc


class _CoursesListResponse implements CoursesListResponse {
  const _CoursesListResponse({final  List<CourseModel> courses = const []}): _courses = courses;
  

 final  List<CourseModel> _courses;
@override@JsonKey() List<CourseModel> get courses {
  if (_courses is EqualUnmodifiableListView) return _courses;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_courses);
}


/// Create a copy of CoursesListResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CoursesListResponseCopyWith<_CoursesListResponse> get copyWith => __$CoursesListResponseCopyWithImpl<_CoursesListResponse>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CoursesListResponse&&const DeepCollectionEquality().equals(other._courses, _courses));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_courses));

@override
String toString() {
  return 'CoursesListResponse(courses: $courses)';
}


}

/// @nodoc
abstract mixin class _$CoursesListResponseCopyWith<$Res> implements $CoursesListResponseCopyWith<$Res> {
  factory _$CoursesListResponseCopyWith(_CoursesListResponse value, $Res Function(_CoursesListResponse) _then) = __$CoursesListResponseCopyWithImpl;
@override @useResult
$Res call({
 List<CourseModel> courses
});




}
/// @nodoc
class __$CoursesListResponseCopyWithImpl<$Res>
    implements _$CoursesListResponseCopyWith<$Res> {
  __$CoursesListResponseCopyWithImpl(this._self, this._then);

  final _CoursesListResponse _self;
  final $Res Function(_CoursesListResponse) _then;

/// Create a copy of CoursesListResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? courses = null,}) {
  return _then(_CoursesListResponse(
courses: null == courses ? _self._courses : courses // ignore: cast_nullable_to_non_nullable
as List<CourseModel>,
  ));
}


}

/// @nodoc
mixin _$CourseDetailsResponse {

 CourseModel get course;
/// Create a copy of CourseDetailsResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CourseDetailsResponseCopyWith<CourseDetailsResponse> get copyWith => _$CourseDetailsResponseCopyWithImpl<CourseDetailsResponse>(this as CourseDetailsResponse, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CourseDetailsResponse&&(identical(other.course, course) || other.course == course));
}


@override
int get hashCode => Object.hash(runtimeType,course);

@override
String toString() {
  return 'CourseDetailsResponse(course: $course)';
}


}

/// @nodoc
abstract mixin class $CourseDetailsResponseCopyWith<$Res>  {
  factory $CourseDetailsResponseCopyWith(CourseDetailsResponse value, $Res Function(CourseDetailsResponse) _then) = _$CourseDetailsResponseCopyWithImpl;
@useResult
$Res call({
 CourseModel course
});


$CourseModelCopyWith<$Res> get course;

}
/// @nodoc
class _$CourseDetailsResponseCopyWithImpl<$Res>
    implements $CourseDetailsResponseCopyWith<$Res> {
  _$CourseDetailsResponseCopyWithImpl(this._self, this._then);

  final CourseDetailsResponse _self;
  final $Res Function(CourseDetailsResponse) _then;

/// Create a copy of CourseDetailsResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? course = null,}) {
  return _then(_self.copyWith(
course: null == course ? _self.course : course // ignore: cast_nullable_to_non_nullable
as CourseModel,
  ));
}
/// Create a copy of CourseDetailsResponse
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CourseModelCopyWith<$Res> get course {
  
  return $CourseModelCopyWith<$Res>(_self.course, (value) {
    return _then(_self.copyWith(course: value));
  });
}
}


/// Adds pattern-matching-related methods to [CourseDetailsResponse].
extension CourseDetailsResponsePatterns on CourseDetailsResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CourseDetailsResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CourseDetailsResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CourseDetailsResponse value)  $default,){
final _that = this;
switch (_that) {
case _CourseDetailsResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CourseDetailsResponse value)?  $default,){
final _that = this;
switch (_that) {
case _CourseDetailsResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( CourseModel course)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CourseDetailsResponse() when $default != null:
return $default(_that.course);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( CourseModel course)  $default,) {final _that = this;
switch (_that) {
case _CourseDetailsResponse():
return $default(_that.course);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( CourseModel course)?  $default,) {final _that = this;
switch (_that) {
case _CourseDetailsResponse() when $default != null:
return $default(_that.course);case _:
  return null;

}
}

}

/// @nodoc


class _CourseDetailsResponse implements CourseDetailsResponse {
  const _CourseDetailsResponse({required this.course});
  

@override final  CourseModel course;

/// Create a copy of CourseDetailsResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CourseDetailsResponseCopyWith<_CourseDetailsResponse> get copyWith => __$CourseDetailsResponseCopyWithImpl<_CourseDetailsResponse>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CourseDetailsResponse&&(identical(other.course, course) || other.course == course));
}


@override
int get hashCode => Object.hash(runtimeType,course);

@override
String toString() {
  return 'CourseDetailsResponse(course: $course)';
}


}

/// @nodoc
abstract mixin class _$CourseDetailsResponseCopyWith<$Res> implements $CourseDetailsResponseCopyWith<$Res> {
  factory _$CourseDetailsResponseCopyWith(_CourseDetailsResponse value, $Res Function(_CourseDetailsResponse) _then) = __$CourseDetailsResponseCopyWithImpl;
@override @useResult
$Res call({
 CourseModel course
});


@override $CourseModelCopyWith<$Res> get course;

}
/// @nodoc
class __$CourseDetailsResponseCopyWithImpl<$Res>
    implements _$CourseDetailsResponseCopyWith<$Res> {
  __$CourseDetailsResponseCopyWithImpl(this._self, this._then);

  final _CourseDetailsResponse _self;
  final $Res Function(_CourseDetailsResponse) _then;

/// Create a copy of CourseDetailsResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? course = null,}) {
  return _then(_CourseDetailsResponse(
course: null == course ? _self.course : course // ignore: cast_nullable_to_non_nullable
as CourseModel,
  ));
}

/// Create a copy of CourseDetailsResponse
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CourseModelCopyWith<$Res> get course {
  
  return $CourseModelCopyWith<$Res>(_self.course, (value) {
    return _then(_self.copyWith(course: value));
  });
}
}

/// @nodoc
mixin _$CoursesChaptersResponse {

 List<CourseChapterModel> get chapters;
/// Create a copy of CoursesChaptersResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CoursesChaptersResponseCopyWith<CoursesChaptersResponse> get copyWith => _$CoursesChaptersResponseCopyWithImpl<CoursesChaptersResponse>(this as CoursesChaptersResponse, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CoursesChaptersResponse&&const DeepCollectionEquality().equals(other.chapters, chapters));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(chapters));

@override
String toString() {
  return 'CoursesChaptersResponse(chapters: $chapters)';
}


}

/// @nodoc
abstract mixin class $CoursesChaptersResponseCopyWith<$Res>  {
  factory $CoursesChaptersResponseCopyWith(CoursesChaptersResponse value, $Res Function(CoursesChaptersResponse) _then) = _$CoursesChaptersResponseCopyWithImpl;
@useResult
$Res call({
 List<CourseChapterModel> chapters
});




}
/// @nodoc
class _$CoursesChaptersResponseCopyWithImpl<$Res>
    implements $CoursesChaptersResponseCopyWith<$Res> {
  _$CoursesChaptersResponseCopyWithImpl(this._self, this._then);

  final CoursesChaptersResponse _self;
  final $Res Function(CoursesChaptersResponse) _then;

/// Create a copy of CoursesChaptersResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? chapters = null,}) {
  return _then(_self.copyWith(
chapters: null == chapters ? _self.chapters : chapters // ignore: cast_nullable_to_non_nullable
as List<CourseChapterModel>,
  ));
}

}


/// Adds pattern-matching-related methods to [CoursesChaptersResponse].
extension CoursesChaptersResponsePatterns on CoursesChaptersResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CoursesChaptersResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CoursesChaptersResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CoursesChaptersResponse value)  $default,){
final _that = this;
switch (_that) {
case _CoursesChaptersResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CoursesChaptersResponse value)?  $default,){
final _that = this;
switch (_that) {
case _CoursesChaptersResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<CourseChapterModel> chapters)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CoursesChaptersResponse() when $default != null:
return $default(_that.chapters);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<CourseChapterModel> chapters)  $default,) {final _that = this;
switch (_that) {
case _CoursesChaptersResponse():
return $default(_that.chapters);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<CourseChapterModel> chapters)?  $default,) {final _that = this;
switch (_that) {
case _CoursesChaptersResponse() when $default != null:
return $default(_that.chapters);case _:
  return null;

}
}

}

/// @nodoc


class _CoursesChaptersResponse implements CoursesChaptersResponse {
  const _CoursesChaptersResponse({final  List<CourseChapterModel> chapters = const []}): _chapters = chapters;
  

 final  List<CourseChapterModel> _chapters;
@override@JsonKey() List<CourseChapterModel> get chapters {
  if (_chapters is EqualUnmodifiableListView) return _chapters;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_chapters);
}


/// Create a copy of CoursesChaptersResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CoursesChaptersResponseCopyWith<_CoursesChaptersResponse> get copyWith => __$CoursesChaptersResponseCopyWithImpl<_CoursesChaptersResponse>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CoursesChaptersResponse&&const DeepCollectionEquality().equals(other._chapters, _chapters));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_chapters));

@override
String toString() {
  return 'CoursesChaptersResponse(chapters: $chapters)';
}


}

/// @nodoc
abstract mixin class _$CoursesChaptersResponseCopyWith<$Res> implements $CoursesChaptersResponseCopyWith<$Res> {
  factory _$CoursesChaptersResponseCopyWith(_CoursesChaptersResponse value, $Res Function(_CoursesChaptersResponse) _then) = __$CoursesChaptersResponseCopyWithImpl;
@override @useResult
$Res call({
 List<CourseChapterModel> chapters
});




}
/// @nodoc
class __$CoursesChaptersResponseCopyWithImpl<$Res>
    implements _$CoursesChaptersResponseCopyWith<$Res> {
  __$CoursesChaptersResponseCopyWithImpl(this._self, this._then);

  final _CoursesChaptersResponse _self;
  final $Res Function(_CoursesChaptersResponse) _then;

/// Create a copy of CoursesChaptersResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? chapters = null,}) {
  return _then(_CoursesChaptersResponse(
chapters: null == chapters ? _self._chapters : chapters // ignore: cast_nullable_to_non_nullable
as List<CourseChapterModel>,
  ));
}


}

/// @nodoc
mixin _$CourseModel {

 int get id; String get title; String? get description;@JsonKey(name: 'image_url') String? get imageUrl; String? get status; String? get type;@JsonKey(name: 'average_rating') double? get averageRating; CourseTeacherModel? get teacher; CourseSpecializationModel? get specialization; bool? get enrolled; List<CourseChapterModel> get chapters;
/// Create a copy of CourseModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CourseModelCopyWith<CourseModel> get copyWith => _$CourseModelCopyWithImpl<CourseModel>(this as CourseModel, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CourseModel&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.description, description) || other.description == description)&&(identical(other.imageUrl, imageUrl) || other.imageUrl == imageUrl)&&(identical(other.status, status) || other.status == status)&&(identical(other.type, type) || other.type == type)&&(identical(other.averageRating, averageRating) || other.averageRating == averageRating)&&(identical(other.teacher, teacher) || other.teacher == teacher)&&(identical(other.specialization, specialization) || other.specialization == specialization)&&(identical(other.enrolled, enrolled) || other.enrolled == enrolled)&&const DeepCollectionEquality().equals(other.chapters, chapters));
}


@override
int get hashCode => Object.hash(runtimeType,id,title,description,imageUrl,status,type,averageRating,teacher,specialization,enrolled,const DeepCollectionEquality().hash(chapters));

@override
String toString() {
  return 'CourseModel(id: $id, title: $title, description: $description, imageUrl: $imageUrl, status: $status, type: $type, averageRating: $averageRating, teacher: $teacher, specialization: $specialization, enrolled: $enrolled, chapters: $chapters)';
}


}

/// @nodoc
abstract mixin class $CourseModelCopyWith<$Res>  {
  factory $CourseModelCopyWith(CourseModel value, $Res Function(CourseModel) _then) = _$CourseModelCopyWithImpl;
@useResult
$Res call({
 int id, String title, String? description,@JsonKey(name: 'image_url') String? imageUrl, String? status, String? type,@JsonKey(name: 'average_rating') double? averageRating, CourseTeacherModel? teacher, CourseSpecializationModel? specialization, bool? enrolled, List<CourseChapterModel> chapters
});


$CourseTeacherModelCopyWith<$Res>? get teacher;$CourseSpecializationModelCopyWith<$Res>? get specialization;

}
/// @nodoc
class _$CourseModelCopyWithImpl<$Res>
    implements $CourseModelCopyWith<$Res> {
  _$CourseModelCopyWithImpl(this._self, this._then);

  final CourseModel _self;
  final $Res Function(CourseModel) _then;

/// Create a copy of CourseModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? title = null,Object? description = freezed,Object? imageUrl = freezed,Object? status = freezed,Object? type = freezed,Object? averageRating = freezed,Object? teacher = freezed,Object? specialization = freezed,Object? enrolled = freezed,Object? chapters = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,imageUrl: freezed == imageUrl ? _self.imageUrl : imageUrl // ignore: cast_nullable_to_non_nullable
as String?,status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String?,type: freezed == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String?,averageRating: freezed == averageRating ? _self.averageRating : averageRating // ignore: cast_nullable_to_non_nullable
as double?,teacher: freezed == teacher ? _self.teacher : teacher // ignore: cast_nullable_to_non_nullable
as CourseTeacherModel?,specialization: freezed == specialization ? _self.specialization : specialization // ignore: cast_nullable_to_non_nullable
as CourseSpecializationModel?,enrolled: freezed == enrolled ? _self.enrolled : enrolled // ignore: cast_nullable_to_non_nullable
as bool?,chapters: null == chapters ? _self.chapters : chapters // ignore: cast_nullable_to_non_nullable
as List<CourseChapterModel>,
  ));
}
/// Create a copy of CourseModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CourseTeacherModelCopyWith<$Res>? get teacher {
    if (_self.teacher == null) {
    return null;
  }

  return $CourseTeacherModelCopyWith<$Res>(_self.teacher!, (value) {
    return _then(_self.copyWith(teacher: value));
  });
}/// Create a copy of CourseModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CourseSpecializationModelCopyWith<$Res>? get specialization {
    if (_self.specialization == null) {
    return null;
  }

  return $CourseSpecializationModelCopyWith<$Res>(_self.specialization!, (value) {
    return _then(_self.copyWith(specialization: value));
  });
}
}


/// Adds pattern-matching-related methods to [CourseModel].
extension CourseModelPatterns on CourseModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CourseModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CourseModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CourseModel value)  $default,){
final _that = this;
switch (_that) {
case _CourseModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CourseModel value)?  $default,){
final _that = this;
switch (_that) {
case _CourseModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String title,  String? description, @JsonKey(name: 'image_url')  String? imageUrl,  String? status,  String? type, @JsonKey(name: 'average_rating')  double? averageRating,  CourseTeacherModel? teacher,  CourseSpecializationModel? specialization,  bool? enrolled,  List<CourseChapterModel> chapters)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CourseModel() when $default != null:
return $default(_that.id,_that.title,_that.description,_that.imageUrl,_that.status,_that.type,_that.averageRating,_that.teacher,_that.specialization,_that.enrolled,_that.chapters);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String title,  String? description, @JsonKey(name: 'image_url')  String? imageUrl,  String? status,  String? type, @JsonKey(name: 'average_rating')  double? averageRating,  CourseTeacherModel? teacher,  CourseSpecializationModel? specialization,  bool? enrolled,  List<CourseChapterModel> chapters)  $default,) {final _that = this;
switch (_that) {
case _CourseModel():
return $default(_that.id,_that.title,_that.description,_that.imageUrl,_that.status,_that.type,_that.averageRating,_that.teacher,_that.specialization,_that.enrolled,_that.chapters);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String title,  String? description, @JsonKey(name: 'image_url')  String? imageUrl,  String? status,  String? type, @JsonKey(name: 'average_rating')  double? averageRating,  CourseTeacherModel? teacher,  CourseSpecializationModel? specialization,  bool? enrolled,  List<CourseChapterModel> chapters)?  $default,) {final _that = this;
switch (_that) {
case _CourseModel() when $default != null:
return $default(_that.id,_that.title,_that.description,_that.imageUrl,_that.status,_that.type,_that.averageRating,_that.teacher,_that.specialization,_that.enrolled,_that.chapters);case _:
  return null;

}
}

}

/// @nodoc


class _CourseModel implements CourseModel {
  const _CourseModel({required this.id, required this.title, this.description, @JsonKey(name: 'image_url') this.imageUrl, this.status, this.type, @JsonKey(name: 'average_rating') this.averageRating, this.teacher, this.specialization, this.enrolled, final  List<CourseChapterModel> chapters = const []}): _chapters = chapters;
  

@override final  int id;
@override final  String title;
@override final  String? description;
@override@JsonKey(name: 'image_url') final  String? imageUrl;
@override final  String? status;
@override final  String? type;
@override@JsonKey(name: 'average_rating') final  double? averageRating;
@override final  CourseTeacherModel? teacher;
@override final  CourseSpecializationModel? specialization;
@override final  bool? enrolled;
 final  List<CourseChapterModel> _chapters;
@override@JsonKey() List<CourseChapterModel> get chapters {
  if (_chapters is EqualUnmodifiableListView) return _chapters;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_chapters);
}


/// Create a copy of CourseModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CourseModelCopyWith<_CourseModel> get copyWith => __$CourseModelCopyWithImpl<_CourseModel>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CourseModel&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.description, description) || other.description == description)&&(identical(other.imageUrl, imageUrl) || other.imageUrl == imageUrl)&&(identical(other.status, status) || other.status == status)&&(identical(other.type, type) || other.type == type)&&(identical(other.averageRating, averageRating) || other.averageRating == averageRating)&&(identical(other.teacher, teacher) || other.teacher == teacher)&&(identical(other.specialization, specialization) || other.specialization == specialization)&&(identical(other.enrolled, enrolled) || other.enrolled == enrolled)&&const DeepCollectionEquality().equals(other._chapters, _chapters));
}


@override
int get hashCode => Object.hash(runtimeType,id,title,description,imageUrl,status,type,averageRating,teacher,specialization,enrolled,const DeepCollectionEquality().hash(_chapters));

@override
String toString() {
  return 'CourseModel(id: $id, title: $title, description: $description, imageUrl: $imageUrl, status: $status, type: $type, averageRating: $averageRating, teacher: $teacher, specialization: $specialization, enrolled: $enrolled, chapters: $chapters)';
}


}

/// @nodoc
abstract mixin class _$CourseModelCopyWith<$Res> implements $CourseModelCopyWith<$Res> {
  factory _$CourseModelCopyWith(_CourseModel value, $Res Function(_CourseModel) _then) = __$CourseModelCopyWithImpl;
@override @useResult
$Res call({
 int id, String title, String? description,@JsonKey(name: 'image_url') String? imageUrl, String? status, String? type,@JsonKey(name: 'average_rating') double? averageRating, CourseTeacherModel? teacher, CourseSpecializationModel? specialization, bool? enrolled, List<CourseChapterModel> chapters
});


@override $CourseTeacherModelCopyWith<$Res>? get teacher;@override $CourseSpecializationModelCopyWith<$Res>? get specialization;

}
/// @nodoc
class __$CourseModelCopyWithImpl<$Res>
    implements _$CourseModelCopyWith<$Res> {
  __$CourseModelCopyWithImpl(this._self, this._then);

  final _CourseModel _self;
  final $Res Function(_CourseModel) _then;

/// Create a copy of CourseModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? title = null,Object? description = freezed,Object? imageUrl = freezed,Object? status = freezed,Object? type = freezed,Object? averageRating = freezed,Object? teacher = freezed,Object? specialization = freezed,Object? enrolled = freezed,Object? chapters = null,}) {
  return _then(_CourseModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,imageUrl: freezed == imageUrl ? _self.imageUrl : imageUrl // ignore: cast_nullable_to_non_nullable
as String?,status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String?,type: freezed == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String?,averageRating: freezed == averageRating ? _self.averageRating : averageRating // ignore: cast_nullable_to_non_nullable
as double?,teacher: freezed == teacher ? _self.teacher : teacher // ignore: cast_nullable_to_non_nullable
as CourseTeacherModel?,specialization: freezed == specialization ? _self.specialization : specialization // ignore: cast_nullable_to_non_nullable
as CourseSpecializationModel?,enrolled: freezed == enrolled ? _self.enrolled : enrolled // ignore: cast_nullable_to_non_nullable
as bool?,chapters: null == chapters ? _self._chapters : chapters // ignore: cast_nullable_to_non_nullable
as List<CourseChapterModel>,
  ));
}

/// Create a copy of CourseModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CourseTeacherModelCopyWith<$Res>? get teacher {
    if (_self.teacher == null) {
    return null;
  }

  return $CourseTeacherModelCopyWith<$Res>(_self.teacher!, (value) {
    return _then(_self.copyWith(teacher: value));
  });
}/// Create a copy of CourseModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CourseSpecializationModelCopyWith<$Res>? get specialization {
    if (_self.specialization == null) {
    return null;
  }

  return $CourseSpecializationModelCopyWith<$Res>(_self.specialization!, (value) {
    return _then(_self.copyWith(specialization: value));
  });
}
}

/// @nodoc
mixin _$CourseChapterModel {

 int get id; String get title; String? get description;@JsonKey(name: 'sort_order') int? get sortOrder; List<CourseChapterVideoModel> get videos; List<CourseChapterFileModel> get files; CourseChapterQuizModel? get quiz;
/// Create a copy of CourseChapterModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CourseChapterModelCopyWith<CourseChapterModel> get copyWith => _$CourseChapterModelCopyWithImpl<CourseChapterModel>(this as CourseChapterModel, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CourseChapterModel&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.description, description) || other.description == description)&&(identical(other.sortOrder, sortOrder) || other.sortOrder == sortOrder)&&const DeepCollectionEquality().equals(other.videos, videos)&&const DeepCollectionEquality().equals(other.files, files)&&(identical(other.quiz, quiz) || other.quiz == quiz));
}


@override
int get hashCode => Object.hash(runtimeType,id,title,description,sortOrder,const DeepCollectionEquality().hash(videos),const DeepCollectionEquality().hash(files),quiz);

@override
String toString() {
  return 'CourseChapterModel(id: $id, title: $title, description: $description, sortOrder: $sortOrder, videos: $videos, files: $files, quiz: $quiz)';
}


}

/// @nodoc
abstract mixin class $CourseChapterModelCopyWith<$Res>  {
  factory $CourseChapterModelCopyWith(CourseChapterModel value, $Res Function(CourseChapterModel) _then) = _$CourseChapterModelCopyWithImpl;
@useResult
$Res call({
 int id, String title, String? description,@JsonKey(name: 'sort_order') int? sortOrder, List<CourseChapterVideoModel> videos, List<CourseChapterFileModel> files, CourseChapterQuizModel? quiz
});


$CourseChapterQuizModelCopyWith<$Res>? get quiz;

}
/// @nodoc
class _$CourseChapterModelCopyWithImpl<$Res>
    implements $CourseChapterModelCopyWith<$Res> {
  _$CourseChapterModelCopyWithImpl(this._self, this._then);

  final CourseChapterModel _self;
  final $Res Function(CourseChapterModel) _then;

/// Create a copy of CourseChapterModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? title = null,Object? description = freezed,Object? sortOrder = freezed,Object? videos = null,Object? files = null,Object? quiz = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,sortOrder: freezed == sortOrder ? _self.sortOrder : sortOrder // ignore: cast_nullable_to_non_nullable
as int?,videos: null == videos ? _self.videos : videos // ignore: cast_nullable_to_non_nullable
as List<CourseChapterVideoModel>,files: null == files ? _self.files : files // ignore: cast_nullable_to_non_nullable
as List<CourseChapterFileModel>,quiz: freezed == quiz ? _self.quiz : quiz // ignore: cast_nullable_to_non_nullable
as CourseChapterQuizModel?,
  ));
}
/// Create a copy of CourseChapterModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CourseChapterQuizModelCopyWith<$Res>? get quiz {
    if (_self.quiz == null) {
    return null;
  }

  return $CourseChapterQuizModelCopyWith<$Res>(_self.quiz!, (value) {
    return _then(_self.copyWith(quiz: value));
  });
}
}


/// Adds pattern-matching-related methods to [CourseChapterModel].
extension CourseChapterModelPatterns on CourseChapterModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CourseChapterModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CourseChapterModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CourseChapterModel value)  $default,){
final _that = this;
switch (_that) {
case _CourseChapterModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CourseChapterModel value)?  $default,){
final _that = this;
switch (_that) {
case _CourseChapterModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String title,  String? description, @JsonKey(name: 'sort_order')  int? sortOrder,  List<CourseChapterVideoModel> videos,  List<CourseChapterFileModel> files,  CourseChapterQuizModel? quiz)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CourseChapterModel() when $default != null:
return $default(_that.id,_that.title,_that.description,_that.sortOrder,_that.videos,_that.files,_that.quiz);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String title,  String? description, @JsonKey(name: 'sort_order')  int? sortOrder,  List<CourseChapterVideoModel> videos,  List<CourseChapterFileModel> files,  CourseChapterQuizModel? quiz)  $default,) {final _that = this;
switch (_that) {
case _CourseChapterModel():
return $default(_that.id,_that.title,_that.description,_that.sortOrder,_that.videos,_that.files,_that.quiz);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String title,  String? description, @JsonKey(name: 'sort_order')  int? sortOrder,  List<CourseChapterVideoModel> videos,  List<CourseChapterFileModel> files,  CourseChapterQuizModel? quiz)?  $default,) {final _that = this;
switch (_that) {
case _CourseChapterModel() when $default != null:
return $default(_that.id,_that.title,_that.description,_that.sortOrder,_that.videos,_that.files,_that.quiz);case _:
  return null;

}
}

}

/// @nodoc


class _CourseChapterModel implements CourseChapterModel {
  const _CourseChapterModel({required this.id, required this.title, this.description, @JsonKey(name: 'sort_order') this.sortOrder, final  List<CourseChapterVideoModel> videos = const [], final  List<CourseChapterFileModel> files = const [], this.quiz}): _videos = videos,_files = files;
  

@override final  int id;
@override final  String title;
@override final  String? description;
@override@JsonKey(name: 'sort_order') final  int? sortOrder;
 final  List<CourseChapterVideoModel> _videos;
@override@JsonKey() List<CourseChapterVideoModel> get videos {
  if (_videos is EqualUnmodifiableListView) return _videos;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_videos);
}

 final  List<CourseChapterFileModel> _files;
@override@JsonKey() List<CourseChapterFileModel> get files {
  if (_files is EqualUnmodifiableListView) return _files;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_files);
}

@override final  CourseChapterQuizModel? quiz;

/// Create a copy of CourseChapterModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CourseChapterModelCopyWith<_CourseChapterModel> get copyWith => __$CourseChapterModelCopyWithImpl<_CourseChapterModel>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CourseChapterModel&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.description, description) || other.description == description)&&(identical(other.sortOrder, sortOrder) || other.sortOrder == sortOrder)&&const DeepCollectionEquality().equals(other._videos, _videos)&&const DeepCollectionEquality().equals(other._files, _files)&&(identical(other.quiz, quiz) || other.quiz == quiz));
}


@override
int get hashCode => Object.hash(runtimeType,id,title,description,sortOrder,const DeepCollectionEquality().hash(_videos),const DeepCollectionEquality().hash(_files),quiz);

@override
String toString() {
  return 'CourseChapterModel(id: $id, title: $title, description: $description, sortOrder: $sortOrder, videos: $videos, files: $files, quiz: $quiz)';
}


}

/// @nodoc
abstract mixin class _$CourseChapterModelCopyWith<$Res> implements $CourseChapterModelCopyWith<$Res> {
  factory _$CourseChapterModelCopyWith(_CourseChapterModel value, $Res Function(_CourseChapterModel) _then) = __$CourseChapterModelCopyWithImpl;
@override @useResult
$Res call({
 int id, String title, String? description,@JsonKey(name: 'sort_order') int? sortOrder, List<CourseChapterVideoModel> videos, List<CourseChapterFileModel> files, CourseChapterQuizModel? quiz
});


@override $CourseChapterQuizModelCopyWith<$Res>? get quiz;

}
/// @nodoc
class __$CourseChapterModelCopyWithImpl<$Res>
    implements _$CourseChapterModelCopyWith<$Res> {
  __$CourseChapterModelCopyWithImpl(this._self, this._then);

  final _CourseChapterModel _self;
  final $Res Function(_CourseChapterModel) _then;

/// Create a copy of CourseChapterModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? title = null,Object? description = freezed,Object? sortOrder = freezed,Object? videos = null,Object? files = null,Object? quiz = freezed,}) {
  return _then(_CourseChapterModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,sortOrder: freezed == sortOrder ? _self.sortOrder : sortOrder // ignore: cast_nullable_to_non_nullable
as int?,videos: null == videos ? _self._videos : videos // ignore: cast_nullable_to_non_nullable
as List<CourseChapterVideoModel>,files: null == files ? _self._files : files // ignore: cast_nullable_to_non_nullable
as List<CourseChapterFileModel>,quiz: freezed == quiz ? _self.quiz : quiz // ignore: cast_nullable_to_non_nullable
as CourseChapterQuizModel?,
  ));
}

/// Create a copy of CourseChapterModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CourseChapterQuizModelCopyWith<$Res>? get quiz {
    if (_self.quiz == null) {
    return null;
  }

  return $CourseChapterQuizModelCopyWith<$Res>(_self.quiz!, (value) {
    return _then(_self.copyWith(quiz: value));
  });
}
}


/// @nodoc
mixin _$CourseChapterVideoModel {

 int get id; String? get title; String? get url;@JsonKey(name: 'duration_minutes') int? get durationMinutes;
/// Create a copy of CourseChapterVideoModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CourseChapterVideoModelCopyWith<CourseChapterVideoModel> get copyWith => _$CourseChapterVideoModelCopyWithImpl<CourseChapterVideoModel>(this as CourseChapterVideoModel, _$identity);

  /// Serializes this CourseChapterVideoModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CourseChapterVideoModel&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.url, url) || other.url == url)&&(identical(other.durationMinutes, durationMinutes) || other.durationMinutes == durationMinutes));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,title,url,durationMinutes);

@override
String toString() {
  return 'CourseChapterVideoModel(id: $id, title: $title, url: $url, durationMinutes: $durationMinutes)';
}


}

/// @nodoc
abstract mixin class $CourseChapterVideoModelCopyWith<$Res>  {
  factory $CourseChapterVideoModelCopyWith(CourseChapterVideoModel value, $Res Function(CourseChapterVideoModel) _then) = _$CourseChapterVideoModelCopyWithImpl;
@useResult
$Res call({
 int id, String? title, String? url,@JsonKey(name: 'duration_minutes') int? durationMinutes
});




}
/// @nodoc
class _$CourseChapterVideoModelCopyWithImpl<$Res>
    implements $CourseChapterVideoModelCopyWith<$Res> {
  _$CourseChapterVideoModelCopyWithImpl(this._self, this._then);

  final CourseChapterVideoModel _self;
  final $Res Function(CourseChapterVideoModel) _then;

/// Create a copy of CourseChapterVideoModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? title = freezed,Object? url = freezed,Object? durationMinutes = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,title: freezed == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String?,url: freezed == url ? _self.url : url // ignore: cast_nullable_to_non_nullable
as String?,durationMinutes: freezed == durationMinutes ? _self.durationMinutes : durationMinutes // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [CourseChapterVideoModel].
extension CourseChapterVideoModelPatterns on CourseChapterVideoModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CourseChapterVideoModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CourseChapterVideoModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CourseChapterVideoModel value)  $default,){
final _that = this;
switch (_that) {
case _CourseChapterVideoModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CourseChapterVideoModel value)?  $default,){
final _that = this;
switch (_that) {
case _CourseChapterVideoModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String? title,  String? url, @JsonKey(name: 'duration_minutes')  int? durationMinutes)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CourseChapterVideoModel() when $default != null:
return $default(_that.id,_that.title,_that.url,_that.durationMinutes);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String? title,  String? url, @JsonKey(name: 'duration_minutes')  int? durationMinutes)  $default,) {final _that = this;
switch (_that) {
case _CourseChapterVideoModel():
return $default(_that.id,_that.title,_that.url,_that.durationMinutes);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String? title,  String? url, @JsonKey(name: 'duration_minutes')  int? durationMinutes)?  $default,) {final _that = this;
switch (_that) {
case _CourseChapterVideoModel() when $default != null:
return $default(_that.id,_that.title,_that.url,_that.durationMinutes);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CourseChapterVideoModel implements CourseChapterVideoModel {
  const _CourseChapterVideoModel({required this.id, this.title, this.url, @JsonKey(name: 'duration_minutes') this.durationMinutes});
  factory _CourseChapterVideoModel.fromJson(Map<String, dynamic> json) => _$CourseChapterVideoModelFromJson(json);

@override final  int id;
@override final  String? title;
@override final  String? url;
@override@JsonKey(name: 'duration_minutes') final  int? durationMinutes;

/// Create a copy of CourseChapterVideoModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CourseChapterVideoModelCopyWith<_CourseChapterVideoModel> get copyWith => __$CourseChapterVideoModelCopyWithImpl<_CourseChapterVideoModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CourseChapterVideoModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CourseChapterVideoModel&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.url, url) || other.url == url)&&(identical(other.durationMinutes, durationMinutes) || other.durationMinutes == durationMinutes));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,title,url,durationMinutes);

@override
String toString() {
  return 'CourseChapterVideoModel(id: $id, title: $title, url: $url, durationMinutes: $durationMinutes)';
}


}

/// @nodoc
abstract mixin class _$CourseChapterVideoModelCopyWith<$Res> implements $CourseChapterVideoModelCopyWith<$Res> {
  factory _$CourseChapterVideoModelCopyWith(_CourseChapterVideoModel value, $Res Function(_CourseChapterVideoModel) _then) = __$CourseChapterVideoModelCopyWithImpl;
@override @useResult
$Res call({
 int id, String? title, String? url,@JsonKey(name: 'duration_minutes') int? durationMinutes
});




}
/// @nodoc
class __$CourseChapterVideoModelCopyWithImpl<$Res>
    implements _$CourseChapterVideoModelCopyWith<$Res> {
  __$CourseChapterVideoModelCopyWithImpl(this._self, this._then);

  final _CourseChapterVideoModel _self;
  final $Res Function(_CourseChapterVideoModel) _then;

/// Create a copy of CourseChapterVideoModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? title = freezed,Object? url = freezed,Object? durationMinutes = freezed,}) {
  return _then(_CourseChapterVideoModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,title: freezed == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String?,url: freezed == url ? _self.url : url // ignore: cast_nullable_to_non_nullable
as String?,durationMinutes: freezed == durationMinutes ? _self.durationMinutes : durationMinutes // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}


/// @nodoc
mixin _$CourseChapterFileModel {

 int get id; String get title; String? get type; String? get url;
/// Create a copy of CourseChapterFileModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CourseChapterFileModelCopyWith<CourseChapterFileModel> get copyWith => _$CourseChapterFileModelCopyWithImpl<CourseChapterFileModel>(this as CourseChapterFileModel, _$identity);

  /// Serializes this CourseChapterFileModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CourseChapterFileModel&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.type, type) || other.type == type)&&(identical(other.url, url) || other.url == url));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,title,type,url);

@override
String toString() {
  return 'CourseChapterFileModel(id: $id, title: $title, type: $type, url: $url)';
}


}

/// @nodoc
abstract mixin class $CourseChapterFileModelCopyWith<$Res>  {
  factory $CourseChapterFileModelCopyWith(CourseChapterFileModel value, $Res Function(CourseChapterFileModel) _then) = _$CourseChapterFileModelCopyWithImpl;
@useResult
$Res call({
 int id, String title, String? type, String? url
});




}
/// @nodoc
class _$CourseChapterFileModelCopyWithImpl<$Res>
    implements $CourseChapterFileModelCopyWith<$Res> {
  _$CourseChapterFileModelCopyWithImpl(this._self, this._then);

  final CourseChapterFileModel _self;
  final $Res Function(CourseChapterFileModel) _then;

/// Create a copy of CourseChapterFileModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? title = null,Object? type = freezed,Object? url = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,type: freezed == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String?,url: freezed == url ? _self.url : url // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [CourseChapterFileModel].
extension CourseChapterFileModelPatterns on CourseChapterFileModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CourseChapterFileModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CourseChapterFileModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CourseChapterFileModel value)  $default,){
final _that = this;
switch (_that) {
case _CourseChapterFileModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CourseChapterFileModel value)?  $default,){
final _that = this;
switch (_that) {
case _CourseChapterFileModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String title,  String? type,  String? url)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CourseChapterFileModel() when $default != null:
return $default(_that.id,_that.title,_that.type,_that.url);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String title,  String? type,  String? url)  $default,) {final _that = this;
switch (_that) {
case _CourseChapterFileModel():
return $default(_that.id,_that.title,_that.type,_that.url);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String title,  String? type,  String? url)?  $default,) {final _that = this;
switch (_that) {
case _CourseChapterFileModel() when $default != null:
return $default(_that.id,_that.title,_that.type,_that.url);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CourseChapterFileModel implements CourseChapterFileModel {
  const _CourseChapterFileModel({required this.id, required this.title, this.type, this.url});
  factory _CourseChapterFileModel.fromJson(Map<String, dynamic> json) => _$CourseChapterFileModelFromJson(json);

@override final  int id;
@override final  String title;
@override final  String? type;
@override final  String? url;

/// Create a copy of CourseChapterFileModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CourseChapterFileModelCopyWith<_CourseChapterFileModel> get copyWith => __$CourseChapterFileModelCopyWithImpl<_CourseChapterFileModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CourseChapterFileModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CourseChapterFileModel&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.type, type) || other.type == type)&&(identical(other.url, url) || other.url == url));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,title,type,url);

@override
String toString() {
  return 'CourseChapterFileModel(id: $id, title: $title, type: $type, url: $url)';
}


}

/// @nodoc
abstract mixin class _$CourseChapterFileModelCopyWith<$Res> implements $CourseChapterFileModelCopyWith<$Res> {
  factory _$CourseChapterFileModelCopyWith(_CourseChapterFileModel value, $Res Function(_CourseChapterFileModel) _then) = __$CourseChapterFileModelCopyWithImpl;
@override @useResult
$Res call({
 int id, String title, String? type, String? url
});




}
/// @nodoc
class __$CourseChapterFileModelCopyWithImpl<$Res>
    implements _$CourseChapterFileModelCopyWith<$Res> {
  __$CourseChapterFileModelCopyWithImpl(this._self, this._then);

  final _CourseChapterFileModel _self;
  final $Res Function(_CourseChapterFileModel) _then;

/// Create a copy of CourseChapterFileModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? title = null,Object? type = freezed,Object? url = freezed,}) {
  return _then(_CourseChapterFileModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,type: freezed == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String?,url: freezed == url ? _self.url : url // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$CourseChapterQuizModel {

 int get id; String get title;@JsonKey(name: 'duration_minutes') int? get durationMinutes;@JsonKey(name: 'full_mark') int? get fullMark;@JsonKey(name: 'questions_count') int? get questionsCount;
/// Create a copy of CourseChapterQuizModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CourseChapterQuizModelCopyWith<CourseChapterQuizModel> get copyWith => _$CourseChapterQuizModelCopyWithImpl<CourseChapterQuizModel>(this as CourseChapterQuizModel, _$identity);

  /// Serializes this CourseChapterQuizModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CourseChapterQuizModel&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.durationMinutes, durationMinutes) || other.durationMinutes == durationMinutes)&&(identical(other.fullMark, fullMark) || other.fullMark == fullMark)&&(identical(other.questionsCount, questionsCount) || other.questionsCount == questionsCount));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,title,durationMinutes,fullMark,questionsCount);

@override
String toString() {
  return 'CourseChapterQuizModel(id: $id, title: $title, durationMinutes: $durationMinutes, fullMark: $fullMark, questionsCount: $questionsCount)';
}


}

/// @nodoc
abstract mixin class $CourseChapterQuizModelCopyWith<$Res>  {
  factory $CourseChapterQuizModelCopyWith(CourseChapterQuizModel value, $Res Function(CourseChapterQuizModel) _then) = _$CourseChapterQuizModelCopyWithImpl;
@useResult
$Res call({
 int id, String title,@JsonKey(name: 'duration_minutes') int? durationMinutes,@JsonKey(name: 'full_mark') int? fullMark,@JsonKey(name: 'questions_count') int? questionsCount
});




}
/// @nodoc
class _$CourseChapterQuizModelCopyWithImpl<$Res>
    implements $CourseChapterQuizModelCopyWith<$Res> {
  _$CourseChapterQuizModelCopyWithImpl(this._self, this._then);

  final CourseChapterQuizModel _self;
  final $Res Function(CourseChapterQuizModel) _then;

/// Create a copy of CourseChapterQuizModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? title = null,Object? durationMinutes = freezed,Object? fullMark = freezed,Object? questionsCount = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,durationMinutes: freezed == durationMinutes ? _self.durationMinutes : durationMinutes // ignore: cast_nullable_to_non_nullable
as int?,fullMark: freezed == fullMark ? _self.fullMark : fullMark // ignore: cast_nullable_to_non_nullable
as int?,questionsCount: freezed == questionsCount ? _self.questionsCount : questionsCount // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [CourseChapterQuizModel].
extension CourseChapterQuizModelPatterns on CourseChapterQuizModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CourseChapterQuizModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CourseChapterQuizModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CourseChapterQuizModel value)  $default,){
final _that = this;
switch (_that) {
case _CourseChapterQuizModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CourseChapterQuizModel value)?  $default,){
final _that = this;
switch (_that) {
case _CourseChapterQuizModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String title, @JsonKey(name: 'duration_minutes')  int? durationMinutes, @JsonKey(name: 'full_mark')  int? fullMark, @JsonKey(name: 'questions_count')  int? questionsCount)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CourseChapterQuizModel() when $default != null:
return $default(_that.id,_that.title,_that.durationMinutes,_that.fullMark,_that.questionsCount);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String title, @JsonKey(name: 'duration_minutes')  int? durationMinutes, @JsonKey(name: 'full_mark')  int? fullMark, @JsonKey(name: 'questions_count')  int? questionsCount)  $default,) {final _that = this;
switch (_that) {
case _CourseChapterQuizModel():
return $default(_that.id,_that.title,_that.durationMinutes,_that.fullMark,_that.questionsCount);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String title, @JsonKey(name: 'duration_minutes')  int? durationMinutes, @JsonKey(name: 'full_mark')  int? fullMark, @JsonKey(name: 'questions_count')  int? questionsCount)?  $default,) {final _that = this;
switch (_that) {
case _CourseChapterQuizModel() when $default != null:
return $default(_that.id,_that.title,_that.durationMinutes,_that.fullMark,_that.questionsCount);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CourseChapterQuizModel implements CourseChapterQuizModel {
  const _CourseChapterQuizModel({required this.id, required this.title, @JsonKey(name: 'duration_minutes') this.durationMinutes, @JsonKey(name: 'full_mark') this.fullMark, @JsonKey(name: 'questions_count') this.questionsCount});
  factory _CourseChapterQuizModel.fromJson(Map<String, dynamic> json) => _$CourseChapterQuizModelFromJson(json);

@override final  int id;
@override final  String title;
@override@JsonKey(name: 'duration_minutes') final  int? durationMinutes;
@override@JsonKey(name: 'full_mark') final  int? fullMark;
@override@JsonKey(name: 'questions_count') final  int? questionsCount;

/// Create a copy of CourseChapterQuizModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CourseChapterQuizModelCopyWith<_CourseChapterQuizModel> get copyWith => __$CourseChapterQuizModelCopyWithImpl<_CourseChapterQuizModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CourseChapterQuizModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CourseChapterQuizModel&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.durationMinutes, durationMinutes) || other.durationMinutes == durationMinutes)&&(identical(other.fullMark, fullMark) || other.fullMark == fullMark)&&(identical(other.questionsCount, questionsCount) || other.questionsCount == questionsCount));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,title,durationMinutes,fullMark,questionsCount);

@override
String toString() {
  return 'CourseChapterQuizModel(id: $id, title: $title, durationMinutes: $durationMinutes, fullMark: $fullMark, questionsCount: $questionsCount)';
}


}

/// @nodoc
abstract mixin class _$CourseChapterQuizModelCopyWith<$Res> implements $CourseChapterQuizModelCopyWith<$Res> {
  factory _$CourseChapterQuizModelCopyWith(_CourseChapterQuizModel value, $Res Function(_CourseChapterQuizModel) _then) = __$CourseChapterQuizModelCopyWithImpl;
@override @useResult
$Res call({
 int id, String title,@JsonKey(name: 'duration_minutes') int? durationMinutes,@JsonKey(name: 'full_mark') int? fullMark,@JsonKey(name: 'questions_count') int? questionsCount
});




}
/// @nodoc
class __$CourseChapterQuizModelCopyWithImpl<$Res>
    implements _$CourseChapterQuizModelCopyWith<$Res> {
  __$CourseChapterQuizModelCopyWithImpl(this._self, this._then);

  final _CourseChapterQuizModel _self;
  final $Res Function(_CourseChapterQuizModel) _then;

/// Create a copy of CourseChapterQuizModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? title = null,Object? durationMinutes = freezed,Object? fullMark = freezed,Object? questionsCount = freezed,}) {
  return _then(_CourseChapterQuizModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,durationMinutes: freezed == durationMinutes ? _self.durationMinutes : durationMinutes // ignore: cast_nullable_to_non_nullable
as int?,fullMark: freezed == fullMark ? _self.fullMark : fullMark // ignore: cast_nullable_to_non_nullable
as int?,questionsCount: freezed == questionsCount ? _self.questionsCount : questionsCount // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}


/// @nodoc
mixin _$CourseTeacherModel {

 int get id; String get name; String? get photo; String? get email; String? get phone;@JsonKey(name: 'university_id') String? get universityId; String? get role;@JsonKey(name: 'courses_count') int? get coursesCount;
/// Create a copy of CourseTeacherModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CourseTeacherModelCopyWith<CourseTeacherModel> get copyWith => _$CourseTeacherModelCopyWithImpl<CourseTeacherModel>(this as CourseTeacherModel, _$identity);

  /// Serializes this CourseTeacherModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CourseTeacherModel&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.photo, photo) || other.photo == photo)&&(identical(other.email, email) || other.email == email)&&(identical(other.phone, phone) || other.phone == phone)&&(identical(other.universityId, universityId) || other.universityId == universityId)&&(identical(other.role, role) || other.role == role)&&(identical(other.coursesCount, coursesCount) || other.coursesCount == coursesCount));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,photo,email,phone,universityId,role,coursesCount);

@override
String toString() {
  return 'CourseTeacherModel(id: $id, name: $name, photo: $photo, email: $email, phone: $phone, universityId: $universityId, role: $role, coursesCount: $coursesCount)';
}


}

/// @nodoc
abstract mixin class $CourseTeacherModelCopyWith<$Res>  {
  factory $CourseTeacherModelCopyWith(CourseTeacherModel value, $Res Function(CourseTeacherModel) _then) = _$CourseTeacherModelCopyWithImpl;
@useResult
$Res call({
 int id, String name, String? photo, String? email, String? phone,@JsonKey(name: 'university_id') String? universityId, String? role,@JsonKey(name: 'courses_count') int? coursesCount
});




}
/// @nodoc
class _$CourseTeacherModelCopyWithImpl<$Res>
    implements $CourseTeacherModelCopyWith<$Res> {
  _$CourseTeacherModelCopyWithImpl(this._self, this._then);

  final CourseTeacherModel _self;
  final $Res Function(CourseTeacherModel) _then;

/// Create a copy of CourseTeacherModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? photo = freezed,Object? email = freezed,Object? phone = freezed,Object? universityId = freezed,Object? role = freezed,Object? coursesCount = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,photo: freezed == photo ? _self.photo : photo // ignore: cast_nullable_to_non_nullable
as String?,email: freezed == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String?,phone: freezed == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String?,universityId: freezed == universityId ? _self.universityId : universityId // ignore: cast_nullable_to_non_nullable
as String?,role: freezed == role ? _self.role : role // ignore: cast_nullable_to_non_nullable
as String?,coursesCount: freezed == coursesCount ? _self.coursesCount : coursesCount // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [CourseTeacherModel].
extension CourseTeacherModelPatterns on CourseTeacherModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CourseTeacherModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CourseTeacherModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CourseTeacherModel value)  $default,){
final _that = this;
switch (_that) {
case _CourseTeacherModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CourseTeacherModel value)?  $default,){
final _that = this;
switch (_that) {
case _CourseTeacherModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String name,  String? photo,  String? email,  String? phone, @JsonKey(name: 'university_id')  String? universityId,  String? role, @JsonKey(name: 'courses_count')  int? coursesCount)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CourseTeacherModel() when $default != null:
return $default(_that.id,_that.name,_that.photo,_that.email,_that.phone,_that.universityId,_that.role,_that.coursesCount);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String name,  String? photo,  String? email,  String? phone, @JsonKey(name: 'university_id')  String? universityId,  String? role, @JsonKey(name: 'courses_count')  int? coursesCount)  $default,) {final _that = this;
switch (_that) {
case _CourseTeacherModel():
return $default(_that.id,_that.name,_that.photo,_that.email,_that.phone,_that.universityId,_that.role,_that.coursesCount);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String name,  String? photo,  String? email,  String? phone, @JsonKey(name: 'university_id')  String? universityId,  String? role, @JsonKey(name: 'courses_count')  int? coursesCount)?  $default,) {final _that = this;
switch (_that) {
case _CourseTeacherModel() when $default != null:
return $default(_that.id,_that.name,_that.photo,_that.email,_that.phone,_that.universityId,_that.role,_that.coursesCount);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CourseTeacherModel implements CourseTeacherModel {
  const _CourseTeacherModel({required this.id, required this.name, this.photo, this.email, this.phone, @JsonKey(name: 'university_id') this.universityId, this.role, @JsonKey(name: 'courses_count') this.coursesCount});
  factory _CourseTeacherModel.fromJson(Map<String, dynamic> json) => _$CourseTeacherModelFromJson(json);

@override final  int id;
@override final  String name;
@override final  String? photo;
@override final  String? email;
@override final  String? phone;
@override@JsonKey(name: 'university_id') final  String? universityId;
@override final  String? role;
@override@JsonKey(name: 'courses_count') final  int? coursesCount;

/// Create a copy of CourseTeacherModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CourseTeacherModelCopyWith<_CourseTeacherModel> get copyWith => __$CourseTeacherModelCopyWithImpl<_CourseTeacherModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CourseTeacherModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CourseTeacherModel&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.photo, photo) || other.photo == photo)&&(identical(other.email, email) || other.email == email)&&(identical(other.phone, phone) || other.phone == phone)&&(identical(other.universityId, universityId) || other.universityId == universityId)&&(identical(other.role, role) || other.role == role)&&(identical(other.coursesCount, coursesCount) || other.coursesCount == coursesCount));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,photo,email,phone,universityId,role,coursesCount);

@override
String toString() {
  return 'CourseTeacherModel(id: $id, name: $name, photo: $photo, email: $email, phone: $phone, universityId: $universityId, role: $role, coursesCount: $coursesCount)';
}


}

/// @nodoc
abstract mixin class _$CourseTeacherModelCopyWith<$Res> implements $CourseTeacherModelCopyWith<$Res> {
  factory _$CourseTeacherModelCopyWith(_CourseTeacherModel value, $Res Function(_CourseTeacherModel) _then) = __$CourseTeacherModelCopyWithImpl;
@override @useResult
$Res call({
 int id, String name, String? photo, String? email, String? phone,@JsonKey(name: 'university_id') String? universityId, String? role,@JsonKey(name: 'courses_count') int? coursesCount
});




}
/// @nodoc
class __$CourseTeacherModelCopyWithImpl<$Res>
    implements _$CourseTeacherModelCopyWith<$Res> {
  __$CourseTeacherModelCopyWithImpl(this._self, this._then);

  final _CourseTeacherModel _self;
  final $Res Function(_CourseTeacherModel) _then;

/// Create a copy of CourseTeacherModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? photo = freezed,Object? email = freezed,Object? phone = freezed,Object? universityId = freezed,Object? role = freezed,Object? coursesCount = freezed,}) {
  return _then(_CourseTeacherModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,photo: freezed == photo ? _self.photo : photo // ignore: cast_nullable_to_non_nullable
as String?,email: freezed == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String?,phone: freezed == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String?,universityId: freezed == universityId ? _self.universityId : universityId // ignore: cast_nullable_to_non_nullable
as String?,role: freezed == role ? _self.role : role // ignore: cast_nullable_to_non_nullable
as String?,coursesCount: freezed == coursesCount ? _self.coursesCount : coursesCount // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}

/// @nodoc
mixin _$CourseSpecializationModel {

 int get id; String get name; CourseCollegeModel? get college;
/// Create a copy of CourseSpecializationModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CourseSpecializationModelCopyWith<CourseSpecializationModel> get copyWith => _$CourseSpecializationModelCopyWithImpl<CourseSpecializationModel>(this as CourseSpecializationModel, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CourseSpecializationModel&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.college, college) || other.college == college));
}


@override
int get hashCode => Object.hash(runtimeType,id,name,college);

@override
String toString() {
  return 'CourseSpecializationModel(id: $id, name: $name, college: $college)';
}


}

/// @nodoc
abstract mixin class $CourseSpecializationModelCopyWith<$Res>  {
  factory $CourseSpecializationModelCopyWith(CourseSpecializationModel value, $Res Function(CourseSpecializationModel) _then) = _$CourseSpecializationModelCopyWithImpl;
@useResult
$Res call({
 int id, String name, CourseCollegeModel? college
});


$CourseCollegeModelCopyWith<$Res>? get college;

}
/// @nodoc
class _$CourseSpecializationModelCopyWithImpl<$Res>
    implements $CourseSpecializationModelCopyWith<$Res> {
  _$CourseSpecializationModelCopyWithImpl(this._self, this._then);

  final CourseSpecializationModel _self;
  final $Res Function(CourseSpecializationModel) _then;

/// Create a copy of CourseSpecializationModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? college = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,college: freezed == college ? _self.college : college // ignore: cast_nullable_to_non_nullable
as CourseCollegeModel?,
  ));
}
/// Create a copy of CourseSpecializationModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CourseCollegeModelCopyWith<$Res>? get college {
    if (_self.college == null) {
    return null;
  }

  return $CourseCollegeModelCopyWith<$Res>(_self.college!, (value) {
    return _then(_self.copyWith(college: value));
  });
}
}


/// Adds pattern-matching-related methods to [CourseSpecializationModel].
extension CourseSpecializationModelPatterns on CourseSpecializationModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CourseSpecializationModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CourseSpecializationModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CourseSpecializationModel value)  $default,){
final _that = this;
switch (_that) {
case _CourseSpecializationModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CourseSpecializationModel value)?  $default,){
final _that = this;
switch (_that) {
case _CourseSpecializationModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String name,  CourseCollegeModel? college)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CourseSpecializationModel() when $default != null:
return $default(_that.id,_that.name,_that.college);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String name,  CourseCollegeModel? college)  $default,) {final _that = this;
switch (_that) {
case _CourseSpecializationModel():
return $default(_that.id,_that.name,_that.college);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String name,  CourseCollegeModel? college)?  $default,) {final _that = this;
switch (_that) {
case _CourseSpecializationModel() when $default != null:
return $default(_that.id,_that.name,_that.college);case _:
  return null;

}
}

}

/// @nodoc


class _CourseSpecializationModel implements CourseSpecializationModel {
  const _CourseSpecializationModel({required this.id, required this.name, this.college});
  

@override final  int id;
@override final  String name;
@override final  CourseCollegeModel? college;

/// Create a copy of CourseSpecializationModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CourseSpecializationModelCopyWith<_CourseSpecializationModel> get copyWith => __$CourseSpecializationModelCopyWithImpl<_CourseSpecializationModel>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CourseSpecializationModel&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.college, college) || other.college == college));
}


@override
int get hashCode => Object.hash(runtimeType,id,name,college);

@override
String toString() {
  return 'CourseSpecializationModel(id: $id, name: $name, college: $college)';
}


}

/// @nodoc
abstract mixin class _$CourseSpecializationModelCopyWith<$Res> implements $CourseSpecializationModelCopyWith<$Res> {
  factory _$CourseSpecializationModelCopyWith(_CourseSpecializationModel value, $Res Function(_CourseSpecializationModel) _then) = __$CourseSpecializationModelCopyWithImpl;
@override @useResult
$Res call({
 int id, String name, CourseCollegeModel? college
});


@override $CourseCollegeModelCopyWith<$Res>? get college;

}
/// @nodoc
class __$CourseSpecializationModelCopyWithImpl<$Res>
    implements _$CourseSpecializationModelCopyWith<$Res> {
  __$CourseSpecializationModelCopyWithImpl(this._self, this._then);

  final _CourseSpecializationModel _self;
  final $Res Function(_CourseSpecializationModel) _then;

/// Create a copy of CourseSpecializationModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? college = freezed,}) {
  return _then(_CourseSpecializationModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,college: freezed == college ? _self.college : college // ignore: cast_nullable_to_non_nullable
as CourseCollegeModel?,
  ));
}

/// Create a copy of CourseSpecializationModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CourseCollegeModelCopyWith<$Res>? get college {
    if (_self.college == null) {
    return null;
  }

  return $CourseCollegeModelCopyWith<$Res>(_self.college!, (value) {
    return _then(_self.copyWith(college: value));
  });
}
}


/// @nodoc
mixin _$CourseCollegeModel {

 int get id; String get name;
/// Create a copy of CourseCollegeModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CourseCollegeModelCopyWith<CourseCollegeModel> get copyWith => _$CourseCollegeModelCopyWithImpl<CourseCollegeModel>(this as CourseCollegeModel, _$identity);

  /// Serializes this CourseCollegeModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CourseCollegeModel&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name);

@override
String toString() {
  return 'CourseCollegeModel(id: $id, name: $name)';
}


}

/// @nodoc
abstract mixin class $CourseCollegeModelCopyWith<$Res>  {
  factory $CourseCollegeModelCopyWith(CourseCollegeModel value, $Res Function(CourseCollegeModel) _then) = _$CourseCollegeModelCopyWithImpl;
@useResult
$Res call({
 int id, String name
});




}
/// @nodoc
class _$CourseCollegeModelCopyWithImpl<$Res>
    implements $CourseCollegeModelCopyWith<$Res> {
  _$CourseCollegeModelCopyWithImpl(this._self, this._then);

  final CourseCollegeModel _self;
  final $Res Function(CourseCollegeModel) _then;

/// Create a copy of CourseCollegeModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [CourseCollegeModel].
extension CourseCollegeModelPatterns on CourseCollegeModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CourseCollegeModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CourseCollegeModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CourseCollegeModel value)  $default,){
final _that = this;
switch (_that) {
case _CourseCollegeModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CourseCollegeModel value)?  $default,){
final _that = this;
switch (_that) {
case _CourseCollegeModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String name)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CourseCollegeModel() when $default != null:
return $default(_that.id,_that.name);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String name)  $default,) {final _that = this;
switch (_that) {
case _CourseCollegeModel():
return $default(_that.id,_that.name);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String name)?  $default,) {final _that = this;
switch (_that) {
case _CourseCollegeModel() when $default != null:
return $default(_that.id,_that.name);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CourseCollegeModel implements CourseCollegeModel {
  const _CourseCollegeModel({required this.id, required this.name});
  factory _CourseCollegeModel.fromJson(Map<String, dynamic> json) => _$CourseCollegeModelFromJson(json);

@override final  int id;
@override final  String name;

/// Create a copy of CourseCollegeModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CourseCollegeModelCopyWith<_CourseCollegeModel> get copyWith => __$CourseCollegeModelCopyWithImpl<_CourseCollegeModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CourseCollegeModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CourseCollegeModel&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name);

@override
String toString() {
  return 'CourseCollegeModel(id: $id, name: $name)';
}


}

/// @nodoc
abstract mixin class _$CourseCollegeModelCopyWith<$Res> implements $CourseCollegeModelCopyWith<$Res> {
  factory _$CourseCollegeModelCopyWith(_CourseCollegeModel value, $Res Function(_CourseCollegeModel) _then) = __$CourseCollegeModelCopyWithImpl;
@override @useResult
$Res call({
 int id, String name
});




}
/// @nodoc
class __$CourseCollegeModelCopyWithImpl<$Res>
    implements _$CourseCollegeModelCopyWith<$Res> {
  __$CourseCollegeModelCopyWithImpl(this._self, this._then);

  final _CourseCollegeModel _self;
  final $Res Function(_CourseCollegeModel) _then;

/// Create a copy of CourseCollegeModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,}) {
  return _then(_CourseCollegeModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
