import 'package:flutter_test/flutter_test.dart';
import 'package:next_on/features/time_off/domain/entities/leave_duration_type.dart';
import 'package:next_on/features/time_off/domain/entities/public_holidays.dart';
import 'package:next_on/features/time_off/presentation/providers/leave_form_rules.dart';
import 'package:next_on/features/time_off/presentation/providers/leave_request_form_state.dart';

import '../../support/leave_test_doubles.dart';

/// Public holidays inside a leave (#130). Since 16 Nov 2026 the server leaves
/// them out of a date range unless the type counts holidays
/// (`include_holidays`), and charges every separate day it is sent.
///
/// The issue's example: a company closed on Sundays, 1 January 2027 (a
/// Friday) in the holiday list. 30 December 2026 is a Wednesday, 2 January
/// 2027 a Saturday, 3 January a Sunday.
void main() {
  final dec30 = DateTime(2026, 12, 30);
  final dec31 = DateTime(2026, 12, 31);
  final jan1 = DateTime(2027, 1, 1);
  final jan2 = DateTime(2027, 1, 2);
  final newYear = PublicHolidays([
    PublicHoliday(name: 'New Year', date: jan1, isRecurring: true),
  ]);

  LeaveRequestFormState range(
    DateTime start,
    DateTime end, {
    bool countsHolidays = false,
    bool holidaysKnown = true,
  }) => LeaveRequestFormState(
    leaveTypeId: 'lt-annual',
    rangeStart: start,
    rangeEnd: end,
    daysOff: sundaysOff,
    holidays: holidaysKnown ? newYear : null,
    countsHolidays: countsHolidays,
  );

  LeaveRequestFormState separate(
    List<DateTime> dates, {
    bool countsHolidays = false,
    bool holidaysKnown = true,
    LeaveDurationType duration = LeaveDurationType.fullDay,
    String? editingId,
    List<DateTime> originalDates = const [],
  }) => LeaveRequestFormState(
    editingRequestId: editingId,
    leaveTypeId: 'lt-annual',
    mode: LeaveDaysMode.separateDays,
    dates: dates,
    durationType: duration,
    daysOff: sundaysOff,
    holidays: holidaysKnown ? newYear : null,
    countsHolidays: countsHolidays,
    originalLeaveTypeId: editingId == null ? null : 'lt-annual',
    originalDates: originalDates,
  );

  LeaveFormBlock? block(LeaveRequestFormState state) => LeaveFormRules.block(
    state: state,
    type: sampleLeaveType(),
    remainingByYear: const {2026: 10, 2027: 10},
  );

  group('a range', () {
    test('on a type that does not count holidays, the holiday is left out: '
        '3 days, 2 in 2026 and 1 in 2027', () {
      final state = range(dec30, jan2);

      expect(state.totalDays, 3);
      expect(state.chargedDays, [dec30, dec31, jan2]);
      expect(state.daysByYear, {2026: 2, 2027: 1});
    });

    test('on a type that counts holidays, the holiday is a normal day: 4 days '
        '(H2)', () {
      final state = range(dec30, jan2, countsHolidays: true);

      expect(state.totalDays, 4);
      expect(state.daysByYear, {2026: 2, 2027: 2});
    });

    test('holidays not known: the count is left to the server on a type that '
        'does not count them, and known on one that does (H4)', () {
      expect(range(dec30, jan2, holidaysKnown: false).totalDays, isNull);
      expect(range(dec30, jan2, holidaysKnown: false).daysByYear, isNull);
      expect(
        range(dec30, jan2, holidaysKnown: false, countsHolidays: true)
            .totalDays,
        4,
      );
    });

    test('a range of only the holiday is all days off on a type that does not '
        'count it, and one day on one that does', () {
      expect(range(jan1, jan1).isAllDaysOff, isTrue);
      expect(block(range(jan1, jan1)), LeaveFormBlock.allDaysOff);
      expect(range(jan1, jan1, countsHolidays: true).isAllDaysOff, isFalse);
      expect(block(range(jan1, jan1, countsHolidays: true)), isNull);
    });
  });

  group('the return date skips holidays on every type (H3)', () {
    test('a leave ending 31 December is back on 2 January', () {
      expect(range(dec30, dec31).returnToWorkDate, jan2);
      expect(range(dec30, dec31, countsHolidays: true).returnToWorkDate, jan2);
      expect(separate([dec31]).returnToWorkDate, jan2);
    });

    test('and company days off too: a leave ending on 2 January (a '
        'Saturday) is back on Monday the 4th', () {
      expect(separate([jan2]).returnToWorkDate, DateTime(2027, 1, 4));
    });

    test('holidays not known: only the days off are skipped', () {
      expect(range(dec30, dec31, holidaysKnown: false).returnToWorkDate, jan1);
    });

    test('days off not known: the holidays are still skipped', () {
      final state = separate([dec31]).copyWith(daysOff: null);

      expect(state.returnToWorkDate, jan2);
    });
  });

  group('a holiday picked as a separate day (H1, H2, H4)', () {
    test('blocks on a type that does not count holidays, and is named', () {
      final state = separate([dec30, dec31, jan1]);

      expect(LeaveFormRules.pickedHoliday(state), jan1);
      expect(block(state), LeaveFormBlock.holidayPicked);
    });

    test('a half day on it blocks the same way', () {
      final state = separate([jan1], duration: LeaveDurationType.firstHalf);

      expect(block(state), LeaveFormBlock.holidayPicked);
    });

    test('is a normal day on a type that counts holidays', () {
      final state = separate([dec31, jan1], countsHolidays: true);

      expect(LeaveFormRules.pickedHoliday(state), isNull);
      expect(block(state), isNull);
      expect(state.totalDays, 2);
    });

    test('nothing is checked while the holidays are not known', () {
      final state = separate([jan1], holidaysKnown: false);

      expect(LeaveFormRules.pickedHoliday(state), isNull);
      expect(block(state), isNull);
    });

    test('is not a company day off: that check does not name it', () {
      expect(LeaveFormRules.pickedDayOff(separate([jan1])), isNull);
    });

    test('an edit keeps a holiday it already had (HR added it since): a '
        'reason-only edit still saves', () {
      final state = separate(
        [dec31, jan1],
        editingId: 'req-7',
        originalDates: [dec31, jan1],
      );

      expect(LeaveFormRules.pickedHoliday(state), isNull);
      expect(block(state), isNull);
    });

    test('an edit that adds the holiday is blocked on it', () {
      final state = separate(
        [dec31, jan1],
        editingId: 'req-7',
        originalDates: [dec31],
      );

      expect(LeaveFormRules.pickedHoliday(state), jan1);
      expect(block(state), LeaveFormBlock.holidayPicked);
    });
  });
}
