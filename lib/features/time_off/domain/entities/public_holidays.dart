import 'package:equatable/equatable.dart';

/// One row of the company's public holidays (`GET /core_hr/holidays`).
class PublicHoliday extends Equatable {
  final String name;
  final String? nameLo;

  /// The calendar day, at midnight. For a recurring holiday only its month
  /// and day count.
  final DateTime date;

  /// True when the holiday comes back on the same month and day every year.
  final bool isRecurring;

  const PublicHoliday({
    required this.name,
    this.nameLo,
    required this.date,
    required this.isRecurring,
  });

  @override
  List<Object?> get props => [name, nameLo, date, isRecurring];
}

/// The company's public holidays (#130).
///
/// Since 16 Nov 2026 the server leaves them out of a date range unless the
/// leave type counts holidays (`include_holidays`), and charges every
/// separate day it is sent, a holiday too. [isHoliday] matches a day the way
/// the server does (`WorkingDaysInRangeRepo`): a recurring row by month and
/// day in any year, a one-off row by its date.
///
/// Separate from the company's own days off (`CompanyDaysOff`): those are
/// never charged in a range, on any type.
class PublicHolidays extends Equatable {
  final List<PublicHoliday> holidays;

  const PublicHolidays(this.holidays);

  /// A company with no public holidays listed.
  static const none = PublicHolidays([]);

  /// True when [day] is one of the holidays. A recurring 29 February is a
  /// holiday only in a year that has one, as on the server.
  bool isHoliday(DateTime day) {
    for (final holiday in holidays) {
      final date = holiday.date;
      if (date.month != day.month || date.day != day.day) continue;
      if (holiday.isRecurring || date.year == day.year) return true;
    }
    return false;
  }

  /// True when some holiday falls in [month]'s year and month.
  bool hasHolidayIn(DateTime month) {
    final days = DateTime(month.year, month.month + 1, 0).day;
    for (var day = 1; day <= days; day++) {
      if (isHoliday(DateTime(month.year, month.month, day))) return true;
    }
    return false;
  }

  @override
  List<Object?> get props => [holidays];
}
