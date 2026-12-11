// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
part of 'chapter_model_response.dart';

T _$identity<T>(T value) => value;

mixin _$ChaptersListResponse {
  List<ChapterModelResponse> get chapters;
  $ChaptersListResponseCopyWith<ChaptersListResponse> get copyWith =>
      _$ChaptersListResponseCopyWithImpl(this as ChaptersListResponse, _$identity);
  Map<String, dynamic> toJson() =>
      _$ChaptersListResponseToJson(this as _ChaptersListResponse);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other.runtimeType == runtimeType &&
          other is ChaptersListResponse &&
          const DeepCollectionEquality().equals(other.chapters, chapters));
  @override
  int get hashCode =>
      Object.hash(runtimeType, const DeepCollectionEquality().hash(chapters));
  @override
  String toString() => 'ChaptersListResponse(chapters: $chapters)';
}

abstract mixin class $ChaptersListResponseCopyWith<$Res> {
  factory $ChaptersListResponseCopyWith(
    ChaptersListResponse value,
    $Res Function(ChaptersListResponse) _then,
  ) = _$ChaptersListResponseCopyWithImpl;
  $Res call({List<ChapterModelResponse> chapters});
}

class _$ChaptersListResponseCopyWithImpl<$Res>
    implements $ChaptersListResponseCopyWith<$Res> {
  _$ChaptersListResponseCopyWithImpl(this._self, this._then);
  final ChaptersListResponse _self;
  final $Res Function(ChaptersListResponse) _then;
  @override
  $Res call({Object? chapters = null}) => _then(_self.copyWith(
        chapters: null == chapters
            ? _self.chapters
            : chapters as List<ChapterModelResponse>,
      ));
}

class _ChaptersListResponse implements ChaptersListResponse {
  const _ChaptersListResponse({this.chapters = const []});
  @override
  final List<ChapterModelResponse> chapters;
  @override
  $ChaptersListResponseCopyWith<_ChaptersListResponse> get copyWith =>
      __$ChaptersListResponseCopyWithImpl(this, _$identity);
  @override
  Map<String, dynamic> toJson() => _$ChaptersListResponseToJson(this);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other.runtimeType == runtimeType &&
          other is _ChaptersListResponse &&
          const DeepCollectionEquality().equals(other.chapters, chapters));
  @override
  int get hashCode =>
      Object.hash(runtimeType, const DeepCollectionEquality().hash(chapters));
  @override
  String toString() => 'ChaptersListResponse(chapters: $chapters)';
}

abstract mixin class _$ChaptersListResponseCopyWith<$Res>
    implements $ChaptersListResponseCopyWith<$Res> {
  factory _$ChaptersListResponseCopyWith(
    _ChaptersListResponse value,
    $Res Function(_ChaptersListResponse) _then,
  ) = __$ChaptersListResponseCopyWithImpl;
  @override
  $Res call({List<ChapterModelResponse> chapters});
}

class __$ChaptersListResponseCopyWithImpl<$Res>
    implements _$ChaptersListResponseCopyWith<$Res> {
  __$ChaptersListResponseCopyWithImpl(this._self, this._then);
  final _ChaptersListResponse _self;
  final $Res Function(_ChaptersListResponse) _then;
  @override
  $Res call({Object? chapters = null}) => _then(_ChaptersListResponse(
        chapters: null == chapters
            ? _self.chapters
            : chapters as List<ChapterModelResponse>,
      ));
}

mixin _$ChapterModelResponse {
  int get id;
  String get title;
  String? get description;
  @JsonKey(name: 'sort_order')
  int? get sortOrder;
  List<ChapterVideoModel> get videos;
  List<ChapterFileModel> get files;
  ChapterQuizModel? get quiz;
  $ChapterModelResponseCopyWith<ChapterModelResponse> get copyWith =>
      _$ChapterModelResponseCopyWithImpl(this as ChapterModelResponse, _$identity);
  Map<String, dynamic> toJson() =>
      _$ChapterModelResponseToJson(this as _ChapterModelResponse);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other.runtimeType == runtimeType &&
          other is ChapterModelResponse &&
          other.id == id &&
          other.title == title &&
          other.description == description &&
          other.sortOrder == sortOrder &&
          const DeepCollectionEquality().equals(other.videos, videos) &&
          const DeepCollectionEquality().equals(other.files, files) &&
          other.quiz == quiz);
  @override
  int get hashCode => Object.hash(
        runtimeType,
        id,
        title,
        description,
        sortOrder,
        const DeepCollectionEquality().hash(videos),
        const DeepCollectionEquality().hash(files),
        quiz,
      );
  @override
  String toString() =>
      'ChapterModelResponse(id: $id, title: $title, description: $description, sortOrder: $sortOrder, videos: $videos, files: $files, quiz: $quiz)';
}

abstract mixin class $ChapterModelResponseCopyWith<$Res> {
  factory $ChapterModelResponseCopyWith(
    ChapterModelResponse value,
    $Res Function(ChapterModelResponse) _then,
  ) = _$ChapterModelResponseCopyWithImpl;
  $Res call({
    int id,
    String title,
    String? description,
    @JsonKey(name: 'sort_order') int? sortOrder,
    List<ChapterVideoModel> videos,
    List<ChapterFileModel> files,
    ChapterQuizModel? quiz,
  });
}

class _$ChapterModelResponseCopyWithImpl<$Res>
    implements $ChapterModelResponseCopyWith<$Res> {
  _$ChapterModelResponseCopyWithImpl(this._self, this._then);
  final ChapterModelResponse _self;
  final $Res Function(ChapterModelResponse) _then;
  @override
  $Res call({
    Object? id = null,
    Object? title = null,
    Object? description = freezed,
    Object? sortOrder = freezed,
    Object? videos = null,
    Object? files = null,
    Object? quiz = freezed,
  }) =>
      _then(_self.copyWith(
        id: null == id ? _self.id : id as int,
        title: null == title ? _self.title : title as String,
        description:
            freezed == description ? _self.description : description as String?,
        sortOrder: freezed == sortOrder ? _self.sortOrder : sortOrder as int?,
        videos: null == videos ? _self.videos : videos as List<ChapterVideoModel>,
        files: null == files ? _self.files : files as List<ChapterFileModel>,
        quiz: freezed == quiz ? _self.quiz : quiz as ChapterQuizModel?,
      ));
}

class _ChapterModelResponse implements ChapterModelResponse {
  const _ChapterModelResponse({
    required this.id,
    required this.title,
    this.description,
    @JsonKey(name: 'sort_order') this.sortOrder,
    this.videos = const [],
    this.files = const [],
    this.quiz,
  });
  @override
  final int id;
  @override
  final String title;
  @override
  final String? description;
  @override
  @JsonKey(name: 'sort_order')
  final int? sortOrder;
  @override
  final List<ChapterVideoModel> videos;
  @override
  final List<ChapterFileModel> files;
  @override
  final ChapterQuizModel? quiz;
  @override
  $ChapterModelResponseCopyWith<_ChapterModelResponse> get copyWith =>
      __$ChapterModelResponseCopyWithImpl(this, _$identity);
  @override
  Map<String, dynamic> toJson() => _$ChapterModelResponseToJson(this);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other.runtimeType == runtimeType &&
          other is _ChapterModelResponse &&
          other.id == id &&
          other.title == title &&
          other.description == description &&
          other.sortOrder == sortOrder &&
          const DeepCollectionEquality().equals(other.videos, videos) &&
          const DeepCollectionEquality().equals(other.files, files) &&
          other.quiz == quiz);
  @override
  int get hashCode => Object.hash(
        runtimeType,
        id,
        title,
        description,
        sortOrder,
        const DeepCollectionEquality().hash(videos),
        const DeepCollectionEquality().hash(files),
        quiz,
      );
  @override
  String toString() =>
      'ChapterModelResponse(id: $id, title: $title, description: $description, sortOrder: $sortOrder, videos: $videos, files: $files, quiz: $quiz)';
}

abstract mixin class _$ChapterModelResponseCopyWith<$Res>
    implements $ChapterModelResponseCopyWith<$Res> {
  factory _$ChapterModelResponseCopyWith(
    _ChapterModelResponse value,
    $Res Function(_ChapterModelResponse) _then,
  ) = __$ChapterModelResponseCopyWithImpl;
  @override
  $Res call({
    int id,
    String title,
    String? description,
    @JsonKey(name: 'sort_order') int? sortOrder,
    List<ChapterVideoModel> videos,
    List<ChapterFileModel> files,
    ChapterQuizModel? quiz,
  });
}

class __$ChapterModelResponseCopyWithImpl<$Res>
    implements _$ChapterModelResponseCopyWith<$Res> {
  __$ChapterModelResponseCopyWithImpl(this._self, this._then);
  final _ChapterModelResponse _self;
  final $Res Function(_ChapterModelResponse) _then;
  @override
  $Res call({
    Object? id = null,
    Object? title = null,
    Object? description = freezed,
    Object? sortOrder = freezed,
    Object? videos = null,
    Object? files = null,
    Object? quiz = freezed,
  }) =>
      _then(_ChapterModelResponse(
        id: null == id ? _self.id : id as int,
        title: null == title ? _self.title : title as String,
        description:
            freezed == description ? _self.description : description as String?,
        sortOrder: freezed == sortOrder ? _self.sortOrder : sortOrder as int?,
        videos: null == videos ? _self.videos : videos as List<ChapterVideoModel>,
        files: null == files ? _self.files : files as List<ChapterFileModel>,
        quiz: freezed == quiz ? _self.quiz : quiz as ChapterQuizModel?,
      ));
}

mixin _$ChapterVideoModel {
  int get id;
  String? get title;
  String? get url;
  @JsonKey(name: 'duration_minutes')
  int? get durationMinutes;
  $ChapterVideoModelCopyWith<ChapterVideoModel> get copyWith =>
      _$ChapterVideoModelCopyWithImpl(this as ChapterVideoModel, _$identity);
  Map<String, dynamic> toJson() =>
      _$ChapterVideoModelToJson(this as _ChapterVideoModel);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other.runtimeType == runtimeType &&
          other is ChapterVideoModel &&
          other.id == id &&
          other.title == title &&
          other.url == url &&
          other.durationMinutes == durationMinutes);
  @override
  int get hashCode => Object.hash(runtimeType, id, title, url, durationMinutes);
  @override
  String toString() =>
      'ChapterVideoModel(id: $id, title: $title, url: $url, durationMinutes: $durationMinutes)';
}

abstract mixin class $ChapterVideoModelCopyWith<$Res> {
  factory $ChapterVideoModelCopyWith(
    ChapterVideoModel value,
    $Res Function(ChapterVideoModel) _then,
  ) = _$ChapterVideoModelCopyWithImpl;
  $Res call({
    int id,
    String? title,
    String? url,
    @JsonKey(name: 'duration_minutes') int? durationMinutes,
  });
}

class _$ChapterVideoModelCopyWithImpl<$Res>
    implements $ChapterVideoModelCopyWith<$Res> {
  _$ChapterVideoModelCopyWithImpl(this._self, this._then);
  final ChapterVideoModel _self;
  final $Res Function(ChapterVideoModel) _then;
  @override
  $Res call({
    Object? id = null,
    Object? title = freezed,
    Object? url = freezed,
    Object? durationMinutes = freezed,
  }) =>
      _then(_self.copyWith(
        id: null == id ? _self.id : id as int,
        title: freezed == title ? _self.title : title as String?,
        url: freezed == url ? _self.url : url as String?,
        durationMinutes: freezed == durationMinutes
            ? _self.durationMinutes
            : durationMinutes as int?,
      ));
}

class _ChapterVideoModel implements ChapterVideoModel {
  const _ChapterVideoModel({
    required this.id,
    this.title,
    this.url,
    @JsonKey(name: 'duration_minutes') this.durationMinutes,
  });
  @override
  final int id;
  @override
  final String? title;
  @override
  final String? url;
  @override
  @JsonKey(name: 'duration_minutes')
  final int? durationMinutes;
  @override
  $ChapterVideoModelCopyWith<_ChapterVideoModel> get copyWith =>
      __$ChapterVideoModelCopyWithImpl(this, _$identity);
  @override
  Map<String, dynamic> toJson() => _$ChapterVideoModelToJson(this);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other.runtimeType == runtimeType &&
          other is _ChapterVideoModel &&
          other.id == id &&
          other.title == title &&
          other.url == url &&
          other.durationMinutes == durationMinutes);
  @override
  int get hashCode => Object.hash(runtimeType, id, title, url, durationMinutes);
  @override
  String toString() =>
      'ChapterVideoModel(id: $id, title: $title, url: $url, durationMinutes: $durationMinutes)';
}

abstract mixin class _$ChapterVideoModelCopyWith<$Res>
    implements $ChapterVideoModelCopyWith<$Res> {
  factory _$ChapterVideoModelCopyWith(
    _ChapterVideoModel value,
    $Res Function(_ChapterVideoModel) _then,
  ) = __$ChapterVideoModelCopyWithImpl;
  @override
  $Res call({
    int id,
    String? title,
    String? url,
    @JsonKey(name: 'duration_minutes') int? durationMinutes,
  });
}

class __$ChapterVideoModelCopyWithImpl<$Res>
    implements _$ChapterVideoModelCopyWith<$Res> {
  __$ChapterVideoModelCopyWithImpl(this._self, this._then);
  final _ChapterVideoModel _self;
  final $Res Function(_ChapterVideoModel) _then;
  @override
  $Res call({
    Object? id = null,
    Object? title = freezed,
    Object? url = freezed,
    Object? durationMinutes = freezed,
  }) =>
      _then(_ChapterVideoModel(
        id: null == id ? _self.id : id as int,
        title: freezed == title ? _self.title : title as String?,
        url: freezed == url ? _self.url : url as String?,
        durationMinutes: freezed == durationMinutes
            ? _self.durationMinutes
            : durationMinutes as int?,
      ));
}

mixin _$ChapterFileModel {
  int get id;
  String get title;
  String? get type;
  String? get url;
  $ChapterFileModelCopyWith<ChapterFileModel> get copyWith =>
      _$ChapterFileModelCopyWithImpl(this as ChapterFileModel, _$identity);
  Map<String, dynamic> toJson() =>
      _$ChapterFileModelToJson(this as _ChapterFileModel);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other.runtimeType == runtimeType &&
          other is ChapterFileModel &&
          other.id == id &&
          other.title == title &&
          other.type == type &&
          other.url == url);
  @override
  int get hashCode => Object.hash(runtimeType, id, title, type, url);
  @override
  String toString() =>
      'ChapterFileModel(id: $id, title: $title, type: $type, url: $url)';
}

abstract mixin class $ChapterFileModelCopyWith<$Res> {
  factory $ChapterFileModelCopyWith(
    ChapterFileModel value,
    $Res Function(ChapterFileModel) _then,
  ) = _$ChapterFileModelCopyWithImpl;
  $Res call({int id, String title, String? type, String? url});
}

class _$ChapterFileModelCopyWithImpl<$Res>
    implements $ChapterFileModelCopyWith<$Res> {
  _$ChapterFileModelCopyWithImpl(this._self, this._then);
  final ChapterFileModel _self;
  final $Res Function(ChapterFileModel) _then;
  @override
  $Res call({
    Object? id = null,
    Object? title = null,
    Object? type = freezed,
    Object? url = freezed,
  }) =>
      _then(_self.copyWith(
        id: null == id ? _self.id : id as int,
        title: null == title ? _self.title : title as String,
        type: freezed == type ? _self.type : type as String?,
        url: freezed == url ? _self.url : url as String?,
      ));
}

class _ChapterFileModel implements ChapterFileModel {
  const _ChapterFileModel({
    required this.id,
    required this.title,
    this.type,
    this.url,
  });
  @override
  final int id;
  @override
  final String title;
  @override
  final String? type;
  @override
  final String? url;
  @override
  $ChapterFileModelCopyWith<_ChapterFileModel> get copyWith =>
      __$ChapterFileModelCopyWithImpl(this, _$identity);
  @override
  Map<String, dynamic> toJson() => _$ChapterFileModelToJson(this);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other.runtimeType == runtimeType &&
          other is _ChapterFileModel &&
          other.id == id &&
          other.title == title &&
          other.type == type &&
          other.url == url);
  @override
  int get hashCode => Object.hash(runtimeType, id, title, type, url);
  @override
  String toString() =>
      'ChapterFileModel(id: $id, title: $title, type: $type, url: $url)';
}

abstract mixin class _$ChapterFileModelCopyWith<$Res>
    implements $ChapterFileModelCopyWith<$Res> {
  factory _$ChapterFileModelCopyWith(
    _ChapterFileModel value,
    $Res Function(_ChapterFileModel) _then,
  ) = __$ChapterFileModelCopyWithImpl;
  @override
  $Res call({int id, String title, String? type, String? url});
}

class __$ChapterFileModelCopyWithImpl<$Res>
    implements _$ChapterFileModelCopyWith<$Res> {
  __$ChapterFileModelCopyWithImpl(this._self, this._then);
  final _ChapterFileModel _self;
  final $Res Function(_ChapterFileModel) _then;
  @override
  $Res call({
    Object? id = null,
    Object? title = null,
    Object? type = freezed,
    Object? url = freezed,
  }) =>
      _then(_ChapterFileModel(
        id: null == id ? _self.id : id as int,
        title: null == title ? _self.title : title as String,
        type: freezed == type ? _self.type : type as String?,
        url: freezed == url ? _self.url : url as String?,
      ));
}

mixin _$ChapterQuizModel {
  int get id;
  String get title;
  @JsonKey(name: 'duration_minutes')
  int? get durationMinutes;
  @JsonKey(name: 'full_mark')
  int? get fullMark;
  @JsonKey(name: 'questions_count')
  int? get questionsCount;
  $ChapterQuizModelCopyWith<ChapterQuizModel> get copyWith =>
      _$ChapterQuizModelCopyWithImpl(this as ChapterQuizModel, _$identity);
  Map<String, dynamic> toJson() =>
      _$ChapterQuizModelToJson(this as _ChapterQuizModel);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other.runtimeType == runtimeType &&
          other is ChapterQuizModel &&
          other.id == id &&
          other.title == title &&
          other.durationMinutes == durationMinutes &&
          other.fullMark == fullMark &&
          other.questionsCount == questionsCount);
  @override
  int get hashCode => Object.hash(
        runtimeType,
        id,
        title,
        durationMinutes,
        fullMark,
        questionsCount,
      );
  @override
  String toString() =>
      'ChapterQuizModel(id: $id, title: $title, durationMinutes: $durationMinutes, fullMark: $fullMark, questionsCount: $questionsCount)';
}

abstract mixin class $ChapterQuizModelCopyWith<$Res> {
  factory $ChapterQuizModelCopyWith(
    ChapterQuizModel value,
    $Res Function(ChapterQuizModel) _then,
  ) = _$ChapterQuizModelCopyWithImpl;
  $Res call({
    int id,
    String title,
    @JsonKey(name: 'duration_minutes') int? durationMinutes,
    @JsonKey(name: 'full_mark') int? fullMark,
    @JsonKey(name: 'questions_count') int? questionsCount,
  });
}

class _$ChapterQuizModelCopyWithImpl<$Res>
    implements $ChapterQuizModelCopyWith<$Res> {
  _$ChapterQuizModelCopyWithImpl(this._self, this._then);
  final ChapterQuizModel _self;
  final $Res Function(ChapterQuizModel) _then;
  @override
  $Res call({
    Object? id = null,
    Object? title = null,
    Object? durationMinutes = freezed,
    Object? fullMark = freezed,
    Object? questionsCount = freezed,
  }) =>
      _then(_self.copyWith(
        id: null == id ? _self.id : id as int,
        title: null == title ? _self.title : title as String,
        durationMinutes: freezed == durationMinutes
            ? _self.durationMinutes
            : durationMinutes as int?,
        fullMark: freezed == fullMark ? _self.fullMark : fullMark as int?,
        questionsCount: freezed == questionsCount
            ? _self.questionsCount
            : questionsCount as int?,
      ));
}

class _ChapterQuizModel implements ChapterQuizModel {
  const _ChapterQuizModel({
    required this.id,
    required this.title,
    @JsonKey(name: 'duration_minutes') this.durationMinutes,
    @JsonKey(name: 'full_mark') this.fullMark,
    @JsonKey(name: 'questions_count') this.questionsCount,
  });
  @override
  final int id;
  @override
  final String title;
  @override
  @JsonKey(name: 'duration_minutes')
  final int? durationMinutes;
  @override
  @JsonKey(name: 'full_mark')
  final int? fullMark;
  @override
  @JsonKey(name: 'questions_count')
  final int? questionsCount;
  @override
  $ChapterQuizModelCopyWith<_ChapterQuizModel> get copyWith =>
      __$ChapterQuizModelCopyWithImpl(this, _$identity);
  @override
  Map<String, dynamic> toJson() => _$ChapterQuizModelToJson(this);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other.runtimeType == runtimeType &&
          other is _ChapterQuizModel &&
          other.id == id &&
          other.title == title &&
          other.durationMinutes == durationMinutes &&
          other.fullMark == fullMark &&
          other.questionsCount == questionsCount);
  @override
  int get hashCode => Object.hash(
        runtimeType,
        id,
        title,
        durationMinutes,
        fullMark,
        questionsCount,
      );
  @override
  String toString() =>
      'ChapterQuizModel(id: $id, title: $title, durationMinutes: $durationMinutes, fullMark: $fullMark, questionsCount: $questionsCount)';
}

abstract mixin class _$ChapterQuizModelCopyWith<$Res>
    implements $ChapterQuizModelCopyWith<$Res> {
  factory _$ChapterQuizModelCopyWith(
    _ChapterQuizModel value,
    $Res Function(_ChapterQuizModel) _then,
  ) = __$ChapterQuizModelCopyWithImpl;
  @override
  $Res call({
    int id,
    String title,
    @JsonKey(name: 'duration_minutes') int? durationMinutes,
    @JsonKey(name: 'full_mark') int? fullMark,
    @JsonKey(name: 'questions_count') int? questionsCount,
  });
}

class __$ChapterQuizModelCopyWithImpl<$Res>
    implements _$ChapterQuizModelCopyWith<$Res> {
  __$ChapterQuizModelCopyWithImpl(this._self, this._then);
  final _ChapterQuizModel _self;
  final $Res Function(_ChapterQuizModel) _then;
  @override
  $Res call({
    Object? id = null,
    Object? title = null,
    Object? durationMinutes = freezed,
    Object? fullMark = freezed,
    Object? questionsCount = freezed,
  }) =>
      _then(_ChapterQuizModel(
        id: null == id ? _self.id : id as int,
        title: null == title ? _self.title : title as String,
        durationMinutes: freezed == durationMinutes
            ? _self.durationMinutes
            : durationMinutes as int?,
        fullMark: freezed == fullMark ? _self.fullMark : fullMark as int?,
        questionsCount: freezed == questionsCount
            ? _self.questionsCount
            : questionsCount as int?,
      ));
}
