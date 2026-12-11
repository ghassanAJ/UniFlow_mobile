import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:uniflow/feature/courses/data/models/chapter_model_response.dart';

part 'chapter_state.freezed.dart';

@freezed
abstract class ChapterState with _$ChapterState {
  const factory ChapterState.initial() = _Initial;
  const factory ChapterState.loading() = _Loading;
  const factory ChapterState.success(List<ChapterModelResponse> data) =
      _Success;
  const factory ChapterState.error(String message) = _Error;
}
