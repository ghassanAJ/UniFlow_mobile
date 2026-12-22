import 'package:flutter/material.dart';

class ActiveCourse {
  final String title, college, instructor, imageUrl;
  final int watchedVideos, totalVideos;
  final double? progressFraction;

  const ActiveCourse({
    required this.title,
    required this.college,
    required this.instructor,
    required this.imageUrl,
    required this.watchedVideos,
    required this.totalVideos,
    this.progressFraction,
  });

  double get progress {
    final fraction = progressFraction;
    if (fraction != null) return fraction.clamp(0.0, 1.0);
    if (totalVideos == 0) return 0;
    return watchedVideos / totalVideos;
  }
}

class Course {
  final int id;
  final String title, category, faculty, imageUrl, price;
  final double rating;

  const Course({
    required this.id,
    required this.title,
    required this.category,
    required this.faculty,
    required this.imageUrl,
    required this.price,
    required this.rating,
  });
}

class Teacher {
  final int? id;
  final String name, imageUrl;
  final int coursesCount;

  const Teacher({
    this.id,
    required this.name,
    required this.imageUrl,
    required this.coursesCount,
  });
}

class CategoryItem {
  final String label;
  final IconData icon;

  const CategoryItem({required this.label, required this.icon});
}

class Announcement {
  final String tag, duration, date, title, description, imageUrl;

  const Announcement({
    required this.tag,
    required this.duration,
    required this.date,
    required this.title,
    required this.description,
    required this.imageUrl,
  });
}
