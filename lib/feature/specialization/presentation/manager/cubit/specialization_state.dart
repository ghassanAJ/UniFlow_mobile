import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:uniflow/feature/specialization/data/models/specialization_model_response.dart';

part 'specialization_state.freezed.dart';

@freezed
abstract class SpecializationState with _$SpecializationState {
  const factory SpecializationState.initial() = _Initial;
  const factory SpecializationState.loading() = _Loading;
  const factory SpecializationState.success(
    List<SpecializationModelResponse> data,
  ) = _Success;
  const factory SpecializationState.error(String message) = _Error;
}
