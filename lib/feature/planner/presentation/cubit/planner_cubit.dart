import 'dart:async';

import 'package:bloc/bloc.dart';

import '../../data/models/focus_session.dart';
import '../../data/models/planner_data.dart';
import '../../data/models/study_task.dart';
import '../../data/repositories/planner_repository.dart';
import '../../data/utils/planner_dates.dart';
import 'planner_state.dart';

int _idCounter = 0;
String _defaultId() => 't${DateTime.now().microsecondsSinceEpoch.toRadixString(36)}${_idCounter++}';

/// Cubit الـ planner: الأجندة + جلسة التركيز + الهدف اليومي.
class PlannerCubit extends Cubit<PlannerState> {
  PlannerCubit({
    required PlannerRepository repository,
    DateTime Function()? clock,
    this.tick = const Duration(seconds: 1),
    String Function()? idFactory,
  })  : _repo = repository,
        _clock = clock ?? DateTime.now,
        _newId = idFactory ?? _defaultId,
        super(PlannerState.initial(today: dateOnly((clock ?? DateTime.now)())));

  final PlannerRepository _repo;
  final DateTime Function() _clock;
  final String Function() _newId;
  final Duration tick;

  Timer? _ticker;
  int _eventSeq = 0;
  StudyTask? _lastDeleted;

  PlannerEvent _event(PlannerEventKind kind, String message) =>
      PlannerEvent(id: ++_eventSeq, kind: kind, message: message);

  void _set(PlannerState s) {
    if (!isClosed) emit(s);
  }

  void _persist() {
    final data = PlannerData(
      tasks: state.tasks,
      freeFocus: state.freeFocus,
      settings: state.settings,
    );
    // best-effort: فشل الحفظ ما لازم يكسر الواجهة
    unawaited(_repo.save(data).catchError((Object _) {}));
  }

  // ------------------------------------------------------------------ load
  Future<void> load() async {
    try {
      final data = await _repo.load();
      final today = dateOnly(_clock());
      _set(state.copyWith(
        status: PlannerStatus.ready,
        today: today,
        selectedDay: today,
        tasks: data.tasks,
        freeFocus: data.freeFocus,
        settings: data.settings,
      ));
    } catch (_) {
      _set(state.copyWith(status: PlannerStatus.failure));
    }
  }

  // ------------------------------------------------------------------- days
  void selectDay(DateTime day) {
    final d = dateOnly(day);
    if (isSameDay(d, state.selectedDay)) return;
    _set(state.copyWith(selectedDay: d));
  }

  /// بيحدّث "اليوم" كمان (لو التطبيق ضل مفتوح لما تغيّر التاريخ).
  void goToToday() {
    final today = dateOnly(_clock());
    _set(state.copyWith(today: today, selectedDay: today));
  }

  // ------------------------------------------------------------------ tasks
  /// بيرجّع true إذا انضافت المهمة.
  bool addTask({
    required String title,
    required DateTime date,
    required int startMinutes,
    required int durationMin,
    String? course,
    String description = '',
    TaskType type = TaskType.study,
    bool isUrgent = false,
    int? dueMinutes,
  }) {
    final cleanTitle = title.trim();
    if (cleanTitle.isEmpty || durationMin <= 0) return false;
    final cleanCourse = course?.trim();

    final task = StudyTask(
      id: _newId(),
      title: cleanTitle,
      date: dateOnly(date),
      startMinutes: startMinutes,
      durationMin: durationMin,
      course: (cleanCourse == null || cleanCourse.isEmpty) ? null : cleanCourse,
      description: description.trim(),
      type: type,
      isUrgent: isUrgent,
      dueMinutes: dueMinutes,
    );

    final conflict = _conflictWith(task, state.tasks);
    _set(state.copyWith(
      tasks: [...state.tasks, task],
      selectedDay: task.date, // نروح لليوم اللي انضافت فيه لتظهر مباشرة
      event: _event(
        PlannerEventKind.info,
        conflict == null ? 'Task added' : 'Added — overlaps with “${conflict.title}”',
      ),
    ));
    _persist();
    return true;
  }

  /// تعديل مهمة موجودة (بنفس الـ id).
  bool updateTask(StudyTask updated) {
    if (updated.title.trim().isEmpty || updated.durationMin <= 0) return false;
    if (state.taskById(updated.id) == null) return false;
    _set(state.copyWith(
      tasks: [
        for (final t in state.tasks)
          if (t.id == updated.id) updated else t,
      ],
      selectedDay: updated.date,
      event: _event(PlannerEventKind.info, 'Task updated'),
    ));
    _persist();
    return true;
  }

  void deleteTask(String id) {
    final task = state.taskById(id);
    if (task == null) return;
    _lastDeleted = task;

    // لو في جلسة تركيز شغالة على هالمهمة: بنوقفها
    var clearFocus = false;
    if (state.focus?.taskId == id) {
      _stopTicker();
      clearFocus = true;
    }
    _set(state.copyWith(
      tasks: [
        for (final t in state.tasks)
          if (t.id != id) t,
      ],
      clearFocus: clearFocus,
      event: _event(PlannerEventKind.undo, 'Task deleted'),
    ));
    _persist();
  }

  void undoDelete() {
    final task = _lastDeleted;
    if (task == null) return;
    _lastDeleted = null;
    _set(state.copyWith(tasks: [...state.tasks, task]));
    _persist();
  }

  void toggleDone(String id) {
    final task = state.taskById(id);
    if (task == null) return;
    final before = state.studiedMinutes;
    final next = state.copyWith(
      tasks: [
        for (final t in state.tasks)
          if (t.id == id) t.copyWith(isDone: !t.isDone) else t,
      ],
    );
    _set(_withGoalCelebration(before, next));
    _persist();
  }

  StudyTask? _conflictWith(StudyTask task, List<StudyTask> others) {
    for (final o in others) {
      if (o.id == task.id || o.isDone || !isSameDay(o.date, task.date)) continue;
      if (task.startMinutes < o.endMinutes && o.startMinutes < task.endMinutes) return o;
    }
    return null;
  }

  // ------------------------------------------------------------------- goal
  void setDailyGoal(double hours) {
    final h = ((hours.clamp(0.5, 16.0)) * 2).round() / 2; // بخطوة نص ساعة
    if (h == state.settings.dailyGoalHours) return;
    _set(state.copyWith(settings: state.settings.copyWith(dailyGoalHours: h)));
    _persist();
  }

  /// لما الدراسة اليوم توصل للهدف لأول مرة → حدث تهنئة.
  PlannerState _withGoalCelebration(int studiedBefore, PlannerState next) {
    if (!next.isToday) return next;
    final goal = next.goalMinutes;
    if (goal > 0 && studiedBefore < goal && next.studiedMinutes >= goal) {
      return next.copyWith(event: _event(PlannerEventKind.info, 'Daily goal reached — great work!'));
    }
    return next;
  }

  // ------------------------------------------------------------------ focus
  /// بيبدأ جلسة تركيز (مربوطة بمهمة أو حرة).
  void startFocus({String? taskId, int minutes = 25}) {
    if (state.focus != null) {
      _set(state.copyWith(event: _event(PlannerEventKind.info, 'Finish your current focus session first.')));
      return;
    }
    final total = minutes.clamp(1, 180) * 60;
    _set(state.copyWith(
      focus: FocusSession(
        taskId: state.taskById(taskId) == null ? null : taskId,
        totalSeconds: total,
        remainingSeconds: total,
        isRunning: true,
        endsAt: _clock().add(Duration(seconds: total)),
      ),
    ));
    _startTicker();
  }

  void pauseFocus() {
    final f = state.focus;
    if (f == null || !f.isRunning) return;
    _stopTicker();
    _set(state.copyWith(
      focus: f.copyWith(remainingSeconds: _remaining(f), isRunning: false, clearEndsAt: true),
    ));
  }

  void resumeFocus() {
    final f = state.focus;
    if (f == null || f.isRunning) return;
    _set(state.copyWith(
      focus: f.copyWith(isRunning: true, endsAt: _clock().add(Duration(seconds: f.remainingSeconds))),
    ));
    _startTicker();
  }

  /// إيقاف الجلسة: بنسجّل الدقائق الكاملة اللي انقضت.
  void stopFocus() => _endFocus(markTaskDone: false, completed: false);

  /// إيقاف + تعليم المهمة المرتبطة كمكتملة.
  void finishFocusAndMarkDone() => _endFocus(markTaskDone: true, completed: false);

  void _startTicker() {
    _ticker?.cancel();
    _ticker = Timer.periodic(tick, (_) => _onTick());
  }

  void _stopTicker() {
    _ticker?.cancel();
    _ticker = null;
  }

  int _remaining(FocusSession f) {
    final end = f.endsAt;
    if (!f.isRunning || end == null) return f.remainingSeconds;
    final ms = end.difference(_clock()).inMilliseconds;
    return ms <= 0 ? 0 : (ms / 1000).ceil();
  }

  void _onTick() {
    final f = state.focus;
    if (f == null || !f.isRunning) return;
    final remaining = _remaining(f);
    if (remaining <= 0) {
      _endFocus(markTaskDone: false, completed: true);
    } else if (remaining != f.remainingSeconds) {
      _set(state.copyWith(focus: f.copyWith(remainingSeconds: remaining)));
    }
  }

  void _endFocus({required bool markTaskDone, required bool completed}) {
    final f = state.focus;
    if (f == null) return;
    _stopTicker();

    final elapsed = completed ? f.totalSeconds : f.totalSeconds - _remaining(f);
    final minutes = elapsed ~/ 60;
    final before = state.studiedMinutes;

    var tasks = state.tasks;
    var free = state.freeFocus;
    final linked = state.taskById(f.taskId);

    if (linked != null) {
      tasks = [
        for (final t in tasks)
          if (t.id == linked.id)
            t.copyWith(
              spentMinutes: t.spentMinutes + minutes,
              isDone: markTaskDone ? true : t.isDone,
            )
          else
            t,
      ];
    } else if (minutes > 0) {
      final key = dayKey(_clock());
      free = {...free, key: (free[key] ?? 0) + minutes};
    }

    final message = completed
        ? 'Focus session complete • $minutes min logged'
        : (minutes > 0 ? 'Session stopped • $minutes min logged' : 'Session stopped');

    var next = state.copyWith(
      tasks: tasks,
      freeFocus: free,
      clearFocus: true,
      event: _event(PlannerEventKind.info, message),
    );
    next = _withGoalCelebration(before, next);
    _set(next);
    _persist();
  }

  @override
  Future<void> close() {
    _stopTicker();
    return super.close();
  }
}
