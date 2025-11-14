class EventSession {
  final DateTime date;
  final bool isAvailable;
  final bool isBooked;
  final bool isCanceled;
  final bool isNotAttended;

  EventSession({
    required this.date,
    required this.isAvailable,
    required this.isBooked,
    required this.isCanceled,
    required this.isNotAttended,
  });
}