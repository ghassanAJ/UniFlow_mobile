import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:uniflow/feature/announcement/data/models/announecement_model_response.dart';
part 'announecement_state.freezed.dart';
@freezed
abstract class AnnounecementState with _$AnnounecementState{
 const factory AnnounecementState.initial() = _Initial;
 const factory AnnounecementState.loading() = _Loading;
 const factory AnnounecementState.success(List<AnnounecementModelResponse> data) = _Success;
 const factory AnnounecementState.error(String message) = _Error;
}