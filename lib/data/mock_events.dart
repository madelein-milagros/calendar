import '../models/event.dart';
import '../models/event_types.dart';

class MockEvents {
  static List<CalendarEvent> getWeekEvents() {
    final now = DateTime.now();
    final monday = DateTime(now.year, now.month, now.day)
        .subtract(Duration(days: now.weekday - 1));

    DateTime at(int dayOffset, int hour, int minute) {
      final d = monday.add(Duration(days: dayOffset));
      return DateTime(d.year, d.month, d.day, hour, minute);
    }

    return <CalendarEvent>[
      MeetingEvent(id: '1', title: 'Reunión de equipo EduSmart', location: 'Sala A', startTime: at(0, 9, 0), endTime: at(0, 10, 30)),
      PersonalEvent(id: '2', title: 'Almuerzo con Diana', location: 'Café Verde', startTime: at(0, 12, 30), endTime: at(0, 13, 30)),
      TaskEvent(id: '3', title: 'Revisar Pull Request #42', startTime: at(0, 14, 0), endTime: at(0, 15, 0)),

      PersonalEvent(id: '4', title: 'Gimnasio', location: 'Smart Fit', startTime: at(1, 7, 0), endTime: at(1, 8, 0)),
      MeetingEvent(id: '5', title: 'Daily Standup', startTime: at(1, 9, 30), endTime: at(1, 10, 0)),
      TaskEvent(id: '6', title: 'Avance Diseño de Procesos', startTime: at(1, 16, 0), endTime: at(1, 18, 0)),

      ReminderEvent(id: '7', title: 'Pagar membresía', startTime: at(2, 8, 0), endTime: at(2, 8, 30)),
      MeetingEvent(id: '8', title: 'Clase de Flutter', location: 'Aula 305', startTime: at(2, 10, 0), endTime: at(2, 12, 0)),
      TaskEvent(id: '9', title: 'Entrega calendario', startTime: at(2, 19, 0), endTime: at(2, 20, 30)),

      MeetingEvent(id: '10', title: 'Asesoría con profesor', startTime: at(3, 11, 0), endTime: at(3, 12, 0)),
      PersonalEvent(id: '11', title: 'Cita médica', location: 'Clínica Internacional', startTime: at(3, 15, 30), endTime: at(3, 16, 30)),

      MeetingEvent(id: '12', title: 'Demo del sprint', startTime: at(4, 9, 0), endTime: at(4, 10, 0)),
      TaskEvent(id: '13', title: 'Documentar API', startTime: at(4, 14, 0), endTime: at(4, 17, 0)),
      ReminderEvent(id: '14', title: 'Llamar a mamá', startTime: at(4, 19, 30), endTime: at(4, 20, 0)),

      PersonalEvent(id: '15', title: 'Brunch con amigos', location: 'Larcomar', startTime: at(5, 11, 0), endTime: at(5, 13, 0)),
      PersonalEvent(id: '16', title: 'Cine', startTime: at(5, 18, 0), endTime: at(5, 20, 30)),

      TaskEvent(id: '17', title: 'Estudiar para examen', startTime: at(6, 10, 0), endTime: at(6, 12, 0)),
      ReminderEvent(id: '18', title: 'Preparar mochila', startTime: at(6, 21, 0), endTime: at(6, 21, 30)),
    ];
  }
}