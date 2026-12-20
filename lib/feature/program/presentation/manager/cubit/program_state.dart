import 'package:freezed_annotation/freezed_annotation.dart';

part 'program_state.freezed.dart';

@freezed
abstract class ProgramState with _$ProgramState {
  const factory ProgramState.initial() = _Initial;
  const factory ProgramState.loading() = _Loading;
  const factory ProgramState.success(String message) = _Success;
  const factory ProgramState.error(String message) = _Error;
}
