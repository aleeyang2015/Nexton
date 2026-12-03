import 'package:flutter_test/flutter_test.dart';
import 'package:next_on/features/time_off/domain/entities/public_holidays.dart';

/// The company's public holidays (`GET /core_hr/holidays`, #130): which
/// days they are, matched the way the server's `WorkingDaysInRangeRepo`
/// does it.
void main() {
  PublicHolidays only(DateTime date, {bool recurring = false}) =>
      PublicHolidays([
        PublicHoliday(name: 'Holiday', date: date, isRecurring: recurring),
      ]);

  test('a one-off holiday is its own date only', () {
    final holidays = only(DateTime(2027, 1, 1));

    expect(holidays.isHoliday(DateTime(2027, 1, 1)), isTrue);
    expect(holidays.isHoliday(DateTime(2028, 1, 1)), isFalse);
    expect(holidays.isHoliday(DateTime(2026, 1, 1)), isFalse);
    expect(holidays.isHoliday(DateTime(2027, 1, 2)), isFalse);
  });

  test('a recurring holiday is its month and day in every year, before and '
      'after the year it was saved with', () {
    final holidays = only(DateTime(2027, 4, 14), recurring: true);

    expect(holidays.isHoliday(DateTime(2027, 4, 14)), isTrue);
    expect(holidays.isHoliday(DateTime(2026, 4, 14)), isTrue);
    expect(holidays.isHoliday(DateTime(2031, 4, 14)), isTrue);
    expect(holidays.isHoliday(DateTime(2027, 4, 15)), isFalse);
    expect(holidays.isHoliday(DateTime(2027, 5, 14)), isFalse);
  });

  test('a recurring 29 February is a holiday only in a year that has one', () {
    final holidays = only(DateTime(2028, 2, 29), recurring: true);

    expect(holidays.isHoliday(DateTime(2032, 2, 29)), isTrue);
    // 2027 has no 29 February: neither its 28th nor 1 March stands in.
    expect(holidays.isHoliday(DateTime(2027, 2, 28)), isFalse);
    expect(holidays.isHoliday(DateTime(2027, 3, 1)), isFalse);
  });

  test('a time of day on the day asked about changes nothing', () {
    final holidays = only(DateTime(2027, 1, 1));

    expect(holidays.isHoliday(DateTime(2027, 1, 1, 23, 59)), isTrue);
  });

  test('none: no day is a holiday', () {
    expect(PublicHolidays.none.isHoliday(DateTime(2027, 1, 1)), isFalse);
  });
}
