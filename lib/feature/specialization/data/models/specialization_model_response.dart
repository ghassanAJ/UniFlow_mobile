import 'package:freezed_annotation/freezed_annotation.dart';

part 'specialization_model_response.freezed.dart';
part 'specialization_model_response.g.dart';

@freezed
abstract class SpecializationsListResponse with _$SpecializationsListResponse {
  const factory SpecializationsListResponse({
    @Default([]) List<SpecializationModelResponse> specializations,
  }) = _SpecializationsListResponse;

  factory SpecializationsListResponse.fromJson(Map<String, dynamic> json) {
    final raw = json['specializations'];
    if (raw is! List) return const SpecializationsListResponse();
    final items = <SpecializationModelResponse>[];
    for (final item in raw) {
      final map = _asMap(item);
      if (map == null) continue;
      items.add(SpecializationModelResponse.fromJson(map));
    }
    return SpecializationsListResponse(specializations: items);
  }
}

@freezed
abstract class SpecializationModelResponse with _$SpecializationModelResponse {
  const factory SpecializationModelResponse({
    required int id,
    required String name,
    SpecializationCollegeModel? college,
  }) = _SpecializationModelResponse;

  factory SpecializationModelResponse.fromJson(Map<String, dynamic> json) {
    final college = _asMap(json['college']);
    return SpecializationModelResponse(
      id: _asInt(json['id']) ?? 0,
      name: _asString(json['name']) ?? '',
      college: college == null
          ? null
          : SpecializationCollegeModel.fromJson(college),
    );
  }
}

@freezed
abstract class SpecializationCollegeModel with _$SpecializationCollegeModel {
  const factory SpecializationCollegeModel({
    required int id,
    required String name,
  }) = _SpecializationCollegeModel;

  factory SpecializationCollegeModel.fromJson(Map<String, dynamic> json) =>
      SpecializationCollegeModel(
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
