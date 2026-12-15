import 'package:freezed_annotation/freezed_annotation.dart';

part 'me_model_response.freezed.dart';
part 'me_model_response.g.dart';

@freezed
abstract class MeModelResponse with _$MeModelResponse {
  const factory MeModelResponse({
    required int id,
    required String name,
    @JsonKey(name: 'university_id') String? universityId,
    String? email,
    String? role,
    MeCollegeModel? college,
  }) = _MeModelResponse;

  factory MeModelResponse.fromJson(Map<String, dynamic> json) {
    final user = _asMap(json['user']) ?? json;
    final college = _asMap(user['college']);
    return MeModelResponse(
      id: _asInt(user['id']) ?? 0,
      name: _asString(user['name']) ?? '',
      universityId: _asString(user['university_id']),
      email: _asString(user['email']),
      role: _asString(user['role']),
      college: college == null ? null : MeCollegeModel.fromJson(college),
    );
  }
}

@freezed
abstract class MeCollegeModel with _$MeCollegeModel {
  const factory MeCollegeModel({
    required int id,
    required String name,
  }) = _MeCollegeModel;

  factory MeCollegeModel.fromJson(Map<String, dynamic> json) => MeCollegeModel(
    id: _asInt(json['id']) ?? 0,
    name: _asString(json['name']) ?? '',
  );
}

Map<String, dynamic>? _asMap(dynamic value) {
  if (value is Map<String, dynamic>) return value;
  if (value is Map) {
    return value.map((key, item) => MapEntry(key.toString(), item));
  }
  return null;
}

int? _asInt(dynamic value) {
  if (value is int) return value;
  if (value is num) return value.toInt();
  if (value is String) return int.tryParse(value);
  return null;
}

String? _asString(dynamic value) {
  if (value == null) return null;
  if (value is String) return value;
  return value.toString();
}
