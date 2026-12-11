// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'course.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Course _$CourseFromJson(Map<String, dynamic> json) => _Course(
  id: json['id'] as String,
  title: json['title'] as String,
  university: json['university'] as String,
  imageUrl: json['imageUrl'] as String,
  enrolledLabel: json['enrolledLabel'] as String,
  department: json['department'] as String,
  term: json['term'] as String,
  rating: (json['rating'] as num).toDouble(),
  tuitionFee: json['tuitionFee'] as num,
  currency: json['currency'] as String? ?? 'S.P',
);

Map<String, dynamic> _$CourseToJson(_Course instance) => <String, dynamic>{
  'id': instance.id,
  'title': instance.title,
  'university': instance.university,
  'imageUrl': instance.imageUrl,
  'enrolledLabel': instance.enrolledLabel,
  'department': instance.department,
  'term': instance.term,
  'rating': instance.rating,
  'tuitionFee': instance.tuitionFee,
  'currency': instance.currency,
};
