import 'package:intl/intl.dart';

class DateFormatter {
  static String dayOfWeek(DateTime dt) => DateFormat('EEEE').format(dt);
  static String hour(DateTime dt) => DateFormat('HH:mm').format(dt);
  static String full(DateTime dt) => DateFormat('EEEE, MMM d').format(dt);
}