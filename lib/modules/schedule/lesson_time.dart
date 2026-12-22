import 'package:intl/intl.dart';
import 'package:mr_mm/model/schedule_model.dart';

/// Reads the stored month, day, hour and am/pm of a lesson for display.
///
/// Lessons are stored without a year, so the date closest to today is used:
/// in December, a lesson on 5 January is next month, not eleven months ago.
class LessonTime {
  final ScheduleModel lesson;
  final DateTime now;

  /// Null when the stored day doesn't exist, such as 31 February.
  final DateTime? date;

  LessonTime(this.lesson, {required this.now})
      : date =
            _closestDate(int.parse(lesson.month), int.parse(lesson.day), now);

  static DateTime? _closestDate(int month, int day, DateTime now) {
    final today = DateTime.utc(now.year, now.month, now.day);
    DateTime? best;
    for (final year in [now.year, now.year + 1, now.year - 1]) {
      final candidate = DateTime.utc(year, month, day);
      if (candidate.month != month) continue;
      if (best == null ||
          candidate.difference(today).abs() < best.difference(today).abs()) {
        best = candidate;
      }
    }
    return best;
  }

  /// Whole days from today: 0 today, 1 tomorrow, negative in the past.
  int? get daysAway =>
      date?.difference(DateTime.utc(now.year, now.month, now.day)).inDays;

  int get _minutesOfDay {
    final hour =
        lesson.hour % 12 + (lesson.type.toLowerCase() == 'pm' ? 12 : 0);
    return hour * 60 + lesson.minute;
  }

  bool get isUpcoming {
    final days = daysAway;
    if (days == null || days < 0) return false;
    return days > 0 || _minutesOfDay >= now.hour * 60 + now.minute;
  }

  /// "9:05"
  String get clock =>
      '${lesson.hour}:${lesson.minute.toString().padLeft(2, '0')}';

  /// "am" or "pm"
  String get period => lesson.type;

  /// "23 December", exactly as it was entered.
  String get dayAndMonth =>
      '${lesson.day} ${DateFormat.MMMM().format(DateTime(2024, int.parse(lesson.month)))}';

  /// "23 Dec"
  String get shortDate =>
      '${lesson.day} ${DateFormat.MMM().format(DateTime(2024, int.parse(lesson.month)))}';

  /// "Wednesday, 23 December"
  String get fullDate => date == null
      ? dayAndMonth
      : '${DateFormat.EEEE().format(date!)}, $dayAndMonth';

  /// "Today", "Tomorrow", or null.
  String? get relativeDay => switch (daysAway) {
        0 => 'Today',
        1 => 'Tomorrow',
        _ => null,
      };

  static int compare(LessonTime a, LessonTime b) {
    final byDay = (a.daysAway ?? 1000).compareTo(b.daysAway ?? 1000);
    return byDay != 0 ? byDay : a._minutesOfDay.compareTo(b._minutesOfDay);
  }

  /// Lessons that haven't started yet, soonest first.
  static List<LessonTime> upcoming(List<ScheduleModel> lessons, DateTime now) =>
      [for (final lesson in lessons) LessonTime(lesson, now: now)]
          .where((lesson) => lesson.isUpcoming)
          .toList()
        ..sort(compare);
}

/// The lessons of one date, in time order.
class LessonDay {
  final List<LessonTime> lessons;

  LessonDay(this.lessons);

  LessonTime get first => lessons.first;

  bool get isPast => (first.daysAway ?? 0) < 0;

  /// Today and later first, then past days with the latest on top.
  static List<LessonDay> group(List<ScheduleModel> schedules, DateTime now) {
    final sorted = [for (final s in schedules) LessonTime(s, now: now)]
      ..sort(LessonTime.compare);
    final days = <String, List<LessonTime>>{};
    for (final lesson in sorted) {
      days.putIfAbsent(lesson.fullDate, () => []).add(lesson);
    }
    final all = days.values.map(LessonDay.new).toList();
    return [
      ...all.where((day) => !day.isPast),
      ...all.where((day) => day.isPast).toList().reversed,
    ];
  }
}
