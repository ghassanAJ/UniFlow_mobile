import 'package:equatable/equatable.dart';

import 'planner_settings.dart';
import 'study_task.dart';

/// كل بيانات الـ planner اللي بتنحفظ.
class PlannerData extends Equatable {
  const PlannerData({
    required this.tasks,
    required this.freeFocus,
    required this.settings,
  });

  final List<StudyTask> tasks;

  /// دقائق تركيز "حرة" (مش مربوطة بمهمة) لكل يوم: {"2026-11-26": 120}
  final Map<String, int> freeFocus;
  final PlannerSettings settings;

  Map<String, dynamic> toJson() => {
        'version': 1,
        'tasks': [for (final t in tasks) t.toJson()],
        'freeFocus': freeFocus,
        'settings': settings.toJson(),
      };

  factory PlannerData.fromJson(Map<String, dynamic> json) => PlannerData(
        tasks: [
          for (final t in (json['tasks'] as List<dynamic>? ?? const []))
            StudyTask.fromJson(t as Map<String, dynamic>),
        ],
        freeFocus: {
          for (final e in ((json['freeFocus'] as Map<String, dynamic>?) ?? const {}).entries)
            e.key: (e.value as num).toInt(),
        },
        settings: PlannerSettings.fromJson(json['settings'] as Map<String, dynamic>),
      );

  @override
  List<Object?> get props => [tasks, freeFocus, settings];
}
