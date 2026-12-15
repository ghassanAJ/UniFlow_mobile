// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint

part of 'me_model_response.dart';

mixin _$MeModelResponse {
  int get id;
  String get name;
  @JsonKey(name: 'university_id')
  String? get universityId;
  String? get email;
  String? get role;
  MeCollegeModel? get college;

  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other.runtimeType == runtimeType &&
          other is MeModelResponse &&
          other.id == id &&
          other.name == name &&
          other.universityId == universityId &&
          other.email == email &&
          other.role == role &&
          other.college == college);

  @override
  int get hashCode =>
      Object.hash(runtimeType, id, name, universityId, email, role, college);

  @override
  String toString() =>
      'MeModelResponse(id: $id, name: $name, universityId: $universityId, email: $email, role: $role, college: $college)';
}

class _MeModelResponse implements MeModelResponse {
  const _MeModelResponse({
    required this.id,
    required this.name,
    @JsonKey(name: 'university_id') this.universityId,
    this.email,
    this.role,
    this.college,
  });

  @override
  final int id;
  @override
  final String name;
  @override
  @JsonKey(name: 'university_id')
  final String? universityId;
  @override
  final String? email;
  @override
  final String? role;
  @override
  final MeCollegeModel? college;

  @override
  Map<String, dynamic> toJson() => _$MeModelResponseToJson(this);
}

mixin _$MeCollegeModel {
  int get id;
  String get name;

  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other.runtimeType == runtimeType &&
          other is MeCollegeModel &&
          other.id == id &&
          other.name == name);

  @override
  int get hashCode => Object.hash(runtimeType, id, name);

  @override
  String toString() => 'MeCollegeModel(id: $id, name: $name)';
}

class _MeCollegeModel implements MeCollegeModel {
  const _MeCollegeModel({required this.id, required this.name});

  @override
  final int id;
  @override
  final String name;

  @override
  Map<String, dynamic> toJson() => _$MeCollegeModelToJson(this);
}
