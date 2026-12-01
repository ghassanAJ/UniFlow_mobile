import 'package:equatable/equatable.dart';

import '../utils/planner_dates.dart';
import 'study_task.dart';

/// أنواع سجل الأحداث من التوصيف.
enum PlannerLogKind {
  taskCompleted,
  taskStarted,
  taskSkipped,
  taskRescheduled,
  focusStopped,
}

class PlannerLogEvent extends Equatable {
  const PlannerLogEvent({
    required this.id,
    required this.kind,
    required this.timestamp,
    required this.hourOfDay,
    required this.dayOfWeek,
    required this.pendingTasksToday,
    required this.studiedMinutesToday,
    this.taskId,
    this.course,
    this.type,
    this.plannedStart,
    this.plannedMinutes = 0,
    this.actualStart,
    this.actualMinutes = 0,
    this.daysToDeadline,
  });

  final String id;
  final PlannerLogKind kind;
  final String? taskId;
  final String? course;
  final String? type;
  final DateTime? plannedStart;
  final int plannedMinutes;
  final DateTime? actualStart;
  final int actualMinutes;
  final DateTime timestamp;
  final int hourOfDay;
  final int dayOfWeek;
  final int pendingTasksToday;
  final int studiedMinutesToday;
  final int? daysToDeadline;

  Map<String, dynamic> toJson() => {
        'id': id,
        'kind': kind.name,
        'taskId': taskId,
        'course': course,
        'type': type,
        'plannedStart': plannedStart?.toIso8601String(),
        'plannedMinutes': plannedMinutes,
        'actualStart': actualStart?.toIso8601String(),
        'actualMinutes': actualMinutes,
        'timestamp': timestamp.toIso8601String(),
        'hourOfDay': hourOfDay,
        'dayOfWeek': dayOfWeek,
        'pendingTasksToday': pendingTasksToday,
        'studiedMinutesToday': studiedMinutesToday,
        'daysToDeadline': daysToDeadline,
      };

  factory PlannerLogEvent.fromJson(Map<String, dynamic> json) => PlannerLogEvent(
        id: json['id'] as String,
        kind: PlannerLogKind.values.firstWhere(
          (k) => k.name == json['kind'],
          orElse: () => PlannerLogKind.focusStopped,
        ),
        taskId: json['taskId'] as String?,
        course: json['course'] as String?,
        type: json['type'] as String?,
        plannedStart: _parseDate(json['plannedStart']),
        plannedMinutes: (json['plannedMinutes'] as num?)?.toInt() ?? 0,
        actualStart: _parseDate(json['actualStart']),
        actualMinutes: (json['actualMinutes'] as num?)?.toInt() ?? 0,
        timestamp: DateTime.parse(json['timestamp'] as String),
        hourOfDay: (json['hourOfDay'] as num?)?.toInt() ?? 0,
        dayOfWeek: (json['dayOfWeek'] as num?)?.toInt() ?? 1,
        pendingTasksToday: (json['pendingTasksToday'] as num?)?.toInt() ?? 0,
        studiedMinutesToday: (json['studiedMinutesToday'] as num?)?.toInt() ?? 0,
        daysToDeadline: (json['daysToDeadline'] as num?)?.toInt(),
      );

  @override
  List<Object?> get props => [id, kind, taskId, timestamp, actualMinutes, plannedMinutes];
}

/// نافذة تفرغ ليوم أسبوع واحد. weekday: 1=الإثنين .. 7=الأحد.
class AvailabilityWindow extends Equatable {
  const AvailabilityWindow({
    required this.weekday,
    required this.startMinutes,
    required this.endMinutes,
  });

  final int weekday;
  final int startMinutes;
  final int endMinutes;

  static List<AvailabilityWindow> defaults() => [
        for (var day = DateTime.monday; day <= DateTime.sunday; day++)
          AvailabilityWindow(weekday: day, startMinutes: 8 * 60, endMinutes: 22 * 60),
      ];

  AvailabilityWindow copyWith({int? weekday, int? startMinutes, int? endMinutes}) => AvailabilityWindow(
        weekday: weekday ?? this.weekday,
        startMinutes: startMinutes ?? this.startMinutes,
        endMinutes: endMinutes ?? this.endMinutes,
      );

  Map<String, dynamic> toJson() => {
        'weekday': weekday,
        'startMinutes': startMinutes,
        'endMinutes': endMinutes,
      };

  factory AvailabilityWindow.fromJson(Map<String, dynamic> json) => AvailabilityWindow(
        weekday: (json['weekday'] as num).toInt(),
        startMinutes: (json['startMinutes'] as num).toInt(),
        endMinutes: (json['endMinutes'] as num).toInt(),
      );

  @override
  List<Object?> get props => [weekday, startMinutes, endMinutes];
}

class CourseScore extends Equatable {
  const CourseScore({required this.course, required this.score, required this.updatedAt});

  /// 0–100.
  final String course;
  final int score;
  final DateTime updatedAt;

  Map<String, dynamic> toJson() => {
        'course': course,
        'score': score,
        'updatedAt': updatedAt.toIso8601String(),
      };

  factory CourseScore.fromJson(Map<String, dynamic> json) => CourseScore(
        course: json['course'] as String,
        score: (json['score'] as num).toInt().clamp(0, 100),
        updatedAt: DateTime.parse(json['updatedAt'] as String),
      );

  @override
  List<Object?> get props => [course, score, updatedAt];
}

class Sm2Card extends Equatable {
  const Sm2Card({
    required this.id,
    required this.course,
    required this.topic,
    required this.dueDate,
    this.ease = 2.5,
    this.interval = 0,
    this.repetitions = 0,
  });

  final String id;
  final String course;
  final String topic;
  final double ease;
  final int interval;
  final int repetitions;
  final DateTime dueDate;

  Sm2Card copyWith({
    double? ease,
    int? interval,
    int? repetitions,
    DateTime? dueDate,
  }) =>
      Sm2Card(
        id: id,
        course: course,
        topic: topic,
        ease: ease ?? this.ease,
        interval: interval ?? this.interval,
        repetitions: repetitions ?? this.repetitions,
        dueDate: dueDate ?? this.dueDate,
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'course': course,
        'topic': topic,
        'ease': ease,
        'interval': interval,
        'repetitions': repetitions,
        'dueDate': dayKey(dueDate),
      };

  factory Sm2Card.fromJson(Map<String, dynamic> json) => Sm2Card(
        id: json['id'] as String,
        course: json['course'] as String,
        topic: json['topic'] as String? ?? '',
        ease: (json['ease'] as num?)?.toDouble() ?? 2.5,
        interval: (json['interval'] as num?)?.toInt() ?? 0,
        repetitions: (json['repetitions'] as num?)?.toInt() ?? 0,
        dueDate: parseDayKey(json['dueDate'] as String),
      );

  @override
  List<Object?> get props => [id, course, topic, ease, interval, repetitions, dueDate];
}

class PlanBlock extends Equatable {
  const PlanBlock({
    required this.id,
    required this.sourceId,
    required this.title,
    required this.date,
    required this.startMinutes,
    required this.durationMin,
    required this.type,
    required this.reason,
    this.course,
    this.replacesTaskId,
    this.sm2CardId,
    this.deadlineDay,
    this.deadlineMinutes,
  });

  final String id;
  final String sourceId;
  final String? replacesTaskId;
  final String title;
  final String? course;
  final TaskType type;
  final DateTime date;
  final int startMinutes;
  final int durationMin;
  final String reason;
  final String? sm2CardId;
  final DateTime? deadlineDay;
  final int? deadlineMinutes;

  Map<String, dynamic> toJson() => {
        'id': id,
        'sourceId': sourceId,
        'replacesTaskId': replacesTaskId,
        'title': title,
        'course': course,
        'type': type.name,
        'date': dayKey(date),
        'startMinutes': startMinutes,
        'durationMin': durationMin,
        'reason': reason,
        'sm2CardId': sm2CardId,
        'deadlineDay': deadlineDay == null ? null : dayKey(deadlineDay!),
        'deadlineMinutes': deadlineMinutes,
      };

  factory PlanBlock.fromJson(Map<String, dynamic> json) => PlanBlock(
        id: json['id'] as String,
        sourceId: json['sourceId'] as String,
        replacesTaskId: json['replacesTaskId'] as String?,
        title: json['title'] as String,
        course: json['course'] as String?,
        type: TaskType.values.firstWhere(
          (t) => t.name == json['type'],
          orElse: () => TaskType.study,
        ),
        date: parseDayKey(json['date'] as String),
        startMinutes: (json['startMinutes'] as num).toInt(),
        durationMin: (json['durationMin'] as num).toInt(),
        reason: (json['reason'] as String?) ?? '',
        sm2CardId: json['sm2CardId'] as String?,
        deadlineDay: json['deadlineDay'] == null ? null : parseDayKey(json['deadlineDay'] as String),
        deadlineMinutes: (json['deadlineMinutes'] as num?)?.toInt(),
      );

  @override
  List<Object?> get props => [id, sourceId, date, startMinutes, durationMin, reason, replacesTaskId];
}

class AtRiskNote extends Equatable {
  const AtRiskNote({
    required this.taskId,
    required this.title,
    required this.missingMinutes,
    required this.message,
  });

  final String taskId;
  final String title;
  final int missingMinutes;
  final String message;

  Map<String, dynamic> toJson() => {
        'taskId': taskId,
        'title': title,
        'missingMinutes': missingMinutes,
        'message': message,
      };

  factory AtRiskNote.fromJson(Map<String, dynamic> json) => AtRiskNote(
        taskId: json['taskId'] as String,
        title: json['title'] as String,
        missingMinutes: (json['missingMinutes'] as num).toInt(),
        message: json['message'] as String,
      );

  @override
  List<Object?> get props => [taskId, title, missingMinutes, message];
}

class PlanProposal extends Equatable {
  const PlanProposal({
    required this.blocks,
    required this.retireTaskIds,
    required this.atRisk,
    required this.pendingCards,
    required this.missRisk,
  });

  final List<PlanBlock> blocks;
  final List<String> retireTaskIds;
  final List<AtRiskNote> atRisk;
  final List<Sm2Card> pendingCards;
  final double missRisk;

  bool get isEmpty => blocks.isEmpty && retireTaskIds.isEmpty;

  Map<String, dynamic> toJson() => {
        'blocks': [for (final b in blocks) b.toJson()],
        'retireTaskIds': retireTaskIds,
        'atRisk': [for (final n in atRisk) n.toJson()],
        'pendingCards': [for (final c in pendingCards) c.toJson()],
        'missRisk': missRisk,
      };

  factory PlanProposal.fromJson(Map<String, dynamic> json) => PlanProposal(
        blocks: [
          for (final b in (json['blocks'] as List<dynamic>? ?? const []))
            PlanBlock.fromJson(b as Map<String, dynamic>),
        ],
        retireTaskIds: [
          for (final id in (json['retireTaskIds'] as List<dynamic>? ?? const [])) id as String,
        ],
        atRisk: [
          for (final n in (json['atRisk'] as List<dynamic>? ?? const []))
            AtRiskNote.fromJson(n as Map<String, dynamic>),
        ],
        pendingCards: [
          for (final c in (json['pendingCards'] as List<dynamic>? ?? const []))
            Sm2Card.fromJson(c as Map<String, dynamic>),
        ],
        missRisk: (json['missRisk'] as num?)?.toDouble() ?? 0,
      );

  @override
  List<Object?> get props => [blocks, retireTaskIds, atRisk, pendingCards, missRisk];
}

/// بيانات الذكاء المحلي: الأحداث، التفرغ، النتائج، SM-2، وآخر اقتراح.
class PlannerAiData extends Equatable {
  const PlannerAiData({
    required this.events,
    required this.windows,
    required this.scores,
    required this.cards,
    required this.proposal,
  });

  static const maxEvents = 2000;

  final List<PlannerLogEvent> events;
  final List<AvailabilityWindow> windows;
  final List<CourseScore> scores;
  final List<Sm2Card> cards;
  final PlanProposal? proposal;

  factory PlannerAiData.initial() => PlannerAiData(
        events: const [],
        windows: AvailabilityWindow.defaults(),
        scores: const [],
        cards: const [],
        proposal: null,
      );

  int? scoreFor(String? course) {
    if (course == null || course.isEmpty) return null;
    for (final s in scores) {
      if (s.course == course) return s.score;
    }
    return null;
  }

  PlannerAiData copyWith({
    List<PlannerLogEvent>? events,
    List<AvailabilityWindow>? windows,
    List<CourseScore>? scores,
    List<Sm2Card>? cards,
    PlanProposal? proposal,
    bool clearProposal = false,
  }) =>
      PlannerAiData(
        events: events ?? this.events,
        windows: windows ?? this.windows,
        scores: scores ?? this.scores,
        cards: cards ?? this.cards,
        proposal: clearProposal ? null : (proposal ?? this.proposal),
      );

  Map<String, dynamic> toJson() => {
        'version': 1,
        'events': [for (final e in events) e.toJson()],
        'windows': [for (final w in windows) w.toJson()],
        'scores': [for (final s in scores) s.toJson()],
        'cards': [for (final c in cards) c.toJson()],
        'proposal': proposal?.toJson(),
      };

  factory PlannerAiData.fromJson(Map<String, dynamic> json) {
    final parsed = [
      for (final w in (json['windows'] as List<dynamic>? ?? const []))
        AvailabilityWindow.fromJson(w as Map<String, dynamic>),
    ];
    final byDay = {for (final w in parsed) w.weekday: w};
    return PlannerAiData(
      events: [
        for (final e in (json['events'] as List<dynamic>? ?? const []))
          PlannerLogEvent.fromJson(e as Map<String, dynamic>),
      ],
      windows: [
        for (var day = DateTime.monday; day <= DateTime.sunday; day++)
          byDay[day] ?? AvailabilityWindow(weekday: day, startMinutes: 8 * 60, endMinutes: 22 * 60),
      ],
      scores: [
        for (final s in (json['scores'] as List<dynamic>? ?? const []))
          CourseScore.fromJson(s as Map<String, dynamic>),
      ],
      cards: [
        for (final c in (json['cards'] as List<dynamic>? ?? const [])) Sm2Card.fromJson(c as Map<String, dynamic>),
      ],
      proposal: json['proposal'] == null
          ? null
          : PlanProposal.fromJson(json['proposal'] as Map<String, dynamic>),
    );
  }

  @override
  List<Object?> get props => [events, windows, scores, cards, proposal];
}

DateTime? _parseDate(Object? raw) {
  if (raw is! String || raw.isEmpty) return null;
  return DateTime.parse(raw);
}
