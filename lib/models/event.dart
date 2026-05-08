import 'package:flutter/material.dart';

abstract class CalendarEvent {
  final String id;
  final String title;
  final String? location;
  final DateTime startTime;
  final DateTime endTime;

  const CalendarEvent({
    required this.id,
    required this.title,
    required this.startTime,
    required this.endTime,
    this.location,
  });

  Color get color;
  IconData get icon;
  String get categoryLabel;

  Duration get duration => endTime.difference(startTime);

  bool isOnDay(DateTime day) {
    return startTime.year == day.year &&
        startTime.month == day.month &&
        startTime.day == day.day;
  }

  int minutesFrom(int startHour) =>
      (startTime.hour - startHour) * 60 + startTime.minute;
}