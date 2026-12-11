import 'package:freezed_annotation/freezed_annotation.dart';

part 'announecement_model_response.freezed.dart';
part 'announecement_model_response.g.dart';

@freezed
abstract class AnnounecementModelResponse with _$AnnounecementModelResponse {
  const factory AnnounecementModelResponse({
    required int id,
    required String title,
    required String description,
    @JsonKey(name: 'published_at') required String createdAt,
    @JsonKey(name: 'image_url') required String imageUrl,
  }) = _AnnounecementModelResponse;

  factory AnnounecementModelResponse.fromJson(Map<String, dynamic> json) =>
      _$AnnounecementModelResponseFromJson(json);
}
