import '../../domain/entities/public_holidays.dart';
import 'leave_parse.dart';

/// Reads one row of `GET /core_hr/holidays` (#130): `name`, `name_lo`,
/// `date` (`YYYY-MM-DD`) and `is_recurring`.
class HolidayModel {
  const HolidayModel._();

  /// The holiday, or null for a row with no real date. Such a row is left
  /// out rather than guessed at; the server still skips that day in a
  /// range.
  static PublicHoliday? fromJson(Map<String, dynamic> json) {
    final date = _date(json['date']);
    if (date == null) return null;

    return PublicHoliday(
      name: LeaveJson.str(json['name']) ?? '',
      nameLo: LeaveJson.nonEmpty(json['name_lo']),
      date: date,
      isRecurring: LeaveJson.boolOf(json['is_recurring']),
    );
  }

  /// The calendar day as the server wrote it (`2027-01-01`, or a date-time
  /// that starts with it), never shifted by a time zone. Null when it is not
  /// a real date: `2027-02-30` is not rolled over into March.
  static DateTime? _date(dynamic value) {
    final text = LeaveJson.str(value)?.trim();
    if (text == null) return null;
    final match = RegExp(r'^(\d{4})-(\d{2})-(\d{2})(?!\d)').firstMatch(text);
    if (match == null) return null;
    final year = int.parse(match.group(1)!);
    final month = int.parse(match.group(2)!);
    final day = int.parse(match.group(3)!);
    final date = DateTime(year, month, day);
    if (date.year != year || date.month != month || date.day != day) {
      return null;
    }
    return date;
  }
}
