import 'package:hive_flutter/hive_flutter.dart';

/// صناديق Hive النصية. البيانات JSON، من دون adapters.
class HiveBoxes {
  HiveBoxes._();

  static const plannerData = 'planner_data';
  static const plannerAi = 'planner_ai';
  static const learningProgress = 'learning_progress';
  static const entry = 'data';

  static Future<void> open() async {
    await Hive.initFlutter();
    if (!Hive.isBoxOpen(plannerData)) {
      await Hive.openBox<String>(plannerData);
    }
    if (!Hive.isBoxOpen(plannerAi)) {
      await Hive.openBox<String>(plannerAi);
    }
    if (!Hive.isBoxOpen(learningProgress)) {
      await Hive.openBox<String>(learningProgress);
    }
  }
}
