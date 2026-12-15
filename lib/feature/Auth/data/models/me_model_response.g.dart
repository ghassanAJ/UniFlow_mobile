// GENERATED CODE - DO NOT MODIFY BY HAND
// (custom fromJson lives in me_model_response.dart)

part of 'me_model_response.dart';

Map<String, dynamic> _$MeModelResponseToJson(_MeModelResponse instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'university_id': instance.universityId,
      'email': instance.email,
      'role': instance.role,
      'college': instance.college?.toJson(),
    };

Map<String, dynamic> _$MeCollegeModelToJson(_MeCollegeModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
    };
