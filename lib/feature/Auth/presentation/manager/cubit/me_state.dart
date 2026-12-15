import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:uniflow/feature/Auth/data/models/me_model_response.dart';

part 'me_state.freezed.dart';

@freezed
abstract class MeState with _$MeState {
  const factory MeState.initial() = _Initial;
  const factory MeState.loading() = _Loading;
  const factory MeState.success(MeModelResponse data) = _Success;
  const factory MeState.error(String message) = _Error;
}
