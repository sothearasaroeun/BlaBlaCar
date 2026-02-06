import 'package:intl/intl.dart';

///
/// Utility class for formatting DateTime objects into human-readable strings.
///
class DateTimeUtils {
  
  static String formatDateTime(DateTime dateTime) {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final target = DateTime(dateTime.year, dateTime.month, dateTime.day);

    if (target == today) {
      return 'Today';
    } else if (target == today.subtract(const Duration(days: 1))) {
      return 'Yesterday';
    } else if (target == today.add(const Duration(days: 1))) {
      return 'Tomorrow';
    } else {
      // Example: Wed 12 Feb
      return DateFormat('E d MMM').format(dateTime);
    }
  }

  static String formatTime(DateTime dateTime) {
    // Example: 14:30 (24-hour format)
    return DateFormat('HH:mm').format(dateTime);
  }
}