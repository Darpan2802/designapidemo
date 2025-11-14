import 'package:designapidemo/api/api.dart';
import 'package:designapidemo/models/event_session.dart';
import 'package:flutter/material.dart';
import 'package:table_calendar/table_calendar.dart';

class EventCalendarScreen extends StatefulWidget {
  const EventCalendarScreen({super.key});

  @override
  State<EventCalendarScreen> createState() => _EventCalendarScreenState();
}

class _EventCalendarScreenState extends State<EventCalendarScreen> {
  Map<DateTime, EventSession> sessionMap = {};
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    loadSessions();
  }

  Future<void> loadSessions() async {
    final sessions = await fetchEventSessions();
    setState(() {
      for (var s in sessions) {
        sessionMap[DateTime(s.date.year, s.date.month, s.date.day)] = s;
      }
      isLoading = false;
    });
  }

  Color getColor(EventSession session) {
    final now = DateTime.now();

    if (session.isCanceled) return Colors.red;
    if (session.isNotAttended) return Colors.yellow;
    if (session.isBooked) {
      return session.date.isBefore(DateTime(now.year, now.month, now.day))
          ? Colors.green
          : Colors.blue.shade900;
    }
    if (session.isAvailable) return Colors.lightBlue.shade200;
    return Colors.grey.shade300;
  }

  @override
  Widget build(BuildContext context) {
    if (isLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    return Scaffold(
      appBar: AppBar(title: const Text('Event Calendar')),
      body: TableCalendar(
        firstDay: DateTime.utc(2020, 1, 1),
        lastDay: DateTime.utc(2030, 12, 31),
        focusedDay: DateTime.now(),
        calendarBuilders: CalendarBuilders(
          defaultBuilder: (context, day, _) {
            final session = sessionMap[DateTime(day.year, day.month, day.day)];
            if (session != null) {
              return Container(
                margin: const EdgeInsets.all(6),
                decoration: BoxDecoration(
                  color: getColor(session),
                  shape: BoxShape.circle,
                ),
                alignment: Alignment.center,
                child: Text(
                  '${day.day}',
                  style: const TextStyle(color: Colors.white),
                ),
              );
            }
            return null;
          },
        ),
      ),
    );
  }
}