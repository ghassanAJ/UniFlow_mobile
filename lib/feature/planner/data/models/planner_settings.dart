import 'dart:math';

import 'package:equatable/equatable.dart';

import '../utils/planner_dates.dart';

class PlannerSettings extends Equatable {
  const PlannerSettings({
    this.dailyGoalHours = 5,
    this.termLabel = 'Fall 2026',
    required this.termStart,
    this.streakDays = 0,
  });

  final double dailyGoalHours;
  final String termLabel;

  /// أول يوم بالفصل — منه بينحسب رقم الأسبوع (Week 8).
  final DateTime termStart;
  final int streakDays;

  int weekOfTerm(DateTime today) =>
      max(1, dateOnly(today).difference(dateOnly(termStart)).inDays ~/ 7 + 1);

  PlannerSettings copyWith({
    double? dailyGoalHours,
    String? termLabel,
    DateTime? termStart,
    int? streakDays,
  }) =>
      PlannerSettings(
        dailyGoalHours: dailyGoalHours ?? this.dailyGoalHours,
        termLabel: termLabel ?? this.termLabel,
        termStart: termStart ?? this.termStart,
        streakDays: streakDays ?? this.streakDays,
      );

  Map<String, dynamic> toJson() => {
        'dailyGoalHours': dailyGoalHours,
        'termLabel': termLabel,
        'termStart': dayKey(termStart),
        'streakDays': streakDays,
      };

  factory PlannerSettings.fromJson(Map<String, dynamic> json) => PlannerSettings(
        dailyGoalHours: (json['dailyGoalHours'] as num?)?.toDouble() ?? 5,
        termLabel: (json['termLabel'] as String?) ?? 'Fall 2026',
        termStart: parseDayKey(json['termStart'] as String),
        streakDays: (json['streakDays'] as num?)?.toInt() ?? 0,
      );

  @override
  List<Object?> get props => [dailyGoalHours, termLabel, termStart, streakDays];
}
