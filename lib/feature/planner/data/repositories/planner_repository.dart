import 'dart:async';
import 'dart:convert';

import '../models/planner_data.dart';
import '../models/planner_settings.dart';
import '../models/study_task.dart';
import '../utils/planner_dates.dart';

abstract class PlannerRepository {
  Future<PlannerData> load();
  Future<void> save(PlannerData data);
}

/// جدول فارغ يُحفظ محلياً من أول فتح.
PlannerData emptyPlannerData(DateTime now) {
  final today = dateOnly(now);
  final weekStart = today.subtract(Duration(days: today.weekday - 1));
  return PlannerData(
    tasks: const [],
    freeFocus: const {},
    settings: PlannerSettings(
      dailyGoalHours: 4,
      termLabel: 'Term ${today.year}',
      termStart: weekStart,
    ),
  );
}

/// بيانات تجريبية نسبةً لليوم الحالي (نفس أجندة التصميم + أيام ثانية).
PlannerData seedPlannerData(DateTime now) {
  final today = dateOnly(now);
  DateTime day(int offset) => today.add(Duration(days: offset));

  return PlannerData(
    tasks: [
      StudyTask(
        id: 'seed-1',
        title: 'Quiz: Tension Structures & Load Vectors',
        course: 'ARCH 302',
        description: 'Review cable catenaries, structural formulas, and safety factor sheets.',
        type: TaskType.quiz,
        isUrgent: true,
        date: today,
        startMinutes: 14 * 60,
        durationMin: 45,
        dueMinutes: 23 * 60 + 59,
      ),
      StudyTask(
        id: 'seed-2',
        title: 'Video Lecture: Modern Structures Pt. 2',
        course: 'ARCH 302',
        description: 'Prof. Henderson • Lecture video & recap',
        type: TaskType.lecture,
        date: today,
        startMinutes: 17 * 60,
        durationMin: 75,
      ),
      StudyTask(
        id: 'seed-3',
        title: 'Civil Engineering Lecture (Hall B)',
        course: 'CIV 210',
        description: 'Notes Synced',
        type: TaskType.lecture,
        isDone: true,
        date: today,
        startMinutes: 9 * 60,
        durationMin: 90,
      ),
      StudyTask(
        id: 'seed-4',
        title: 'Assignment: Truss Analysis Problem Set',
        course: 'ARCH 302',
        description: 'Solve problems 1–6 and upload the PDF.',
        type: TaskType.assignment,
        date: day(1),
        startMinutes: 16 * 60,
        durationMin: 90,
        dueMinutes: 23 * 60 + 59,
      ),
      StudyTask(
        id: 'seed-5',
        title: 'Study: Chapter 3 Summary',
        course: 'CIV 210',
        type: TaskType.study,
        date: day(2),
        startMinutes: 10 * 60,
        durationMin: 60,
      ),
    ],
    freeFocus: {dayKey(today): 120},
    settings: PlannerSettings(
      dailyGoalHours: 5,
      termLabel: 'Fall ${today.year}',
      termStart: today.subtract(const Duration(days: 7 * 7)), // اليوم = الأسبوع 8
      streakDays: 14,
    ),
  );
}

/// بيانات بالذاكرة (بتروح عند إغلاق التطبيق) — للتجربة السريعة.
class InMemoryPlannerRepository implements PlannerRepository {
  InMemoryPlannerRepository({DateTime Function()? clock}) : _clock = clock ?? DateTime.now;

  final DateTime Function() _clock;
  PlannerData? _data;

  @override
  Future<PlannerData> load() async => _data ??= seedPlannerData(_clock());

  @override
  Future<void> save(PlannerData data) async => _data = data;
}

/// تخزين JSON: مرّر له دالتي قراءة/كتابة نص، واربطهم بـ SharedPreferences / Hive / ملف...
/// بدون ما نضيف أي حزمة هون:
///
/// ```dart
/// final prefs = await SharedPreferences.getInstance();
/// JsonPlannerRepository(
///   read: () async => prefs.getString('planner'),
///   write: (json) => prefs.setString('planner', json),
/// );
/// ```
/// أول تشغيل (أو ملف تالف) → جدول فارغ ويُكتب في التخزين المحلي.
class JsonPlannerRepository implements PlannerRepository {
  JsonPlannerRepository({
    required this.read,
    required this.write,
    DateTime Function()? clock,
  }) : _clock = clock ?? DateTime.now;

  final Future<String?> Function() read;
  final Future<void> Function(String json) write;
  final DateTime Function() _clock;

  @override
  Future<PlannerData> load() async {
    try {
      final raw = await read();
      if (raw != null && raw.isNotEmpty) {
        return PlannerData.fromJson(jsonDecode(raw) as Map<String, dynamic>);
      }
    } catch (_) {
      // تالف → جدول فارغ بدل ما يوقع التطبيق
    }
    final empty = emptyPlannerData(_clock());
    await write(jsonEncode(empty.toJson()));
    return empty;
  }

  @override
  Future<void> save(PlannerData data) => write(jsonEncode(data.toJson()));
}
