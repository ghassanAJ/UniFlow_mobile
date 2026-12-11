// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'announecement_model_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_AnnounecementModelResponse _$AnnounecementModelResponseFromJson(
  Map<String, dynamic> json,
) => _AnnounecementModelResponse(
  id: (json['id'] as num).toInt(),
  title: json['title'] as String,
  description: json['description'] as String,
  createdAt: json['published_at'] as String,
  imageUrl: json['image_url'] as String,
);

Map<String, dynamic> _$AnnounecementModelResponseToJson(
  _AnnounecementModelResponse instance,
) => <String, dynamic>{
  'id': instance.id,
  'title': instance.title,
  'description': instance.description,
  'published_at': instance.createdAt,
  'image_url': instance.imageUrl,
};
