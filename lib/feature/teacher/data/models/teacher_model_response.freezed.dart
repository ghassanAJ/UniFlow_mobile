// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'teacher_model_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

mixin _$TeachersListResponse {
  List<TeacherModelResponse> get teachers;
  @JsonKey(includeFromJson: false, includeToJson: false)
  $TeachersListResponseCopyWith<TeachersListResponse> get copyWith =>
      _$TeachersListResponseCopyWithImpl(this as TeachersListResponse, _$identity);
  Map<String, dynamic> toJson();
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other.runtimeType == runtimeType &&
          other is TeachersListResponse &&
          const DeepCollectionEquality().equals(other.teachers, teachers));
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, const DeepCollectionEquality().hash(teachers));
  @override
  String toString() => 'TeachersListResponse(teachers: $teachers)';
}

abstract mixin class $TeachersListResponseCopyWith<$Res> {
  factory $TeachersListResponseCopyWith(
          TeachersListResponse value, $Res Function(TeachersListResponse) _then) =
      _$TeachersListResponseCopyWithImpl;
  $Res call({List<TeacherModelResponse> teachers});
}

class _$TeachersListResponseCopyWithImpl<$Res>
    implements $TeachersListResponseCopyWith<$Res> {
  _$TeachersListResponseCopyWithImpl(this._self, this._then);
  final TeachersListResponse _self;
  final $Res Function(TeachersListResponse) _then;
  @override
  $Res call({Object? teachers = null}) => _then(_self.copyWith(
        teachers: null == teachers
            ? _self.teachers
            : teachers as List<TeacherModelResponse>,
      ));
}

class _TeachersListResponse implements TeachersListResponse {
  const _TeachersListResponse({this.teachers = const []});
  factory _TeachersListResponse.fromJson(Map<String, dynamic> json) =>
      _$TeachersListResponseFromJson(json);
  @override
  final List<TeacherModelResponse> teachers;
  @override
  $TeachersListResponseCopyWith<_TeachersListResponse> get copyWith =>
      __$TeachersListResponseCopyWithImpl(this, _$identity);
  @override
  Map<String, dynamic> toJson() => _$TeachersListResponseToJson(this);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other.runtimeType == runtimeType &&
          other is _TeachersListResponse &&
          const DeepCollectionEquality().equals(other.teachers, teachers));
  @override
  int get hashCode =>
      Object.hash(runtimeType, const DeepCollectionEquality().hash(teachers));
  @override
  String toString() => 'TeachersListResponse(teachers: $teachers)';
}

abstract mixin class _$TeachersListResponseCopyWith<$Res>
    implements $TeachersListResponseCopyWith<$Res> {
  factory _$TeachersListResponseCopyWith(_TeachersListResponse value,
          $Res Function(_TeachersListResponse) _then) =
      __$TeachersListResponseCopyWithImpl;
  @override
  $Res call({List<TeacherModelResponse> teachers});
}

class __$TeachersListResponseCopyWithImpl<$Res>
    implements _$TeachersListResponseCopyWith<$Res> {
  __$TeachersListResponseCopyWithImpl(this._self, this._then);
  final _TeachersListResponse _self;
  final $Res Function(_TeachersListResponse) _then;
  @override
  $Res call({Object? teachers = null}) => _then(_TeachersListResponse(
        teachers: null == teachers
            ? _self.teachers
            : teachers as List<TeacherModelResponse>,
      ));
}

mixin _$TeacherDetailsResponse {
  TeacherModelResponse get teacher;
  @JsonKey(includeFromJson: false, includeToJson: false)
  $TeacherDetailsResponseCopyWith<TeacherDetailsResponse> get copyWith =>
      _$TeacherDetailsResponseCopyWithImpl(
          this as TeacherDetailsResponse, _$identity);
  Map<String, dynamic> toJson();
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other.runtimeType == runtimeType &&
          other is TeacherDetailsResponse &&
          (identical(other.teacher, teacher) || other.teacher == teacher));
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, teacher);
  @override
  String toString() => 'TeacherDetailsResponse(teacher: $teacher)';
}

abstract mixin class $TeacherDetailsResponseCopyWith<$Res> {
  factory $TeacherDetailsResponseCopyWith(TeacherDetailsResponse value,
          $Res Function(TeacherDetailsResponse) _then) =
      _$TeacherDetailsResponseCopyWithImpl;
  $Res call({TeacherModelResponse teacher});
}

class _$TeacherDetailsResponseCopyWithImpl<$Res>
    implements $TeacherDetailsResponseCopyWith<$Res> {
  _$TeacherDetailsResponseCopyWithImpl(this._self, this._then);
  final TeacherDetailsResponse _self;
  final $Res Function(TeacherDetailsResponse) _then;
  @override
  $Res call({Object? teacher = null}) => _then(_self.copyWith(
        teacher: null == teacher
            ? _self.teacher
            : teacher as TeacherModelResponse,
      ));
}

class _TeacherDetailsResponse implements TeacherDetailsResponse {
  const _TeacherDetailsResponse({required this.teacher});
  factory _TeacherDetailsResponse.fromJson(Map<String, dynamic> json) =>
      _$TeacherDetailsResponseFromJson(json);
  @override
  final TeacherModelResponse teacher;
  @override
  $TeacherDetailsResponseCopyWith<_TeacherDetailsResponse> get copyWith =>
      __$TeacherDetailsResponseCopyWithImpl(this, _$identity);
  @override
  Map<String, dynamic> toJson() => _$TeacherDetailsResponseToJson(this);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other.runtimeType == runtimeType &&
          other is _TeacherDetailsResponse &&
          (identical(other.teacher, teacher) || other.teacher == teacher));
  @override
  int get hashCode => Object.hash(runtimeType, teacher);
  @override
  String toString() => 'TeacherDetailsResponse(teacher: $teacher)';
}

abstract mixin class _$TeacherDetailsResponseCopyWith<$Res>
    implements $TeacherDetailsResponseCopyWith<$Res> {
  factory _$TeacherDetailsResponseCopyWith(_TeacherDetailsResponse value,
          $Res Function(_TeacherDetailsResponse) _then) =
      __$TeacherDetailsResponseCopyWithImpl;
  @override
  $Res call({TeacherModelResponse teacher});
}

class __$TeacherDetailsResponseCopyWithImpl<$Res>
    implements _$TeacherDetailsResponseCopyWith<$Res> {
  __$TeacherDetailsResponseCopyWithImpl(this._self, this._then);
  final _TeacherDetailsResponse _self;
  final $Res Function(_TeacherDetailsResponse) _then;
  @override
  $Res call({Object? teacher = null}) => _then(_TeacherDetailsResponse(
        teacher: null == teacher
            ? _self.teacher
            : teacher as TeacherModelResponse,
      ));
}

mixin _$TeacherModelResponse {
  int get id;
  String get name;
  String? get photo;
  String? get email;
  String? get phone;
  @JsonKey(name: 'university_id')
  String? get universityId;
  String? get role;
  @JsonKey(name: 'courses_count')
  int? get coursesCount;
  List<TeacherCourseSummary> get courses;
  @JsonKey(includeFromJson: false, includeToJson: false)
  $TeacherModelResponseCopyWith<TeacherModelResponse> get copyWith =>
      _$TeacherModelResponseCopyWithImpl(
          this as TeacherModelResponse, _$identity);
  Map<String, dynamic> toJson();
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other.runtimeType == runtimeType &&
          other is TeacherModelResponse &&
          other.id == id &&
          other.name == name &&
          other.photo == photo &&
          other.email == email &&
          other.phone == phone &&
          other.universityId == universityId &&
          other.role == role &&
          other.coursesCount == coursesCount &&
          const DeepCollectionEquality().equals(other.courses, courses));
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
        runtimeType,
        id,
        name,
        photo,
        email,
        phone,
        universityId,
        role,
        coursesCount,
        const DeepCollectionEquality().hash(courses),
      );
  @override
  String toString() =>
      'TeacherModelResponse(id: $id, name: $name, photo: $photo, email: $email, phone: $phone, universityId: $universityId, role: $role, coursesCount: $coursesCount, courses: $courses)';
}

abstract mixin class $TeacherModelResponseCopyWith<$Res> {
  factory $TeacherModelResponseCopyWith(
          TeacherModelResponse value, $Res Function(TeacherModelResponse) _then) =
      _$TeacherModelResponseCopyWithImpl;
  $Res call({
    int id,
    String name,
    String? photo,
    String? email,
    String? phone,
    @JsonKey(name: 'university_id') String? universityId,
    String? role,
    @JsonKey(name: 'courses_count') int? coursesCount,
    List<TeacherCourseSummary> courses,
  });
}

class _$TeacherModelResponseCopyWithImpl<$Res>
    implements $TeacherModelResponseCopyWith<$Res> {
  _$TeacherModelResponseCopyWithImpl(this._self, this._then);
  final TeacherModelResponse _self;
  final $Res Function(TeacherModelResponse) _then;
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? photo = freezed,
    Object? email = freezed,
    Object? phone = freezed,
    Object? universityId = freezed,
    Object? role = freezed,
    Object? coursesCount = freezed,
    Object? courses = null,
  }) =>
      _then(_self.copyWith(
        id: null == id ? _self.id : id as int,
        name: null == name ? _self.name : name as String,
        photo: freezed == photo ? _self.photo : photo as String?,
        email: freezed == email ? _self.email : email as String?,
        phone: freezed == phone ? _self.phone : phone as String?,
        universityId: freezed == universityId
            ? _self.universityId
            : universityId as String?,
        role: freezed == role ? _self.role : role as String?,
        coursesCount: freezed == coursesCount
            ? _self.coursesCount
            : coursesCount as int?,
        courses: null == courses
            ? _self.courses
            : courses as List<TeacherCourseSummary>,
      ));
}

class _TeacherModelResponse implements TeacherModelResponse {
  const _TeacherModelResponse({
    required this.id,
    required this.name,
    this.photo,
    this.email,
    this.phone,
    @JsonKey(name: 'university_id') this.universityId,
    this.role,
    @JsonKey(name: 'courses_count') this.coursesCount,
    this.courses = const [],
  });
  factory _TeacherModelResponse.fromJson(Map<String, dynamic> json) =>
      _$TeacherModelResponseFromJson(json);
  @override
  final int id;
  @override
  final String name;
  @override
  final String? photo;
  @override
  final String? email;
  @override
  final String? phone;
  @override
  @JsonKey(name: 'university_id')
  final String? universityId;
  @override
  final String? role;
  @override
  @JsonKey(name: 'courses_count')
  final int? coursesCount;
  @override
  final List<TeacherCourseSummary> courses;
  @override
  $TeacherModelResponseCopyWith<_TeacherModelResponse> get copyWith =>
      __$TeacherModelResponseCopyWithImpl(this, _$identity);
  @override
  Map<String, dynamic> toJson() => _$TeacherModelResponseToJson(this);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other.runtimeType == runtimeType &&
          other is _TeacherModelResponse &&
          other.id == id &&
          other.name == name &&
          other.photo == photo &&
          other.email == email &&
          other.phone == phone &&
          other.universityId == universityId &&
          other.role == role &&
          other.coursesCount == coursesCount &&
          const DeepCollectionEquality().equals(other.courses, courses));
  @override
  int get hashCode => Object.hash(
        runtimeType,
        id,
        name,
        photo,
        email,
        phone,
        universityId,
        role,
        coursesCount,
        const DeepCollectionEquality().hash(courses),
      );
  @override
  String toString() =>
      'TeacherModelResponse(id: $id, name: $name, photo: $photo, email: $email, phone: $phone, universityId: $universityId, role: $role, coursesCount: $coursesCount, courses: $courses)';
}

abstract mixin class _$TeacherModelResponseCopyWith<$Res>
    implements $TeacherModelResponseCopyWith<$Res> {
  factory _$TeacherModelResponseCopyWith(_TeacherModelResponse value,
          $Res Function(_TeacherModelResponse) _then) =
      __$TeacherModelResponseCopyWithImpl;
  @override
  $Res call({
    int id,
    String name,
    String? photo,
    String? email,
    String? phone,
    @JsonKey(name: 'university_id') String? universityId,
    String? role,
    @JsonKey(name: 'courses_count') int? coursesCount,
    List<TeacherCourseSummary> courses,
  });
}

class __$TeacherModelResponseCopyWithImpl<$Res>
    implements _$TeacherModelResponseCopyWith<$Res> {
  __$TeacherModelResponseCopyWithImpl(this._self, this._then);
  final _TeacherModelResponse _self;
  final $Res Function(_TeacherModelResponse) _then;
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? photo = freezed,
    Object? email = freezed,
    Object? phone = freezed,
    Object? universityId = freezed,
    Object? role = freezed,
    Object? coursesCount = freezed,
    Object? courses = null,
  }) =>
      _then(_TeacherModelResponse(
        id: null == id ? _self.id : id as int,
        name: null == name ? _self.name : name as String,
        photo: freezed == photo ? _self.photo : photo as String?,
        email: freezed == email ? _self.email : email as String?,
        phone: freezed == phone ? _self.phone : phone as String?,
        universityId: freezed == universityId
            ? _self.universityId
            : universityId as String?,
        role: freezed == role ? _self.role : role as String?,
        coursesCount: freezed == coursesCount
            ? _self.coursesCount
            : coursesCount as int?,
        courses: null == courses
            ? _self.courses
            : courses as List<TeacherCourseSummary>,
      ));
}

mixin _$TeacherCourseSummary {
  int get id;
  String get title;
  String? get status;
  String? get type;
  TeacherCourseSpecialization? get specialization;
  @JsonKey(includeFromJson: false, includeToJson: false)
  $TeacherCourseSummaryCopyWith<TeacherCourseSummary> get copyWith =>
      _$TeacherCourseSummaryCopyWithImpl(
          this as TeacherCourseSummary, _$identity);
  Map<String, dynamic> toJson();
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other.runtimeType == runtimeType &&
          other is TeacherCourseSummary &&
          other.id == id &&
          other.title == title &&
          other.status == status &&
          other.type == type &&
          other.specialization == specialization);
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, id, title, status, type, specialization);
  @override
  String toString() =>
      'TeacherCourseSummary(id: $id, title: $title, status: $status, type: $type, specialization: $specialization)';
}

abstract mixin class $TeacherCourseSummaryCopyWith<$Res> {
  factory $TeacherCourseSummaryCopyWith(
          TeacherCourseSummary value, $Res Function(TeacherCourseSummary) _then) =
      _$TeacherCourseSummaryCopyWithImpl;
  $Res call({
    int id,
    String title,
    String? status,
    String? type,
    TeacherCourseSpecialization? specialization,
  });
}

class _$TeacherCourseSummaryCopyWithImpl<$Res>
    implements $TeacherCourseSummaryCopyWith<$Res> {
  _$TeacherCourseSummaryCopyWithImpl(this._self, this._then);
  final TeacherCourseSummary _self;
  final $Res Function(TeacherCourseSummary) _then;
  @override
  $Res call({
    Object? id = null,
    Object? title = null,
    Object? status = freezed,
    Object? type = freezed,
    Object? specialization = freezed,
  }) =>
      _then(_self.copyWith(
        id: null == id ? _self.id : id as int,
        title: null == title ? _self.title : title as String,
        status: freezed == status ? _self.status : status as String?,
        type: freezed == type ? _self.type : type as String?,
        specialization: freezed == specialization
            ? _self.specialization
            : specialization as TeacherCourseSpecialization?,
      ));
}

class _TeacherCourseSummary implements TeacherCourseSummary {
  const _TeacherCourseSummary({
    required this.id,
    required this.title,
    this.status,
    this.type,
    this.specialization,
  });
  factory _TeacherCourseSummary.fromJson(Map<String, dynamic> json) =>
      _$TeacherCourseSummaryFromJson(json);
  @override
  final int id;
  @override
  final String title;
  @override
  final String? status;
  @override
  final String? type;
  @override
  final TeacherCourseSpecialization? specialization;
  @override
  $TeacherCourseSummaryCopyWith<_TeacherCourseSummary> get copyWith =>
      __$TeacherCourseSummaryCopyWithImpl(this, _$identity);
  @override
  Map<String, dynamic> toJson() => _$TeacherCourseSummaryToJson(this);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other.runtimeType == runtimeType &&
          other is _TeacherCourseSummary &&
          other.id == id &&
          other.title == title &&
          other.status == status &&
          other.type == type &&
          other.specialization == specialization);
  @override
  int get hashCode =>
      Object.hash(runtimeType, id, title, status, type, specialization);
  @override
  String toString() =>
      'TeacherCourseSummary(id: $id, title: $title, status: $status, type: $type, specialization: $specialization)';
}

abstract mixin class _$TeacherCourseSummaryCopyWith<$Res>
    implements $TeacherCourseSummaryCopyWith<$Res> {
  factory _$TeacherCourseSummaryCopyWith(_TeacherCourseSummary value,
          $Res Function(_TeacherCourseSummary) _then) =
      __$TeacherCourseSummaryCopyWithImpl;
  @override
  $Res call({
    int id,
    String title,
    String? status,
    String? type,
    TeacherCourseSpecialization? specialization,
  });
}

class __$TeacherCourseSummaryCopyWithImpl<$Res>
    implements _$TeacherCourseSummaryCopyWith<$Res> {
  __$TeacherCourseSummaryCopyWithImpl(this._self, this._then);
  final _TeacherCourseSummary _self;
  final $Res Function(_TeacherCourseSummary) _then;
  @override
  $Res call({
    Object? id = null,
    Object? title = null,
    Object? status = freezed,
    Object? type = freezed,
    Object? specialization = freezed,
  }) =>
      _then(_TeacherCourseSummary(
        id: null == id ? _self.id : id as int,
        title: null == title ? _self.title : title as String,
        status: freezed == status ? _self.status : status as String?,
        type: freezed == type ? _self.type : type as String?,
        specialization: freezed == specialization
            ? _self.specialization
            : specialization as TeacherCourseSpecialization?,
      ));
}

mixin _$TeacherCourseSpecialization {
  int get id;
  String get name;
  @JsonKey(includeFromJson: false, includeToJson: false)
  $TeacherCourseSpecializationCopyWith<TeacherCourseSpecialization>
      get copyWith => _$TeacherCourseSpecializationCopyWithImpl(
          this as TeacherCourseSpecialization, _$identity);
  Map<String, dynamic> toJson();
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other.runtimeType == runtimeType &&
          other is TeacherCourseSpecialization &&
          other.id == id &&
          other.name == name);
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, id, name);
  @override
  String toString() => 'TeacherCourseSpecialization(id: $id, name: $name)';
}

abstract mixin class $TeacherCourseSpecializationCopyWith<$Res> {
  factory $TeacherCourseSpecializationCopyWith(
          TeacherCourseSpecialization value,
          $Res Function(TeacherCourseSpecialization) _then) =
      _$TeacherCourseSpecializationCopyWithImpl;
  $Res call({int id, String name});
}

class _$TeacherCourseSpecializationCopyWithImpl<$Res>
    implements $TeacherCourseSpecializationCopyWith<$Res> {
  _$TeacherCourseSpecializationCopyWithImpl(this._self, this._then);
  final TeacherCourseSpecialization _self;
  final $Res Function(TeacherCourseSpecialization) _then;
  @override
  $Res call({Object? id = null, Object? name = null}) => _then(_self.copyWith(
        id: null == id ? _self.id : id as int,
        name: null == name ? _self.name : name as String,
      ));
}

class _TeacherCourseSpecialization implements TeacherCourseSpecialization {
  const _TeacherCourseSpecialization({required this.id, required this.name});
  factory _TeacherCourseSpecialization.fromJson(Map<String, dynamic> json) =>
      _$TeacherCourseSpecializationFromJson(json);
  @override
  final int id;
  @override
  final String name;
  @override
  $TeacherCourseSpecializationCopyWith<_TeacherCourseSpecialization>
      get copyWith =>
          __$TeacherCourseSpecializationCopyWithImpl(this, _$identity);
  @override
  Map<String, dynamic> toJson() => _$TeacherCourseSpecializationToJson(this);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other.runtimeType == runtimeType &&
          other is _TeacherCourseSpecialization &&
          other.id == id &&
          other.name == name);
  @override
  int get hashCode => Object.hash(runtimeType, id, name);
  @override
  String toString() => 'TeacherCourseSpecialization(id: $id, name: $name)';
}

abstract mixin class _$TeacherCourseSpecializationCopyWith<$Res>
    implements $TeacherCourseSpecializationCopyWith<$Res> {
  factory _$TeacherCourseSpecializationCopyWith(
          _TeacherCourseSpecialization value,
          $Res Function(_TeacherCourseSpecialization) _then) =
      __$TeacherCourseSpecializationCopyWithImpl;
  @override
  $Res call({int id, String name});
}

class __$TeacherCourseSpecializationCopyWithImpl<$Res>
    implements _$TeacherCourseSpecializationCopyWith<$Res> {
  __$TeacherCourseSpecializationCopyWithImpl(this._self, this._then);
  final _TeacherCourseSpecialization _self;
  final $Res Function(_TeacherCourseSpecialization) _then;
  @override
  $Res call({Object? id = null, Object? name = null}) =>
      _then(_TeacherCourseSpecialization(
        id: null == id ? _self.id : id as int,
        name: null == name ? _self.name : name as String,
      ));
}

// dart format on
