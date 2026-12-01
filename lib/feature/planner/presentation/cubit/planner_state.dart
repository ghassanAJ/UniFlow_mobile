import 'package:equatable/equatable.dart';

import '../../data/models/focus_session.dart';
import '../../data/models/planner_ai_data.dart';
import '../../data/models/planner_settings.dart';
import '../../data/models/study_task.dart';
import '../../data/utils/planner_dates.dart';

enum PlannerStatus { loading, ready, failure }

enum PlannerEventKind { info, undo }

/// حدث لمرة وحدة للواجهة (SnackBar). الـ id الفريد بيخلي BlocListener يشتغل مرة لكل حدث.
class PlannerEvent extends Equatable {
  const PlannerEvent({required this.id, required this.kind, required this.message});

  final int id;
  final PlannerEventKind kind;
  final String message;

  @override
  List<Object?> get props => [id];
}

/// state الـ planner.
///
/// الحقول المشتقة (agenda / studiedMinutes / busyDays / pendingCount) بتنحسب مرة وحدة
/// عند تغيّر المهام أو اليوم المختار — مش بكل tick للمؤقّت ولا بكل build.
class PlannerState extends Equatable {
  const PlannerState._({
    required this.status,
    required this.today,
    required this.selectedDay,
    required this.tasks,
    required this.freeFocus,
    required this.settings,
    required this.focus,
    required this.event,
    required this.ai,
    required this.agenda,
    required this.studiedMinutes,
    required this.busyDays,
    required this.pendingCount,
  });

  factory PlannerState.initial({required DateTime today}) => PlannerState._(
        status: PlannerStatus.loading,
        today: today,
        selectedDay: today,
        tasks: const [],
        freeFocus: const {},
        settings: PlannerSettings(termStart: today),
        focus: null,
        event: null,
        ai: PlannerAiData.initial(),
        agenda: const [],
        studiedMinutes: 0,
        busyDays: const {},
        pendingCount: 0,
      );

  final PlannerStatus status;
  final DateTime today;
  final DateTime selectedDay;
  final List<StudyTask> tasks;
  final Map<String, int> freeFocus;
  final PlannerSettings settings;
  final FocusSession? focus;
  final PlannerEvent? event;
  final PlannerAiData ai;

  // ---- مشتقة ----
  /// مهام اليوم المختار: غير المكتملة أولاً (العاجل ثم بالوقت)، والمكتملة بالآخر.
  final List<StudyTask> agenda;

  /// دقائق الدراسة المحسوبة لليوم المختار.
  final int studiedMinutes;

  /// أيام فيها مهام غير مكتملة (للنقطة تحت اليوم بشريط الأسبوع).
  final Set<String> busyDays;
  final int pendingCount;

  bool get isToday => isSameDay(selectedDay, today);
  int get goalMinutes => (settings.dailyGoalHours * 60).round();
  double get progress => goalMinutes == 0 ? 0 : (studiedMinutes / goalMinutes).clamp(0.0, 1.0);
  int get week => settings.weekOfTerm(today);

  StudyTask? taskById(String? id) {
    if (id == null) return null;
    for (final t in tasks) {
      if (t.id == id) return t;
    }
    return null;
  }

  PlannerState copyWith({
    PlannerStatus? status,
    DateTime? today,
    DateTime? selectedDay,
    List<StudyTask>? tasks,
    Map<String, int>? freeFocus,
    PlannerSettings? settings,
    FocusSession? focus,
    bool clearFocus = false,
    PlannerEvent? event,
    PlannerAiData? ai,
  }) {
    final newTasks = tasks ?? this.tasks;
    final newFree = freeFocus ?? this.freeFocus;
    final newDay = selectedDay ?? this.selectedDay;

    // نعيد حساب المشتقات فقط إذا تغيّر شي مؤثر (مش مع كل tick للمؤقّت)
    final needDerive = tasks != null || freeFocus != null || selectedDay != null;

    return PlannerState._(
      status: status ?? this.status,
      today: today ?? this.today,
      selectedDay: newDay,
      tasks: newTasks,
      freeFocus: newFree,
      settings: settings ?? this.settings,
      focus: clearFocus ? null : (focus ?? this.focus),
      event: event ?? this.event,
      ai: ai ?? this.ai,
      agenda: needDerive ? _agendaFor(newTasks, newDay) : agenda,
      studiedMinutes: needDerive ? _studied(newTasks, newFree, newDay) : studiedMinutes,
      busyDays: needDerive ? _busy(newTasks) : busyDays,
      pendingCount: needDerive ? _pending(newTasks, newDay) : pendingCount,
    );
  }

  static List<StudyTask> _agendaFor(List<StudyTask> tasks, DateTime day) {
    final list = [
      for (final t in tasks)
        if (isSameDay(t.date, day)) t,
    ];
    list.sort((a, b) {
      if (a.isDone != b.isDone) return a.isDone ? 1 : -1;
      if (!a.isDone && a.isUrgent != b.isUrgent) return a.isUrgent ? -1 : 1;
      return a.startMinutes.compareTo(b.startMinutes);
    });
    return list;
  }

  static int _studied(List<StudyTask> tasks, Map<String, int> free, DateTime day) {
    var total = free[dayKey(day)] ?? 0;
    for (final t in tasks) {
      if (isSameDay(t.date, day)) total += t.studiedMinutes;
    }
    return total;
  }

  static Set<String> _busy(List<StudyTask> tasks) => {
        for (final t in tasks)
          if (!t.isDone) dayKey(t.date),
      };

  static int _pending(List<StudyTask> tasks, DateTime day) =>
      tasks.where((t) => !t.isDone && isSameDay(t.date, day)).length;

  @override
  List<Object?> get props => [
        status,
        today,
        selectedDay,
        tasks,
        freeFocus,
        settings,
        focus,
        event,
        ai,
        agenda,
        studiedMinutes,
        busyDays,
        pendingCount,
      ];
}
