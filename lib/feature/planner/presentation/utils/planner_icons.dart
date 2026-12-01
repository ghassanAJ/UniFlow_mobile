import 'package:flutter/material.dart';

import '../../data/models/study_task.dart';

IconData taskTypeIcon(TaskType type) => switch (type) {
      TaskType.quiz => Icons.quiz_outlined,
      TaskType.lecture => Icons.smart_display_outlined,
      TaskType.assignment => Icons.assignment_outlined,
      TaskType.study => Icons.menu_book_outlined,
      TaskType.exam => Icons.school_outlined,
    };

String taskTypeLabel(TaskType type) => switch (type) {
      TaskType.quiz => 'Quiz',
      TaskType.lecture => 'Lecture',
      TaskType.assignment => 'Assignment',
      TaskType.study => 'Study',
      TaskType.exam => 'Exam',
    };
