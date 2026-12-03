import 'package:dio/dio.dart';

import '../../../../core/errors/failure.dart';
import '../../../../core/network/api_error_mapper.dart';
import '../../../../core/network/api_response.dart';
import 'leave_error_code.dart';

/// The leave type's own rules, as `POST /leave/requests` and
/// `PUT /leave/requests/:id` refuse with them (live 18 Nov 2026,
/// Nexton-Backend#192), as tokens `failure_localizer.dart` says in plain
/// words.
///
/// Four refusals carry the date or the numbers the text names
/// (`error.details`). They travel inside the token, after [_separator], so
/// the failure stays a plain `Failure.validation`: the same way
/// attendance's `CorrectionErrorCode` does it.
class LeaveRuleCode {
  const LeaveRuleCode._();

  static const String tokenTypeInactive = 'leaveRuleTypeInactive';
  static const String tokenTypeNotFound = 'leaveRuleTypeNotFound';
  static const String tokenGenderNotAllowed = 'leaveRuleGenderNotAllowed';
  static const String tokenGenderNotSet = 'leaveRuleGenderNotSet';
  static const String tokenNotYetAvailable = 'leaveRuleNotYetAvailable';
  static const String tokenHalfDayNotAllowed = 'leaveRuleHalfDayNotAllowed';
  static const String tokenNoticeTooShort = 'leaveRuleNoticeTooShort';
  static const String tokenTooLong = 'leaveRuleTooLong';
  static const String tokenSpanTooLong = 'leaveRuleSpanTooLong';

  /// Not a rule of the type, but refused on the same two calls and carried
  /// the same way: not enough days left in the year the server names, with
  /// the days left there and the days asked for (#87; `details` since
  /// Nexton-Backend#193). Without all three it is not this token at all, and
  /// the refusal keeps `LeaveErrorCode.tokenInsufficientBalance`.
  static const String tokenBalanceShortIn = 'leaveBalanceShortIn';

  static const String _separator = '|';

  /// A leave type that was deleted (or an id that is no type) has its own
  /// code since 24 Nov 2026 (Nexton-Backend#342). Before that it came as the
  /// server's general "invalid" code with this message, which is still
  /// read the same way.
  static const String _typeNotFoundMessage = 'leave type not found';

  static const Set<String> _tokens = {
    tokenTypeInactive,
    tokenTypeNotFound,
    tokenGenderNotAllowed,
    tokenGenderNotSet,
    tokenNotYetAvailable,
    tokenHalfDayNotAllowed,
    tokenNoticeTooShort,
    tokenTooLong,
    tokenSpanTooLong,
    tokenBalanceShortIn,
  };

  /// The failure a refused new request or edit stands for, or null when it
  /// is none of these rules (the older codes, no signal, a 500, a rule this
  /// App does not know: all left to the handling they already have).
  ///
  /// A rule whose date or numbers are missing or unreadable gives its token
  /// alone, which reads as the rule's general sentence: never a sentence
  /// with a blank in it. Not enough balance with no readable year gives
  /// null: it keeps the plain token it always had.
  static Failure? fromResponse(DioException error) {
    final data = error.response?.data;
    final apiError = ApiError.tryParse(data);
    final code = apiError?.code;
    final details = _details(data);

    final String? message;
    switch (code) {
      case 'LEAVE_TYPE_INACTIVE':
        message = tokenTypeInactive;
      case 'LEAVE_TYPE_NOT_FOUND':
        message = tokenTypeNotFound;
      case 'LEAVE_GENDER_NOT_ALLOWED':
        message = tokenGenderNotAllowed;
      case 'LEAVE_GENDER_NOT_SET':
        message = tokenGenderNotSet;
      case 'LEAVE_HALF_DAY_NOT_ALLOWED':
        message = tokenHalfDayNotAllowed;
      case 'LEAVE_SPAN_TOO_LONG':
        message = tokenSpanTooLong;
      case 'LEAVE_NOT_YET_AVAILABLE':
        message = _encode(tokenNotYetAvailable, [
          _date(details['available_from']),
        ]);
      case 'LEAVE_NOTICE_TOO_SHORT':
        message = _encode(tokenNoticeTooShort, [
          _days(details['min_notice_days']),
          _date(details['earliest_start_date']),
        ]);
      case 'LEAVE_TOO_LONG':
        // Only the limit is said. `requested_days` is not: the rule also
        // counts the days off between leave days, so that number need not
        // be the days the form showed, nor even be over the limit.
        message = _encode(tokenTooLong, [_days(details['max_days'])]);
      case LeaveErrorCode.insufficientBalance:
        final named = _encode(tokenBalanceShortIn, [
          _year(details['year']),
          _count(details['remaining_days']),
          _days(details['requested_days']),
        ]);
        // No year to name: not this token, the plain one.
        message = named == tokenBalanceShortIn ? null : named;
      case ApiErrorCodes.validationError:
        message = _isTypeNotFound(apiError?.message)
            ? tokenTypeNotFound
            : null;
      default:
        message = null;
    }
    return message == null
        ? null
        : Failure.validation(message: message, code: code);
  }

  /// The rule token [failure] carries, under any values, or null when it
  /// carries none.
  static String? tokenOf(Failure failure) => failure.maybeWhen(
    validation: (message, _, _) {
      final token = message.split(_separator).first;
      return _tokens.contains(token) ? token : null;
    },
    orElse: () => null,
  );

  /// The year [failure] says is short of days, or null when it names none.
  static int? balanceYearOf(Failure failure) => failure.maybeWhen(
    validation: (message, _, _) {
      final parts = message.split(_separator);
      if (parts.first != tokenBalanceShortIn || parts.length != 4) return null;
      return int.tryParse(parts[1]);
    },
    orElse: () => null,
  );

  /// True when the server refused the leave type itself: it was switched
  /// off, or is gone. The type list is then asked for again and the form
  /// waits for the user to pick another.
  static bool isTypeRefused(Failure failure) {
    final token = tokenOf(failure);
    return token == tokenTypeInactive || token == tokenTypeNotFound;
  }

  static bool _isTypeNotFound(String? message) {
    final text = (message ?? '').trim().toLowerCase();
    return text == _typeNotFoundMessage || text == '$_typeNotFoundMessage.';
  }

  /// The token with its values, or the token alone when any value is empty.
  static String _encode(String token, List<String> values) =>
      values.any((value) => value.isEmpty)
      ? token
      : [token, ...values].join(_separator);

  static Map<String, dynamic> _details(dynamic data) {
    final error = data is Map ? data['error'] : null;
    final details = error is Map ? error['details'] : null;
    return details is Map ? details.cast<String, dynamic>() : const {};
  }

  /// `05/03/2027` from `2027-03-05` or a date-time that starts with it: the
  /// calendar day as the server wrote it, never shifted by a time zone.
  /// Empty when it is not a real date.
  static String _date(dynamic value) {
    if (value is! String) return '';
    final match = RegExp(
      r'^(\d{4})-(\d{2})-(\d{2})(?!\d)',
    ).firstMatch(value.trim());
    if (match == null) return '';
    final year = int.parse(match.group(1)!);
    final month = int.parse(match.group(2)!);
    final day = int.parse(match.group(3)!);
    final date = DateTime(year, month, day);
    // `2027-13-45` rolls over into another day, and year 1 is an empty
    // value: neither is a date the server meant.
    if (date.year != year || date.month != month || date.day != day) return '';
    if (year < 2000) return '';
    return '${match.group(3)}/${match.group(2)}/${match.group(1)}';
  }

  /// A year as text, from a whole number or one sent as text. Empty for
  /// anything that is not a year a balance could be for.
  static String _year(dynamic value) {
    final number = switch (value) {
      int n => n,
      double d when d.isFinite && d == d.truncateToDouble() => d.toInt(),
      String s => int.tryParse(s.trim()),
      _ => null,
    };
    if (number == null || number < 2000 || number > 2200) return '';
    return '$number';
  }

  /// The days left as text: like [_days], but none left (`0`) is a real
  /// answer here, and fewer than none (an allowance lowered below what is
  /// already used) reads as `0` too. Empty for what is not a number, or an
  /// absurd one.
  static String _count(dynamic value) {
    final number = switch (value) {
      num n => n.toDouble(),
      String s => double.tryParse(s.trim()),
      _ => null,
    };
    if (number == null || !number.isFinite) return '';
    if (number > 3660) return '';
    if (number <= 0) return '0';
    final text = number.toStringAsFixed(2);
    return text.replaceFirst(RegExp(r'\.?0+$'), '');
  }

  /// A day count as text: `5` for 5 or 5.0, `7.5` for a half. Read from a
  /// number or from a number sent as text. Empty for anything that is not a
  /// count of days a sentence could name: zero, negative, or absurdly large.
  static String _days(dynamic value) {
    final number = switch (value) {
      num n => n.toDouble(),
      String s => double.tryParse(s.trim()),
      _ => null,
    };
    if (number == null || !number.isFinite) return '';
    if (number < 0.5 || number > 3660) return '';
    final text = number.toStringAsFixed(2);
    return text.replaceFirst(RegExp(r'\.?0+$'), '');
  }
}
