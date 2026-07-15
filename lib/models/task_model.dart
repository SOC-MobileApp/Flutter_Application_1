import 'package:flutter/material.dart';

class Task {
  final String title;
  final String names;
  final String time;
  final String category;
  final List<String> avatars;
  Task({
    required this.title,
    required this.names,
    required this.time,
    required this.category,
    required this.avatars,
  });
  Color get color {
    switch (category) {
      case "done":
        return const Color(0xFF00B388);
      case "ongoing":
        return const Color(0xFFFF1B5E);
      case "in_progress":
        return const Color(0xFFFF9E2D);
      case "review":
        return const Color(0xFF29BAE2);
      default:
        return Colors.grey;
    }
  }
}