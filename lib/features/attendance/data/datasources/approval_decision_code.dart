import '../../../time_off/data/datasources/leave_error_code.dart';

/// What an approver's decision on an attendance request can be refused with
/// (#46 off-site scans, #47 "forgot to scan": the same codes from the same
/// workflow), as tokens `failure_localizer.dart` says in plain words. One
/// table for both; off-site adds the two refusals only a check-out raises
/// (`OffsiteErrorCode.decisionTokenByWire`).
class ApprovalDecisionCode {
  ApprovalDecisionCode._();

  // Wire codes.
  static const String notPending = 'NOT_PENDING';
  static const String stepChanged = 'STEP_CHANGED';
  static const String notApprover = 'NOT_APPROVER';
  static const String employeeNotFound = 'EMPLOYEE_NOT_FOUND';
  static const String tooEarlyCheckin = 'TOO_EARLY_CHECKIN';
  static const String correctionTimeInFuture = 'CORRECTION_TIME_IN_FUTURE';

  /// Someone already decided it (`NOT_PENDING`): the row goes and the lists
  /// are read again.
  static const String tokenAlreadyDecided = 'apprAlreadyDecided';

  /// `NOT_APPROVER`: another approver must decide this step. The decision
  /// notifier turns it into [tokenCannotDecideOwn] on the caller's own.
  static const String tokenAnotherApprover = 'apprAnotherApprover';

  /// `NOT_APPROVER` on the caller's own request.
  static const String tokenCannotDecideOwn = 'apprCannotDecideOwn';

  /// The final approval writes the punch, and the session rule can still
  /// turn it down: the request stays waiting, so the row stays. Said with
  /// #8's "it isn't time to clock in yet"; off-site has its own words.
  static const String tokenTooEarlyCheckin = 'apprTooEarlyCheckin';

  /// `CORRECTION_TIME_IN_FUTURE` (#131): the last approval would write a
  /// time that has not come yet. Nothing is written and the request stays
  /// waiting, so the row stays. "Forgot to scan" only.
  static const String tokenTimeInFuture = 'apprTimeInFuture';

  /// Wire code → client token, for approve and reject: the entries both
  /// kinds share. `TOO_EARLY_CHECKIN` each kind words itself
  /// ([correctionTokenByWire], `OffsiteErrorCode.decisionTokenByWire`).
  static const Map<String, String> tokenByWire = {
    notPending: tokenAlreadyDecided,
    stepChanged: LeaveErrorCode.tokenStepChanged,
    notApprover: tokenAnotherApprover,
    employeeNotFound: LeaveErrorCode.tokenEmployeeNotFound,
  };

  /// The "forgot to scan" decisions' table (#47): the shared one, #8's
  /// too-early text, and a time that has not come yet (#131).
  static const Map<String, String> correctionTokenByWire = {
    ...tokenByWire,
    tooEarlyCheckin: tokenTooEarlyCheckin,
    correctionTimeInFuture: tokenTimeInFuture,
  };

  /// The refusals that mean the request moved on without this approver: it
  /// leaves their waiting list, and the lists and page are read again. Each
  /// kind's own "gone" (404) token counts too.
  static const Set<String> staleTokens = {
    tokenAlreadyDecided,
    LeaveErrorCode.tokenStepChanged,
  };
}
