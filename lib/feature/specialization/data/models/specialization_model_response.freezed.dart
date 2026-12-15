// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint

part of 'specialization_model_response.dart';

mixin _$SpecializationsListResponse {
  List<SpecializationModelResponse> get specializations;

  Map<String, dynamic> toJson();
}

class _SpecializationsListResponse implements SpecializationsListResponse {
  const _SpecializationsListResponse({
    final List<SpecializationModelResponse> specializations = const [],
  }) : _specializations = specializations;

  final List<SpecializationModelResponse> _specializations;

  @override
  List<SpecializationModelResponse> get specializations => _specializations;

  @override
  Map<String, dynamic> toJson() => _$SpecializationsListResponseToJson(this);
}

mixin _$SpecializationModelResponse {
  int get id;
  String get name;
  SpecializationCollegeModel? get college;

  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other.runtimeType == runtimeType &&
          other is SpecializationModelResponse &&
          other.id == id &&
          other.name == name &&
          other.college == college);

  @override
  int get hashCode => Object.hash(runtimeType, id, name, college);

  @override
  String toString() =>
      'SpecializationModelResponse(id: $id, name: $name, college: $college)';
}

class _SpecializationModelResponse implements SpecializationModelResponse {
  const _SpecializationModelResponse({
    required this.id,
    required this.name,
    this.college,
  });

  @override
  final int id;
  @override
  final String name;
  @override
  final SpecializationCollegeModel? college;

  @override
  Map<String, dynamic> toJson() => _$SpecializationModelResponseToJson(this);
}

mixin _$SpecializationCollegeModel {
  int get id;
  String get name;

  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other.runtimeType == runtimeType &&
          other is SpecializationCollegeModel &&
          other.id == id &&
          other.name == name);

  @override
  int get hashCode => Object.hash(runtimeType, id, name);

  @override
  String toString() => 'SpecializationCollegeModel(id: $id, name: $name)';
}

class _SpecializationCollegeModel implements SpecializationCollegeModel {
  const _SpecializationCollegeModel({required this.id, required this.name});

  @override
  final int id;
  @override
  final String name;

  @override
  Map<String, dynamic> toJson() => _$SpecializationCollegeModelToJson(this);
}
