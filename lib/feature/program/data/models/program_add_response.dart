import 'package:freezed_annotation/freezed_annotation.dart';

part 'program_add_response.freezed.dart';
part 'program_add_response.g.dart';

@freezed
abstract class ProgramAddResponse with _$ProgramAddResponse {
  const factory ProgramAddResponse({
    String? message,
    int? programCourseId,
  }) = _ProgramAddResponse;

  factory ProgramAddResponse.fromJson(Map<String, dynamic> json) {
    final course = _asMap(json['program_course']);
    return ProgramAddResponse(
      message: _asString(json['message']),
      programCourseId: _asInt(course?['program_course_id']),
    );
  }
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
