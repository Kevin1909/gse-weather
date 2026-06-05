import 'package:intl/intl.dart';

class DateHelper {
  static String formatDate(String date) {
    final parsed = DateTime.parse(date);
    return DateFormat('d MMM yyyy', 'es').format(parsed);
  }
}