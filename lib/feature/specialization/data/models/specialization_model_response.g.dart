// GENERATED CODE - DO NOT MODIFY BY HAND
// (custom fromJson lives in specialization_model_response.dart)

part of 'specialization_model_response.dart';

Map<String, dynamic> _$SpecializationsListResponseToJson(
  _SpecializationsListResponse instance,
) => <String, dynamic>{
  'specializations': instance.specializations.map((e) => e.toJson()).toList(),
};

Map<String, dynamic> _$SpecializationModelResponseToJson(
  _SpecializationModelResponse instance,
) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'college': instance.college?.toJson(),
};

Map<String, dynamic> _$SpecializationCollegeModelToJson(
  _SpecializationCollegeModel instance,
) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
};
