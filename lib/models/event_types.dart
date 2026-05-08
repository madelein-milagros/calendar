import 'package:flutter/material.dart';
import '../app_colors.dart';
import 'event.dart';

class MeetingEvent extends CalendarEvent {
  const MeetingEvent({
    required super.id,
    required super.title,
    required super.startTime,
    required super.endTime,
    super.location,
  });

  @override
  Color get color => AppColors.meetingColor;
  @override
  IconData get icon => Icons.video_camera_front_outlined;
  @override
  String get categoryLabel => 'Reunión';
}

class TaskEvent extends CalendarEvent {
  const TaskEvent({
    required super.id,
    required super.title,
    required super.startTime,
    required super.endTime,
    super.location,
  });

  @override
  Color get color => AppColors.taskColor;
  @override
  IconData get icon => Icons.task_alt;
  @override
  String get categoryLabel => 'Tarea';
}

class PersonalEvent extends CalendarEvent {
  const PersonalEvent({
    required super.id,
    required super.title,
    required super.startTime,
    required super.endTime,
    super.location,
  });

  @override
  Color get color => AppColors.personalColor;
  @override
  IconData get icon => Icons.favorite_outline;
  @override
  String get categoryLabel => 'Personal';
}

class ReminderEvent extends CalendarEvent {
  const ReminderEvent({
    required super.id,
    required super.title,
    required super.startTime,
    required super.endTime,
    super.location,
  });

  @override
  Color get color => AppColors.reminderColor;
  @override
  IconData get icon => Icons.notifications_outlined;
  @override
  String get categoryLabel => 'Recordatorio';
}