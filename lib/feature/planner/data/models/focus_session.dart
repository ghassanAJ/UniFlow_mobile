import 'package:equatable/equatable.dart';

/// جلسة تركيز جارية (مؤقّت).
class FocusSession extends Equatable {
  const FocusSession({
    this.taskId,
    required this.totalSeconds,
    required this.remainingSeconds,
    required this.isRunning,
    this.endsAt,
  });

  /// المهمة المرتبطة (null = جلسة حرة).
  final String? taskId;
  final int totalSeconds;
  final int remainingSeconds;
  final bool isRunning;

  /// وقت الانتهاء المتوقع — الحساب منه (مش من عدّ الثواني) فالمؤقّت بيضل دقيق
  /// حتى لو التطبيق راح للخلفية.
  final DateTime? endsAt;

  int get elapsedSeconds => totalSeconds - remainingSeconds;
  double get progress => totalSeconds == 0 ? 0 : elapsedSeconds / totalSeconds;

  FocusSession copyWith({int? remainingSeconds, bool? isRunning, DateTime? endsAt, bool clearEndsAt = false}) =>
      FocusSession(
        taskId: taskId,
        totalSeconds: totalSeconds,
        remainingSeconds: remainingSeconds ?? this.remainingSeconds,
        isRunning: isRunning ?? this.isRunning,
        endsAt: clearEndsAt ? null : (endsAt ?? this.endsAt),
      );

  @override
  List<Object?> get props => [taskId, totalSeconds, remainingSeconds, isRunning, endsAt];
}
