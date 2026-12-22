class LearningProgress {
  const LearningProgress({
    required this.courseId,
    required this.chapterId,
    required this.courseTitle,
    required this.chapterTitle,
    required this.videoTitle,
    required this.videoUrl,
    required this.videoIndex,
    required this.totalVideos,
    required this.positionMs,
    required this.durationMs,
    this.imageUrl = '',
  });

  final int courseId;
  final int chapterId;
  final String courseTitle;
  final String chapterTitle;
  final String videoTitle;
  final String videoUrl;
  final String imageUrl;
  final int videoIndex;
  final int totalVideos;
  final int positionMs;
  final int durationMs;

  double get fraction {
    if (durationMs <= 0) return 0;
    return (positionMs / durationMs).clamp(0.0, 1.0);
  }

  LearningProgress copyWith({
    int? positionMs,
    int? durationMs,
  }) {
    return LearningProgress(
      courseId: courseId,
      chapterId: chapterId,
      courseTitle: courseTitle,
      chapterTitle: chapterTitle,
      videoTitle: videoTitle,
      videoUrl: videoUrl,
      imageUrl: imageUrl,
      videoIndex: videoIndex,
      totalVideos: totalVideos,
      positionMs: positionMs ?? this.positionMs,
      durationMs: durationMs ?? this.durationMs,
    );
  }

  Map<String, dynamic> toJson() => {
    'courseId': courseId,
    'chapterId': chapterId,
    'courseTitle': courseTitle,
    'chapterTitle': chapterTitle,
    'videoTitle': videoTitle,
    'videoUrl': videoUrl,
    'imageUrl': imageUrl,
    'videoIndex': videoIndex,
    'totalVideos': totalVideos,
    'positionMs': positionMs,
    'durationMs': durationMs,
  };

  factory LearningProgress.fromJson(Map<String, dynamic> json) {
    return LearningProgress(
      courseId: (json['courseId'] as num?)?.toInt() ?? 0,
      chapterId: (json['chapterId'] as num?)?.toInt() ?? 0,
      courseTitle: json['courseTitle'] as String? ?? '',
      chapterTitle: json['chapterTitle'] as String? ?? '',
      videoTitle: json['videoTitle'] as String? ?? '',
      videoUrl: json['videoUrl'] as String? ?? '',
      imageUrl: json['imageUrl'] as String? ?? '',
      videoIndex: (json['videoIndex'] as num?)?.toInt() ?? 0,
      totalVideos: (json['totalVideos'] as num?)?.toInt() ?? 1,
      positionMs: (json['positionMs'] as num?)?.toInt() ?? 0,
      durationMs: (json['durationMs'] as num?)?.toInt() ?? 0,
    );
  }
}
