import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:uniflow/feature/teacher/data/models/teacher_model_response.dart';

part 'teacher_state.freezed.dart';

@freezed
abstract class TeacherState with _$TeacherState {
  const factory TeacherState.initial() = _Initial;
  const factory TeacherState.loading() = _Loading;
  const factory TeacherState.success(List<TeacherModelResponse> data) =
      _Success;
  const factory TeacherState.error(String message) = _Error;
}
