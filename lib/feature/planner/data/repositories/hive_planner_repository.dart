import 'dart:convert';

import 'package:hive_flutter/hive_flutter.dart';
import 'package:uniflow/core/services/storage/hive_boxes.dart';

import '../models/planner_ai_data.dart';
import '../models/planner_data.dart';
import 'planner_repository.dart';

class HivePlannerRepository implements PlannerRepository {
  HivePlannerRepository({DateTime Function()? clock})
      : _inner = JsonPlannerRepository(
          read: () async => Hive.box<String>(HiveBoxes.plannerData).get(HiveBoxes.entry),
          write: (json) => Hive.box<String>(HiveBoxes.plannerData).put(HiveBoxes.entry, json),
          clock: clock,
        );

  final JsonPlannerRepository _inner;

  @override
  Future<PlannerData> load() => _inner.load();

  @override
  Future<void> save(PlannerData data) => _inner.save(data);
}

abstract class PlannerAiRepository {
  Future<PlannerAiData> load();
  Future<void> save(PlannerAiData data);
}

class HivePlannerAiRepository implements PlannerAiRepository {
  Box<String> get _box => Hive.box<String>(HiveBoxes.plannerAi);

  @override
  Future<PlannerAiData> load() async {
    try {
      final raw = _box.get(HiveBoxes.entry);
      if (raw == null || raw.isEmpty) return PlannerAiData.initial();
      return PlannerAiData.fromJson(jsonDecode(raw) as Map<String, dynamic>);
    } catch (_) {
      return PlannerAiData.initial();
    }
  }

  @override
  Future<void> save(PlannerAiData data) async {
    await _box.put(HiveBoxes.entry, jsonEncode(data.toJson()));
  }
}

class InMemoryPlannerAiRepository implements PlannerAiRepository {
  PlannerAiData _data = PlannerAiData.initial();

  @override
  Future<PlannerAiData> load() async => _data;

  @override
  Future<void> save(PlannerAiData data) async => _data = data;
}
