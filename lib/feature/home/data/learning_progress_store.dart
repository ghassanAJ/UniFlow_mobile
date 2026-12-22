import 'dart:convert';

import 'package:hive_flutter/hive_flutter.dart';
import 'package:uniflow/core/services/storage/hive_boxes.dart';
import 'package:uniflow/feature/home/data/model/learning_progress.dart';

class LearningProgressStore {
  Box<String> get _box => Hive.box<String>(HiveBoxes.learningProgress);

  LearningProgress? load() {
    final raw = _box.get(HiveBoxes.entry);
    if (raw == null || raw.isEmpty) return null;
    try {
      return LearningProgress.fromJson(jsonDecode(raw) as Map<String, dynamic>);
    } catch (_) {
      return null;
    }
  }

  Future<void> save(LearningProgress progress) {
    return _box.put(HiveBoxes.entry, jsonEncode(progress.toJson()));
  }
}
