import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:uniflow/feature/teacher/data/models/teacher_model_response.dart';

part 'teacher_details_state.freezed.dart';

@freezed
abstract class TeacherDetailsState with _$TeacherDetailsState {
  const factory TeacherDetailsState.initial() = _Initial;
  const factory TeacherDetailsState.loading() = _Loading;
  const factory TeacherDetailsState.success(TeacherModelResponse data) =
      _Success;
  const factory TeacherDetailsState.error(String message) = _Error;
}
