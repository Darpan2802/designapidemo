import 'package:designapidemo/models/event_session.dart';
import 'package:http/http.dart' as http;
import 'package:xml/xml.dart' as xml;

Future<List<EventSession>> fetchEventSessions() async {
  final url = Uri.parse(
    'https://www.kuwaiterp.com/ERPMobileAPI/api/event/GetAllBookedEventSessionList/78/79835',
  );
  final response = await http.get(url);

  if (response.statusCode == 200) {
    final document = xml.XmlDocument.parse(response.body);
    final sessions = <EventSession>[];

    for (var node in document.findAllElements('d2p1:EventSessionDate')) {
      final parent = node.parent!;
      DateTime date = DateTime.parse(node.text);

      bool isAvailable = parent.getElement('d2p1:IsAvailable')?.text == '1';
      bool isBooked = parent.getElement('d2p1:IsBooked')?.text == '1';
      bool isCanceled = parent.getElement('d2p1:IsCanceled')?.text == '1';
      bool isNotAttended = parent.getElement('d2p1:IsNotAttended')?.text == '1';

      sessions.add(EventSession(
        date: date,
        isAvailable: isAvailable,
        isBooked: isBooked,
        isCanceled: isCanceled,
        isNotAttended: isNotAttended,
      ));
    }
    return sessions;
  } else {
    throw Exception('Failed to load event sessions');
  }
}