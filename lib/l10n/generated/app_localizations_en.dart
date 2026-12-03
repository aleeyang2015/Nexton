// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'NEXTON';

  @override
  String get login => 'Login';

  @override
  String get loginSubtitle => 'Enter your credentials to sign in to NEXTON';

  @override
  String get email => 'Email';

  @override
  String get emailHint => 'example@gmail.com';

  @override
  String get password => 'Password';

  @override
  String get passwordHint => 'Enter your password';

  @override
  String get forgotPassword => 'Forgot password?';

  @override
  String get rememberMe => 'Remember my email';

  @override
  String get loginOrLoginWith => 'Or log in with';

  @override
  String loginFooter(Object version) {
    return 'NEXTON v$version • Human resource management system';
  }

  @override
  String get genericError => 'Something went wrong. Please try again.';

  @override
  String get changePassword => 'Change Password';

  @override
  String get changePasswordSecurityTitle => 'Keep your account secure';

  @override
  String get changePasswordForcedNotice =>
      'Please set a new password before continuing.';

  @override
  String get changePasswordVoluntaryNotice =>
      'Set a new password for your account.';

  @override
  String get currentPassword => 'Current Password';

  @override
  String get currentPasswordHint => 'Enter your current password';

  @override
  String get newPassword => 'New Password';

  @override
  String get newPasswordHint => 'At least 8 characters';

  @override
  String get confirmNewPassword => 'Confirm New Password';

  @override
  String get confirmNewPasswordHint => 'Re-enter your new password';

  @override
  String get savePassword => 'Save Password';

  @override
  String get logout => 'Sign Out';

  @override
  String get changePasswordSuccess => 'Password changed successfully';

  @override
  String get clockInOut => 'Clock In/Out';

  @override
  String get attendanceHistoryMenu => 'Attendance History';

  @override
  String get leaveMenu => 'Leave';

  @override
  String get leaveHistoryMenu => 'Leave History';

  @override
  String get delegateTaskMenu => 'Delegate Task';

  @override
  String get delegateTaskHistoryMenu => 'Delegation History';

  @override
  String get salaryHistoryMenu => 'Salary History';

  @override
  String get forgotClockInMenu => 'Forgot to Clock In';

  @override
  String get activities => 'Activities';

  @override
  String get documents => 'Documents';

  @override
  String get reports => 'Reports';

  @override
  String get departments => 'Departments';

  @override
  String get settings => 'Settings';

  @override
  String get notifications => 'Notifications';

  @override
  String get profile => 'Profile';

  @override
  String get notCheckedIn => 'Not checked in';

  @override
  String get checkedInStatus => 'Checked in';

  @override
  String clockInOpensAt(String time) {
    return 'Check-in opens $time';
  }

  @override
  String get timeIn => 'Time in';

  @override
  String get timeOut => 'Time out';

  @override
  String get currentTimeLabel => 'Current time';

  @override
  String get regularTimeBadge => 'REG - Regular Time';

  @override
  String get slideToClockIn => 'Slide to check in';

  @override
  String get clockMethodsLabel => 'Clock methods:';

  @override
  String get sessionClockInLabel => 'In';

  @override
  String get sessionClockOutLabel => 'Out';

  @override
  String get sessionAwaitingClockOut => '(waiting)';

  @override
  String get methodGps => 'GPS';

  @override
  String get methodWifi => 'WiFi';

  @override
  String get methodBiometric => 'Biometric';

  @override
  String get methodField => 'Field work';

  @override
  String get slideToClockOut => 'Slide to check out';

  @override
  String get clockingIn => 'Checking you in…';

  @override
  String get clockingOut => 'Checking you out…';

  @override
  String get clockInSuccess => 'Checked in successfully';

  @override
  String get clockOutSuccess => 'Checked out successfully';

  @override
  String clockInSuccessInSession(String session) {
    return 'Checked in for $session';
  }

  @override
  String clockOutSuccessInSession(String session) {
    return 'Checked out of $session';
  }

  @override
  String punchLateBy(int minutes) {
    return 'You are $minutes min late';
  }

  @override
  String get punchNotVerified =>
      'Recorded, but your location could not be verified';

  @override
  String punchNotVerifiedBecause(String reason) {
    return 'Recorded, but your location could not be verified: $reason';
  }

  @override
  String get punchPendingVerification =>
      'Recorded. The location check is still pending';

  @override
  String get rejectionOutsideGeofence => 'you are outside the allowed area';

  @override
  String get rejectionMissingCoordinates => 'no location was sent';

  @override
  String get rejectionUnknownWifi => 'this WiFi network is not recognised';

  @override
  String get rejectionMissingBssid => 'no WiFi network was sent';

  @override
  String get ruleMockLocationDetected =>
      'Fake GPS is on. Please turn it off and try again.';

  @override
  String get ruleEmployeeNotFound =>
      'Your account is not linked to an employee record. Please contact HR.';

  @override
  String get ruleNoShiftAssigned =>
      'No work shift has been assigned yet. Please contact HR.';

  @override
  String get ruleOutsideShiftHours => 'Check-in has closed for today.';

  @override
  String get ruleOvernightSessionDone =>
      'You have already completed the overnight shift.';

  @override
  String get ruleSessionAlreadyStarted =>
      'You have already checked in. Check out instead.';

  @override
  String get ruleSessionAlreadyCompleted =>
      'This session already has both a check-in and a check-out.';

  @override
  String get ruleSessionAlreadyCheckedOut =>
      'You have already checked out of this session.';

  @override
  String get ruleSessionNotStarted =>
      'You have not checked in for this session yet.';

  @override
  String get ruleAfterCheckoutWindow => 'The check-out window has closed.';

  @override
  String get ruleEarlyCheckoutRequiresReason =>
      'Checking out early needs a reason.';

  @override
  String get earlyCheckoutTitle => 'Reason for leaving early';

  @override
  String get earlyCheckoutPrompt =>
      'You are checking out early. Please tell us why.';

  @override
  String earlyCheckoutPromptBefore(String time) {
    return 'Checking out before $time needs a reason.';
  }

  @override
  String get earlyCheckoutHint => 'e.g. medical appointment';

  @override
  String get earlyCheckoutSubmit => 'Send';

  @override
  String get cancel => 'Cancel';

  @override
  String get ok => 'OK';

  @override
  String get retry => 'Retry';

  @override
  String get locationUnavailable =>
      'Your location is unavailable. Turn on GPS, allow location access, then try again.';

  @override
  String get locationServiceDisabled =>
      'Location Services are turned off. Turn them on, then try again.';

  @override
  String get locationPermissionDenied =>
      'NEXTON needs your location to check you in. Please allow location access and try again.';

  @override
  String get locationPermissionDeniedForever =>
      'Location access is blocked. Open Settings, allow location for NEXTON, then try again.';

  @override
  String get locationTimeout =>
      'Could not get a location fix. Move somewhere with a clearer view of the sky and try again.';

  @override
  String get mockLocationDetected =>
      'Fake GPS is on. Please turn it off and try again.';

  @override
  String get clockCooldownActive =>
      'Too many attempts. Please wait a moment before trying again.';

  @override
  String get attendanceLoadFailed => 'Could not load today\'s attendance.';

  @override
  String get noTimeYet => '--:--';

  @override
  String get navList => 'List';

  @override
  String get homeServicesTitle => 'Lists & Services';

  @override
  String menuItemCount(int count) {
    return '$count items';
  }

  @override
  String get navHome => 'Home';

  @override
  String get navProfile => 'Profile';

  @override
  String get comingSoon => 'Coming soon';

  @override
  String get workHours => 'Work Hours';

  @override
  String get lateArrivals => 'Late Arrivals';

  @override
  String get absences => 'Absences';

  @override
  String get personal => 'Personal';

  @override
  String get help => 'Help';

  @override
  String get profileStatusActive => 'Active';

  @override
  String get attendanceHistoryTitle => 'Attendance History';

  @override
  String get homeMonthStatsTitle => 'This Month\'s Work Stats';

  @override
  String get viewDetails => 'View details';

  @override
  String get daysPresent => 'Days present';

  @override
  String get daysLate => 'Days late';

  @override
  String get daysAbsent => 'Days absent';

  @override
  String get attendanceHistoryEmpty => 'No records this month';

  @override
  String get attendancePresentStatus => 'Present';

  @override
  String get attendanceLateStatus => 'Late';

  @override
  String attendanceLateByMinutes(int minutes) {
    return 'Late by $minutes min';
  }

  @override
  String get attendanceEarlyExitStatus => 'Left early';

  @override
  String attendanceEarlyExitByMinutes(int minutes) {
    return 'Left $minutes min early';
  }

  @override
  String get hoursUnit => 'h';

  @override
  String get shiftMorningLabel => 'Morning';

  @override
  String get shiftAfternoonLabel => 'Afternoon';

  @override
  String get salaryHistoryTitle => 'Salary';

  @override
  String get salaryFilterAll => 'All';

  @override
  String get salaryFilterPaid => 'Paid';

  @override
  String get salaryNetSalaryLabel => 'Net Salary';

  @override
  String get salaryPaidOnLabel => 'Paid on';

  @override
  String get salaryIncomeSection => 'Income';

  @override
  String get salaryDeductionsSection => 'Deductions';

  @override
  String get salaryBaseSalary => 'Base Salary';

  @override
  String get salarySocialSecurity => 'Social Security';

  @override
  String get salaryIncomeTax => 'Income Tax';

  @override
  String get salaryWorkingDaysLabel => 'Working Days';

  @override
  String get salaryOvertimeLabel => 'OT Hours';

  @override
  String get salaryUnpaidLeaveLabel => 'Unpaid leave (days)';

  @override
  String get salaryDownloadPdf => 'View payslip (PDF)';

  @override
  String get payslipDetailTitle => 'Payslip';

  @override
  String get salaryGrossLabel => 'Gross';

  @override
  String get salaryTotalDeductionsLabel => 'Deductions';

  @override
  String get salaryTaxableIncomeLabel => 'Taxable income';

  @override
  String get salaryUnitTimes => 'times';

  @override
  String get salaryUnitDays => 'days';

  @override
  String get salaryHistoryEmpty => 'No salary records';

  @override
  String get salaryHistoryLoadFailed => 'Unable to load salary records.';

  @override
  String get payslipDetailLoadFailed => 'Unable to load the payslip.';

  @override
  String get salaryPdfInvalid => 'The payslip PDF could not be read.';

  @override
  String get language => 'Language';

  @override
  String get lao => 'Lao';

  @override
  String get english => 'English';

  @override
  String get emailRequired => 'Please enter your email';

  @override
  String get emailInvalid => 'Invalid email format';

  @override
  String get passwordRequired => 'Please enter your password';

  @override
  String passwordTooShort(int min) {
    return 'Password must be at least $min characters';
  }

  @override
  String get currentPasswordRequired => 'Please enter your current password';

  @override
  String get newPasswordSameAsCurrent =>
      'New password must be different from the current password';

  @override
  String get confirmPasswordMismatch => 'Passwords do not match';

  @override
  String get networkError => 'Network error occurred. Please try again.';

  @override
  String get serverError =>
      'Something went wrong on our end. Please try again later.';

  @override
  String get requestTimeout => 'Request timed out. Please try again.';

  @override
  String get requestCancelled => 'Request was cancelled.';

  @override
  String get noInternetConnection => 'No internet connection.';

  @override
  String get invalidCredentials => 'Incorrect email or password.';

  @override
  String get userInactive =>
      'Your account is inactive. Please contact your administrator.';

  @override
  String get tooManyAttempts => 'Too many attempts. Please try again later.';

  @override
  String get currentPasswordIncorrect => 'Current password is incorrect.';

  @override
  String get resourceNotFound => 'The requested resource was not found.';

  @override
  String get sessionExpired => 'Your session has expired. Please log in again.';

  @override
  String get unauthorized => 'Unauthorized. Please log in again.';

  @override
  String get accessForbidden => 'Access forbidden. You don\'t have permission.';

  @override
  String get badRequest => 'Bad request. Please check your input.';

  @override
  String get pageNotFoundTitle => 'Page Not Found';

  @override
  String get pageNotFoundHeading => '404 - Page Not Found';

  @override
  String get pageNotFoundMessage =>
      'The page you are looking for does not exist.';

  @override
  String get goHome => 'Go Home';

  @override
  String errorDetailsLabel(String details) {
    return 'Error: $details';
  }

  @override
  String get timeOffHistoryTab => 'Leave History';

  @override
  String get timeOffRequestTab => 'Request Leave';

  @override
  String get leaveFilterAll => 'All';

  @override
  String get leaveCategorySick => 'Sick Leave';

  @override
  String get leaveCategoryPersonal => 'Personal Leave';

  @override
  String get leaveCategoryAnnual => 'Annual Leave';

  @override
  String get leaveCategoryRest => 'Rest Leave';

  @override
  String get leaveDateFrom => 'From date';

  @override
  String get leaveDateTo => 'To date';

  @override
  String get daysCountUnit => 'days';

  @override
  String get leaveStatusPending => 'In progress';

  @override
  String get leaveStatusApproved => 'Approved';

  @override
  String get leaveStatusRejected => 'Not approved';

  @override
  String get leaveStepSubmitted => 'Submitted';

  @override
  String get leaveStepManagerReview => 'Manager review';

  @override
  String get leaveStepManagerWaiting => 'Awaiting manager review';

  @override
  String get leaveStepHrApproval => 'HR approval';

  @override
  String get leaveReviewerCommentLabel => 'Comment';

  @override
  String get leaveHistoryLoadFailed => 'Could not load your leave history.';

  @override
  String get leaveHistoryEmpty => 'No leave requests found';

  @override
  String leaveDaysSuffix(String days) {
    return '$days days';
  }

  @override
  String leaveTotalDaysSuffix(int days) {
    return '$days days total';
  }

  @override
  String get leaveRequestCategoryLabel => 'Leave type';

  @override
  String get leaveRequestReasonLabel => 'Reason';

  @override
  String get leaveRequestReasonHint => 'Describe the reason for your leave';

  @override
  String get leaveRequestSubmit => 'Submit';

  @override
  String get leaveRequestSubmitSuccess => 'Leave request submitted';

  @override
  String get selectDate => 'Select date';

  @override
  String get leaveBalanceRemainingLabel => 'Leave days remaining';

  @override
  String leaveBalanceUsedLabel(String days) {
    return 'Used $days days';
  }

  @override
  String leaveYearLabel(int year) {
    return 'Year $year';
  }

  @override
  String get leaveSelectDatesLabel => 'Select leave dates';

  @override
  String get leaveDatesTotalPrefix => 'Total:';

  @override
  String get leaveNoDatesSelected => 'No dates selected yet';

  @override
  String get leaveReturnToWorkLabel => 'Return-to-work date';

  @override
  String get leaveSelectButtonLabel => 'Select';

  @override
  String get leaveAttachFileLabel => 'Attach file';

  @override
  String get leaveOptionalBadge => 'Optional';

  @override
  String get leaveChooseFileButton => 'Choose file';

  @override
  String get leaveAttachNoFiles => 'No file attached yet';

  @override
  String get leaveAttachUploading => 'Uploading…';

  @override
  String get leaveAttachUploaded => 'File uploaded';

  @override
  String get leaveAttachUploadFailed =>
      'Couldn\'t upload the file. Please try again.';

  @override
  String get leaveFileRemove => 'Remove file';

  @override
  String get leaveFileOpenFailed => 'This file can\'t be opened';

  @override
  String get fileLinkExpired =>
      'This link has expired. Close it and open it again.';

  @override
  String get fileLinkExpiredRefresh =>
      'This link has expired. Pull down on the list to refresh it.';

  @override
  String get timeOffApprovalsTab => 'Team Approvals';

  @override
  String leaveApprovalsPendingHeader(String count) {
    return 'Needs your approval ($count)';
  }

  @override
  String get leaveApprovalsHistoryHeader => 'Approval history';

  @override
  String get leaveApprovalNewBadge => 'New';

  @override
  String get leaveApprovalApproveAction => 'Approve';

  @override
  String get leaveApprovalFinalAction => 'Final approval';

  @override
  String get leaveApprovalClearedNotice => 'Approved by the department head';

  @override
  String get leaveApprovalRejectAction => 'Reject';

  @override
  String get leaveApprovalsLoadFailed => 'Could not load the approval data.';

  @override
  String get leaveApprovalsPendingEmpty => 'Nothing needs your approval';

  @override
  String get leaveApprovalsHistoryEmpty => 'No approval history yet';

  @override
  String get leaveApprovalDecideFailed =>
      'That didn\'t go through. Please try again.';

  @override
  String get leaveTypeLoadFailed => 'Couldn\'t load leave types.';

  @override
  String get leaveStatusCancelled => 'Cancelled';

  @override
  String get leaveStepDeptHead => 'Manager';

  @override
  String get leaveStepHr => 'HR';

  @override
  String get leaveDurationLabel => 'Day part';

  @override
  String get leaveDurationFullDay => 'Full day';

  @override
  String get leaveDurationFirstHalf => 'Morning';

  @override
  String get leaveDurationSecondHalf => 'Afternoon';

  @override
  String get leaveHalfDayLabel => 'Half day (0.5)';

  @override
  String get leaveRequiredBadge => 'Required';

  @override
  String get leaveRequiresAttachmentBlocked =>
      'This type needs a file; attach one before sending';

  @override
  String get leaveInsufficientBalanceHint =>
      'Not enough leave balance for the days selected.';

  @override
  String get leaveReturnDateHint =>
      'The return-to-work date must be after your last leave day.';

  @override
  String leaveMaxDaysHint(String days) {
    return 'This leave type allows at most $days days per request.';
  }

  @override
  String get leaveEditAction => 'Edit request';

  @override
  String get leaveCancelAction => 'Cancel request';

  @override
  String get leaveCancelConfirm =>
      'Cancel this leave request? The reserved days go back to your balance.';

  @override
  String get leaveRequestUpdated => 'Leave request updated';

  @override
  String get leaveRequestCancelled => 'Leave request cancelled';

  @override
  String get leaveRequestCancelFailed => 'Couldn\'t cancel the request.';

  @override
  String get leaveRejectReasonTitle => 'Reason for rejection';

  @override
  String get leaveRejectReasonHint => 'Let the employee know why';

  @override
  String get leaveRejectReasonSubmit => 'Reject';

  @override
  String get leaveStepRefreshed =>
      'Someone else just acted on this request — please review it again.';

  @override
  String get leaveDetailTitle => 'Leave details';

  @override
  String get leaveApprovalChainLabel => 'Approval progress';

  @override
  String get leaveApproverNoteLabel => 'Note';

  @override
  String get leaveAttachmentsLabel => 'Attachments';

  @override
  String get leavePendingRequestExists =>
      'You already have a leave request awaiting approval. Wait for it to be resolved first.';

  @override
  String get leaveOverlapping =>
      'Those dates overlap with another leave request.';

  @override
  String get leaveInsufficientBalance =>
      'You don\'t have enough leave balance for those dates.';

  @override
  String get leaveStepChanged =>
      'This request was just updated — please review it again.';

  @override
  String get leaveNotApprover => 'You can\'t approve this step.';

  @override
  String get leaveInvalidStatus => 'This request can no longer be changed.';

  @override
  String get leaveEmployeeNotFound =>
      'Your account isn\'t linked to an employee record.';

  @override
  String get leaveTypePickerTitle => 'Select leave type';

  @override
  String get leaveTypeSearchHint => 'Search';

  @override
  String get leaveTypeSearchEmpty => 'No matching leave types';

  @override
  String get timeCorrectionTitle => 'Time Correction';

  @override
  String get timeCorrectionNoticeTitle => 'System notice';

  @override
  String get timeCorrectionNoticeBody =>
      'Your request will be sent to your manager for approval.';

  @override
  String get timeCorrectionDateLabel => 'Date to correct';

  @override
  String get timeCorrectionTypeLabel => 'Correction type';

  @override
  String get timeCorrectionTypeForgotIn => 'Missed clock-in';

  @override
  String get timeCorrectionTypeForgotOut => 'Missed clock-out';

  @override
  String get timeCorrectionTypeBoth => 'Both (in & out)';

  @override
  String get timeCorrectionTypeWrongTime => 'Wrong time';

  @override
  String get timeCorrectionShiftLabel => 'Related shift';

  @override
  String get timeCorrectionClockInLabel => 'Corrected clock-in';

  @override
  String get timeCorrectionClockOutLabel => 'Corrected clock-out';

  @override
  String get timeCorrectionMorning => 'morning';

  @override
  String get timeCorrectionAfternoon => 'afternoon';

  @override
  String get timeCorrectionEvening => 'evening';

  @override
  String get timeCorrectionInvalidTimes => 'Clock-out must be after clock-in.';

  @override
  String get timeCorrectionReasonLabel => 'Reason / details';

  @override
  String get timeCorrectionReasonHint => 'Describe what happened';

  @override
  String get timeCorrectionAttachmentLabel => 'File or photo';

  @override
  String get timeCorrectionUploadTitle =>
      'Tap to upload or take a photo of your evidence';

  @override
  String get timeCorrectionUploadHint =>
      'Request form photos or evidence: JPG, PNG, PDF\n(max 5MB)';

  @override
  String get timeCorrectionTakePhoto => 'Take photo';

  @override
  String get timeCorrectionChooseFile => 'Choose file';

  @override
  String get timeCorrectionFileTooLarge => 'The file is larger than 5MB.';

  @override
  String get timeCorrectionSubmit => 'Submit correction';

  @override
  String get timeCorrectionNoShift => 'No shift is assigned to you yet.';

  @override
  String get timeCorrectionPickSegment => 'Select a shift segment';

  @override
  String get timeCorrectionDateInFuture => 'The date can\'t be in the future.';

  @override
  String timeCorrectionDateTooOld(int days) {
    return 'You can only correct the last $days days.';
  }

  @override
  String get timeCorrectionShiftRequired =>
      'No shift is assigned to you, so a correction can\'t be filed.';

  @override
  String get timeCorrectionTimeRequired => 'Please pick the corrected time.';

  @override
  String get timeCorrectionReasonRequired => 'Please enter a reason.';

  @override
  String timeCorrectionReasonTooLong(int max) {
    return 'The reason can be at most $max characters.';
  }

  @override
  String get timeCorrectionSubmitSuccess => 'Correction request submitted';

  @override
  String get cameraUnavailable => 'No camera was found on this device.';

  @override
  String get cameraPermissionDenied =>
      'Allow camera access in Settings to take a photo.';

  @override
  String get cameraCaptureFailed =>
      'Couldn\'t take the photo. Please try again.';

  @override
  String get cameraRetake => 'Retake';

  @override
  String get cameraUsePhoto => 'Use photo';

  @override
  String get timeCorrectionHistoryMenu => 'Time Correction History';

  @override
  String get timeCorrectionHistoryTitle => 'Time Correction History';

  @override
  String get timeCorrectionSummaryTotal => 'Total';

  @override
  String get timeCorrectionSummaryTotalUnit => 'items';

  @override
  String get timeCorrectionSummaryPending => 'Awaiting review';

  @override
  String get timeCorrectionSummaryPendingUnit => 'pending';

  @override
  String get timeCorrectionSummaryApproved => 'Approved';

  @override
  String get timeCorrectionSummaryApprovedUnit => 'done';

  @override
  String timeCorrectionFilterAll(int count) {
    return 'All ($count)';
  }

  @override
  String timeCorrectionFilterPending(int count) {
    return 'Pending ($count)';
  }

  @override
  String timeCorrectionFilterApproved(int count) {
    return 'Approved ($count)';
  }

  @override
  String timeCorrectionFilterRejected(int count) {
    return 'Rejected ($count)';
  }

  @override
  String get timeCorrectionStatusPending => 'Awaiting approval';

  @override
  String get timeCorrectionStatusApproved => 'Approved';

  @override
  String get timeCorrectionStatusRejected => 'Rejected';

  @override
  String timeCorrectionClockInAt(String time) {
    return 'In $time';
  }

  @override
  String timeCorrectionClockOutAt(String time) {
    return 'Out $time';
  }

  @override
  String get timeCorrectionHistoryEmpty => 'No correction requests';

  @override
  String get timeCorrectionNewRequestTitle => 'New request';

  @override
  String get timeCorrectionNewRequestSubtitle =>
      'Request a clock-in/out time correction';

  @override
  String get timeCorrectionHistoryLoadFailed =>
      'Could not load your correction requests.';

  @override
  String get timeCorrectionStatusCancelled => 'Cancelled';

  @override
  String get timeCorrectionDetailTitle => 'Request Details';

  @override
  String get timeCorrectionDetailLoadFailed => 'Could not load this request.';

  @override
  String timeCorrectionSubmittedOn(String date) {
    return 'Submitted: $date';
  }

  @override
  String get timeCorrectionRequestDateLabel => 'Request date';

  @override
  String get timeCorrectionDetailsSection => 'Correction details';

  @override
  String get timeCorrectionRequestedIn => 'Clock in (Requested)';

  @override
  String get timeCorrectionRequestedOut => 'Clock out (Requested)';

  @override
  String timeCorrectionNormalTime(String time) {
    return 'Normal: $time';
  }

  @override
  String get timeCorrectionTotalHours => 'Total corrected hours:';

  @override
  String timeCorrectionHoursValue(String hours) {
    return '$hours h';
  }

  @override
  String get timeCorrectionShiftGroup => 'Shift group (SHIFT)';

  @override
  String get timeCorrectionOtEligible => 'OT Eligible';

  @override
  String timeCorrectionShiftBreak(String hours, int minutes) {
    return '$hours ($minutes min break)';
  }

  @override
  String timeCorrectionShiftType(String type) {
    return 'Type: $type';
  }

  @override
  String get timeCorrectionReasonSection => 'Reason';

  @override
  String get timeCorrectionAttachmentsSection => 'Attachments';

  @override
  String timeCorrectionFileCount(int count) {
    return '$count file(s)';
  }

  @override
  String get timeCorrectionEvidencePhoto => 'Evidence photo';

  @override
  String get timeCorrectionEvidenceDocument => 'Evidence document';

  @override
  String get timeCorrectionWorkflowSection => 'Approval Workflow';

  @override
  String timeCorrectionStepOf(int current, int total) {
    return 'Step $current of $total';
  }

  @override
  String get timeCorrectionRoleDeptHead => 'Department Head';

  @override
  String get timeCorrectionRoleHr => 'Human Resources (HR)';

  @override
  String get timeCorrectionRoleOther => 'Approver';

  @override
  String get timeCorrectionStepReviewing => 'Reviewing';

  @override
  String timeCorrectionStepWaitingFor(int step) {
    return 'Waiting for step $step';
  }

  @override
  String get timeCorrectionStepApproved => 'Approved';

  @override
  String get timeCorrectionStepRejected => 'Rejected';

  @override
  String get timeCorrectionApproverUnassigned => 'To be assigned';

  @override
  String timeCorrectionSentAt(String time) {
    return 'Sent: $time';
  }

  @override
  String timeCorrectionActedAt(String time) {
    return 'Decided: $time';
  }

  @override
  String get timeCorrectionCancelAction => 'Cancel Request';

  @override
  String get timeCorrectionCancelConfirm =>
      'Cancel this time correction request?';

  @override
  String get timeCorrectionCancelled => 'Request cancelled';

  @override
  String get timeCorrectionCancelFailed => 'Couldn\'t cancel the request.';

  @override
  String get timeCorrectionContactNote =>
      'Questions? Contact your department head or HR directly.';

  @override
  String get timeCorrectionAttachmentSaved => 'File saved';

  @override
  String get timeCorrectionAttachmentSaveFailed =>
      'Couldn\'t download the file.';

  @override
  String get timeCorrectionApprovalsMenu => 'Approve Time Corrections';

  @override
  String get timeCorrectionApprovalStatusPending => 'Awaiting review';

  @override
  String timeCorrectionApprovalDepartment(String name) {
    return 'Department: $name';
  }

  @override
  String timeCorrectionApprovalShift(String name, String hours) {
    return 'Shift $name ($hours)';
  }

  @override
  String get timeCorrectionApprovalTypeMissingIn => 'Missing In';

  @override
  String get timeCorrectionApprovalTypeMissingOut => 'Missing Out';

  @override
  String get timeCorrectionApprovalTypeBoth => 'Both in & out';

  @override
  String get timeCorrectionApprovalTypeWrongTime => 'Wrong time';

  @override
  String get timeCorrectionApprovalClockIn => 'Clock in (In)';

  @override
  String get timeCorrectionApprovalClockOut => 'Clock out (Out)';

  @override
  String get timeCorrectionApprovalNewIn => 'Requested in (New In)';

  @override
  String get timeCorrectionApprovalNewOut => 'Requested out (New Out)';

  @override
  String get timeCorrectionApprovalReason => 'Reason:';

  @override
  String get timeCorrectionApprovalNoAttachment => 'No attachment';

  @override
  String get timeCorrectionApprovalAttachmentSubtitle => 'Attached evidence';

  @override
  String get timeCorrectionApprovalViewImage => 'View';

  @override
  String get timeCorrectionApprovalApprove => 'Approve';

  @override
  String get timeCorrectionApprovalReject => 'Reject';

  @override
  String get timeCorrectionApprovalsLoadFailed =>
      'Couldn\'t load the correction requests.';

  @override
  String get approvalsMenu => 'Approvals';

  @override
  String get apprApproveConfirmTitle => 'Approve this request?';

  @override
  String get apprApproveNoteHint => 'Note (optional)';

  @override
  String get apprApproveLastStepHint =>
      'This is the last step: the days come off the balance now.';

  @override
  String get apprApprovedToast => 'Approved';

  @override
  String get apprRejectedToast => 'Rejected';

  @override
  String get apprRequestNotFound => 'This request is not available';

  @override
  String get apprSectionTeam => 'My team';

  @override
  String get apprTeamLeave => 'Leave';

  @override
  String get apprTeamCorrections => 'Forgot to scan';

  @override
  String get apprTeamEmpty => 'No requests from your team';

  @override
  String get apprReasonRequired => 'Write a reason';

  @override
  String get otApprovedToast => 'OT approved';

  @override
  String get otRejectedToast => 'OT rejected';

  @override
  String get otCancelApprovedAction => 'Cancel this OT';

  @override
  String get otCancelApprovedConfirm =>
      'Cancel this approved OT? The employee is told.';

  @override
  String get apprSectionOt => 'OT';

  @override
  String get apprOtWaitingEmpty => 'No OT is waiting for you';

  @override
  String apprWaitingHours(int hours) {
    return 'Waiting $hours h';
  }

  @override
  String get apprAlreadyDecided => 'Someone already decided this request';

  @override
  String get apprCannotDecideOwn => 'You can\'t decide your own request';

  @override
  String get apprAnotherApprover => 'Another approver must decide this step';

  @override
  String get apprApproveCheckinFirst => 'Approve this person\'s check-in first';

  @override
  String get apprCheckinNotApproved =>
      'The check-in was rejected or cancelled; this can only be rejected';

  @override
  String get apprEmployeeLabel => 'Employee';

  @override
  String get uploadTakePhoto => 'Take a photo';

  @override
  String get uploadPickPhoto => 'Choose from photos';

  @override
  String get uploadPickFile => 'Choose a file';

  @override
  String get uploadInProgress => 'Uploading…';

  @override
  String get uploadFileTooLarge => 'The file is over 5 MB';

  @override
  String get uploadInvalidFile => 'Could not read the file; choose it again';

  @override
  String get uploadStorageUnavailable =>
      'File upload is not available; contact HR';

  @override
  String get uploadPermissionDenied =>
      'Allow the App to use the camera or photos in the phone\'s settings';

  @override
  String get approvalsLeaveTab => 'Leave';

  @override
  String get approvalsTimeCorrectionTab => 'Forgot to scan';

  @override
  String get offsiteTitle => 'Off-site Clock-in';

  @override
  String get offsiteNoticeTitle => 'Clocking in outside the work area';

  @override
  String get offsiteNoticeBody =>
      'Your position is outside every work area. Attach a photo and a reason: if you are cleared for off-site work your punch is recorded at once, otherwise HR reviews the request first.';

  @override
  String get offsiteMethodLabel => 'Clock-in type';

  @override
  String get offsiteMethodCheckIn => 'Clock in';

  @override
  String get offsiteMethodCheckOut => 'Clock out';

  @override
  String get offsiteLocationLabel => 'Your position';

  @override
  String get offsiteLocating => 'Reading your position…';

  @override
  String offsiteAccuracy(int metres) {
    return 'Accurate to about $metres m';
  }

  @override
  String get offsiteReasonLabel => 'Reason';

  @override
  String get offsiteReasonHint =>
      'Why are you clocking in from outside the work area?';

  @override
  String get offsiteReasonRequired => 'Please enter a reason.';

  @override
  String offsiteReasonTooLong(int max) {
    return 'The reason can be at most $max characters.';
  }

  @override
  String get offsitePhotoLabel => 'Photo';

  @override
  String get offsitePhotoTitle => 'Tap to take a photo of where you are';

  @override
  String get offsitePhotoHint =>
      'A photo is required: JPG, PNG, HEIC or WEBP\n(max 5MB)';

  @override
  String get offsitePhotoRequired => 'Please attach a photo.';

  @override
  String get offsiteSubmit => 'Send request';

  @override
  String get offsiteSubmitApproved => 'Off-site clock-in recorded';

  @override
  String get offsiteSubmitPending => 'Request sent — waiting for approval';

  @override
  String get ruleOutsideWorkArea =>
      'You are outside every work area, so this punch was not accepted.';

  @override
  String get ruleOffsiteRequestExists =>
      'You already have an off-site request for this session. Please wait for the decision.';

  @override
  String get ruleTooEarlyCheckin => 'It isn\'t time to clock in yet.';

  @override
  String ruleTooEarlyCheckinAt(String time) {
    return 'It isn\'t time to clock in yet — clock-in opens at $time.';
  }

  @override
  String get approvalsOffsiteTab => 'Off-site scans';

  @override
  String get offsiteHistoryEmpty => 'No off-site clock-in requests';

  @override
  String get attMyRequestsMenu => 'My requests';

  @override
  String get attMyRequestsTitle => 'My requests';

  @override
  String get attOffsiteTab => 'Off-site scans';

  @override
  String get attView => 'View';

  @override
  String get attCorrectionTab => 'Forgot to scan';

  @override
  String get attCorrectionResult => 'After the correction';

  @override
  String get attCorrectionRequested => 'Requested time';

  @override
  String get attOffsiteDetailTitle => 'Off-site scan request';

  @override
  String get attCheckinPendingApproval =>
      'Your check-in is still waiting for approval';

  @override
  String get offsiteHistoryLoadFailed =>
      'Could not load your off-site clock-in requests.';

  @override
  String get offsiteOfferTitle => 'Outside the work area';

  @override
  String get offsiteOfferClockIn =>
      'You are outside every work area, so this clock-in was recorded but not accepted. Do you want to request an off-site clock-in from here?';

  @override
  String get offsiteOfferClockOut =>
      'You are outside every work area, so this clock-out was recorded but not accepted. Do you want to request an off-site clock-out from here?';

  @override
  String get offsiteOfferRefusedClockIn =>
      'You are outside every work area, so this clock-in was not accepted and nothing was recorded. Do you want to request an off-site clock-in from here?';

  @override
  String get offsiteOfferRefusedClockOut =>
      'You are outside every work area, so this clock-out was not accepted and nothing was recorded. Do you want to request an off-site clock-out from here?';

  @override
  String get offsiteOfferConfirm => 'Request off-site clock-in';

  @override
  String get offsiteCancelAction => 'Cancel request';

  @override
  String get offsiteCancelConfirm =>
      'Withdraw this off-site clock-in request? You will have to file the clock-in again.';

  @override
  String get offsiteCancelled => 'Request withdrawn';

  @override
  String get offsiteCannotCancel =>
      'This request can no longer be withdrawn — it has already been decided.';

  @override
  String get offsiteApprovalScannedAt => 'Clocked in at';

  @override
  String get offsiteApprovalPosition => 'Position';

  @override
  String get offsiteApprovalNoFix => 'No position';

  @override
  String get offsiteApprovalNoScanDate => 'No clock-in date';

  @override
  String get offsiteApprovalsLoadFailed =>
      'Couldn\'t load the off-site clock-in requests.';

  @override
  String get offsiteApprovalsEmpty => 'No off-site clock-in requests';

  @override
  String get offsiteTooEarlyCheckin =>
      'Approved, but it isn\'t time to clock in yet — the punch was not recorded.';

  @override
  String get errorWrongServer =>
      'This App is connected to the wrong address. Please update the App.';

  @override
  String get errorTenantNotFound => 'This company was not found.';

  @override
  String get errorTenantInactive =>
      'Your company\'s account is switched off. Please contact HR.';

  @override
  String get errorTenantUnavailable =>
      'Your company\'s system is not ready. Please try again in a few minutes.';

  @override
  String get errorTenantMismatch =>
      'This login belongs to another company. Please sign out and sign in again.';

  @override
  String get errorModuleNotActive => 'Your company has not turned this on.';

  @override
  String get errorRateLimited =>
      'Too many requests. Please wait a minute and try again.';

  @override
  String get passwordChangedSignInAgain =>
      'Password changed. Please sign in with your new password.';

  @override
  String tooManyAttemptsWait(int minutes) {
    return 'Too many attempts. You can try again in $minutes min.';
  }

  @override
  String ruleClockOutBeforeClockInAt(String time) {
    return 'You clocked in at $time. You can\'t clock out before that.';
  }

  @override
  String get ruleClockOutBeforeClockIn =>
      'You can\'t clock out before your clock-in time.';

  @override
  String get ruleOtChanged => 'Your OT just changed. Please try again.';

  @override
  String ruleAfterCheckoutWindowAt(String time) {
    return 'The clock-out window has closed (it was open until $time).';
  }

  @override
  String ruleOutsideShiftHoursAt(String time) {
    return 'Check-in has closed for today (the last shift ended at $time).';
  }

  @override
  String get attendanceAbsentStatus => 'Absent';

  @override
  String get attendanceIncompleteStatus => 'Incomplete';

  @override
  String get attendanceHalfDayStatus => 'Half day';

  @override
  String get leaveDays => 'Leave Days';

  @override
  String attWorkingDaysBase(int days) {
    return 'Out of $days working days';
  }

  @override
  String get attOvertimeTileLabel => 'OT Hours';

  @override
  String attOvertimeHoursLine(String hours) {
    return 'OT $hours h';
  }

  @override
  String get attSummaryLoadFailed => 'Could not load attendance.';

  @override
  String get profileLoadFailed => 'Could not load your profile.';

  @override
  String get leaveModeRange => 'Date range';

  @override
  String get leaveModeSeparateDays => 'Separate days';

  @override
  String get leaveRangeSkipsDaysOff => 'Company days off are not counted.';

  @override
  String get leaveRangeCountByServer =>
      'The server counts the days when you send.';

  @override
  String get leaveDayOffLegend => 'Company day off';

  @override
  String get leaveAllDaysOff => 'Every day you picked is a day off.';

  @override
  String leaveDayOffPicked(String date) {
    return '$date is a company day off. Remove it to send.';
  }

  @override
  String get leaveDaysOffLoadFailed =>
      'Could not load the company\'s days off.';

  @override
  String get leaveRangeSkipsHolidays =>
      'Company days off and public holidays are not counted.';

  @override
  String get leaveHolidayLegend => 'Public holiday';

  @override
  String leaveHolidayPicked(String date) {
    return '$date is a public holiday. Remove it to send.';
  }

  @override
  String get leaveHolidaysLoadFailed => 'Could not load the public holidays.';

  @override
  String get leavePickRangeStart => 'Pick the first day';

  @override
  String get leavePickRangeEnd => 'Pick the last day';

  @override
  String get leaveChanged =>
      'This leave just changed. It has been reloaded; please check and try again.';

  @override
  String get leaveApprovalInsufficientBalance =>
      'This employee does not have enough days left for this leave. HR must add days, or the request has to be rejected.';

  @override
  String get leaveApprovalNoLongerWaiting =>
      'This request is no longer waiting (someone decided it, or it was cancelled).';

  @override
  String get leaveRequestGone =>
      'This request no longer exists, or you cannot view it.';

  @override
  String get leaveRequestPendingBanner =>
      'You have a leave request waiting for approval. You can send a new one once it is decided.';

  @override
  String get leaveViewRequest => 'View request';

  @override
  String get leaveCancelApprovedConfirm =>
      'This leave is approved. Cancel it and return the days to your balance?';

  @override
  String get leaveRuleTypeInactive =>
      'This leave type has been switched off. Please choose another.';

  @override
  String get leaveRuleTypeNotFound =>
      'This leave type no longer exists. Please choose another.';

  @override
  String get leaveRuleGenderNotAllowed =>
      'This leave type is not available for your gender.';

  @override
  String get leaveRuleGenderNotSet =>
      'Your staff record has no gender set. Please ask HR to set it.';

  @override
  String get leaveRuleNotYetAvailable =>
      'You cannot use this leave type yet. Please ask HR.';

  @override
  String leaveRuleNotYetAvailableFrom(String date) {
    return 'This leave type can be used for leave days from $date onwards.';
  }

  @override
  String get leaveRuleHalfDayNotAllowed =>
      'This leave type cannot be taken as a half day.';

  @override
  String get leaveRuleNoticeTooShort =>
      'This leave type must be requested further ahead.';

  @override
  String leaveRuleNoticeTooShortBy(String days, String date) {
    return 'This leave type needs $days day(s) of notice. The earliest first day is $date.';
  }

  @override
  String get leaveRuleTooLong =>
      'This is more days in a row than this leave type allows. Days off in between count too.';

  @override
  String leaveRuleTooLongBy(String max) {
    return 'This leave type allows at most $max day(s) in a row. Days off in between count too.';
  }

  @override
  String get leaveRuleSpanTooLong =>
      'The first and last day of one request can be at most 1 year apart.';

  @override
  String get leaveStartedContactHr =>
      'This leave has started, so it cannot be cancelled in the App. To change it, contact HR.';

  @override
  String get listLoadMoreFailed => 'Could not load more.';

  @override
  String get leaveOwnRequestNoActions =>
      'This is your own request. Someone else must decide it.';

  @override
  String get leaveDecidedByMeApproved => 'I approved';

  @override
  String get leaveDecidedByMeRejected => 'I rejected';

  @override
  String leaveWaitingForStep(String role) {
    return 'Waiting for $role';
  }

  @override
  String get salaryStatusApproved => 'Approved';

  @override
  String get salaryPaymentFailed => 'Payment failed';

  @override
  String get salaryPaymentFailedContactHr =>
      'The payment failed. Please contact HR.';

  @override
  String get payslipLineOvertime => 'Overtime (OT)';

  @override
  String get payslipLineLate => 'Late arrival';

  @override
  String get payslipLineAbsentLate => 'Late past the limit (counted as a day)';

  @override
  String get payslipLineEarlyOut => 'Left early';

  @override
  String get payslipLineMissedPart => 'Missed part of a shift';

  @override
  String get payslipLineAbsence => 'Absence';

  @override
  String get payslipLineUnpaidLeave => 'Unpaid leave';

  @override
  String get payslipLineAttendanceSettlement =>
      'Attendance settlement (earlier days)';

  @override
  String get payslipLineLoan => 'Loan repayment';

  @override
  String payslipCaptionHoursMinutes(String h, String m) {
    return '$h h $m min';
  }

  @override
  String payslipCaptionMinutes(String m) {
    return '$m min';
  }

  @override
  String payslipCaptionTimes(String n) {
    return '$n times';
  }

  @override
  String payslipCaptionDays(String n) {
    return '$n days';
  }

  @override
  String payslipCaptionHours(String n) {
    return '$n hours';
  }

  @override
  String get payslipSectionAttendance => 'Deductions — attendance';

  @override
  String get payslipSectionStatutory => 'Deductions — by law';

  @override
  String get payslipSectionOther => 'Other deductions';

  @override
  String get payslipNotAvailable => 'This payslip is not available';

  @override
  String get back => 'Back';

  @override
  String get payslipOtDetailsTitle => 'OT details';

  @override
  String get payslipOtNotPaidNote =>
      'Not paid as OT: the time was inside your shift, or not clocked';

  @override
  String payslipOtKipPerHour(String amount) {
    return '$amount kip/h';
  }

  @override
  String get payslipOtTotal => 'Total';

  @override
  String get payslipPdfTitle => 'Payslip (PDF)';

  @override
  String get payslipPdfLoading => 'Making the PDF…';

  @override
  String get payslipPdfMakeFailed => 'Could not make the PDF. Please try again';

  @override
  String get payslipPdfShare => 'Share';

  @override
  String get payslipPdfShareFailed => 'Could not share the PDF';

  @override
  String get otDisabled => 'Your company has not turned on OT.';

  @override
  String get otNotEligible => 'You may not ask for OT yet. Please contact HR.';

  @override
  String get otTooFarBack =>
      'This date is further back than your company allows.';

  @override
  String get otOverlap => 'This time overlaps another OT of yours.';

  @override
  String get otOverlapsShift =>
      'This time overlaps your shift. OT must be outside your shift.';

  @override
  String get otEmployeeLeft =>
      'OT cannot be asked for this date. Please contact HR.';

  @override
  String get otAlreadyDecided =>
      'This request is already decided and cannot change. Ask your approver or HR.';

  @override
  String get otAnnounced =>
      'This OT is from an HR post; its time cannot change. Cancel it if you cannot come.';

  @override
  String get otFull => 'All places are taken.';

  @override
  String get otJoinClosed => 'Joining is closed.';

  @override
  String get otStepChanged => 'This request just changed — please check again.';

  @override
  String get otStarted => 'This OT has started. Only HR can cancel it.';

  @override
  String get otAlreadyPaid =>
      'An approved payroll already pays this OT; it cannot be cancelled.';

  @override
  String get otPaidByHand =>
      'HR marked this OT as paid in cash. Please ask HR.';

  @override
  String get otCancelForbidden => 'A waiting request: reject it instead.';

  @override
  String get otMenu => 'OT';

  @override
  String get otListEmpty => 'No OT requests yet';

  @override
  String get otListLoadFailed => 'Could not load OT';

  @override
  String get otAllMonths => 'All months';

  @override
  String get otNextDay => '(next day)';

  @override
  String get otFromPost => 'From an HR post';

  @override
  String get otDidNotCome => 'Did not come';

  @override
  String get otPickMonth => 'Choose a month';

  @override
  String otWaitingFor(String role) {
    return 'Waiting for: $role';
  }

  @override
  String get otPiecesSetOnApproval => 'HR sets the time and pay when approving';

  @override
  String get otAgreementNoteLabel => 'Note from HR';

  @override
  String get otNoteDidNotCome => 'Did not come: no time clocked in the OT';

  @override
  String get otNotePaidByHand =>
      'HR paid this in cash — it is not on a payslip';

  @override
  String get otNoteHrOnly => 'This is a leave day: HR decides';

  @override
  String get otNoteFromPost => 'From an HR post';

  @override
  String get otPaidOnPayslip => 'Paid hours and money are on your payslip';

  @override
  String get otRequestGone => 'This OT request is not available';

  @override
  String get otAsk => 'Ask for OT';

  @override
  String get otDateLabel => 'Date';

  @override
  String get otStartLabel => 'Start';

  @override
  String get otEndLabel => 'End';

  @override
  String get otReasonOptional => 'Reason (optional)';

  @override
  String get otPastDateWarning =>
      'This date has passed. Time worked before the OT was approved may pay little or nothing, because it could not be clocked as OT.';

  @override
  String get otEndEqualsStart => 'End must not equal the start';

  @override
  String get otAskSent => 'OT request sent';

  @override
  String get otClockHintsTitle => 'How to clock OT';

  @override
  String get otClockHintAfterShift =>
      'OT right after your shift: do not clock out when the shift ends. Clock out once, when the OT ends.';

  @override
  String get otClockHintWindow =>
      'OT with a gap, on a day off or on leave: clock in from 30 minutes before the start; clock out by 60 minutes after the end.';

  @override
  String get otClockHintTwoOts =>
      'Two OTs less than 60 minutes apart: clock in once; the last clock-out closes both.';

  @override
  String get otClockHintThisApp =>
      'Clock OT with this App, not the door scanner. A forgotten OT clock-out pays nothing.';

  @override
  String get otEditAction => 'Edit';

  @override
  String get otCancelAction => 'Cancel';

  @override
  String get otAskApproverToChange =>
      'Need a change or to cancel? Ask your approver or HR.';

  @override
  String get otEditRestartsApproval =>
      'When you save, the approval starts again from the first step.';

  @override
  String get otSaved => 'Saved';

  @override
  String get otSaveAction => 'Save';

  @override
  String get otCancelConfirm => 'Cancel this OT request?';

  @override
  String get otCancelledToast => 'OT request cancelled';

  @override
  String get otApprovedCancelledToast => 'OT cancelled';

  @override
  String get otPostsTitle => 'OT posts';

  @override
  String otPostPlacesLeft(int n) {
    return '$n places left';
  }

  @override
  String get otPostNoLimit => 'No limit';

  @override
  String otPostCloses(String time) {
    return 'Closes $time';
  }

  @override
  String get otPostJoin => 'Join';

  @override
  String get otPostJoinConfirm => 'Ask to join this OT?';

  @override
  String get otPostWaitingHr => 'Waiting for HR';

  @override
  String get otPostAccepted => 'Accepted';

  @override
  String get otPostFull => 'Full';

  @override
  String get otPostCannotJoin => 'Cannot join now';

  @override
  String get otPostJoinSent => 'Join asked, waiting for HR';

  @override
  String get otPostGone => 'This post is gone or is not for your department.';

  @override
  String get otPostsEmpty => 'No OT posts for your department';

  @override
  String attOffsiteCheckinWaiting(String time) {
    return 'Check-in outside the area at $time: waiting for approval';
  }

  @override
  String get attOffsiteBothWaiting =>
      'Check-in and check-out outside the area: waiting for approval';

  @override
  String get attCorrectionDuplicate =>
      'You already asked for this day and shift part';

  @override
  String attCorrectionTooEarly(String time) {
    return 'Clock-in for that shift opens at $time';
  }

  @override
  String attCorrectionOutOfRange(String earliest, String latest) {
    return 'Pick a date from $earliest to $latest';
  }

  @override
  String get attCorrectionInvalid =>
      'Please check the date, times and shift part again';

  @override
  String attCorrectionOutsideWindow(String from, String to) {
    return 'The time is outside the shift part ($from–$to)';
  }

  @override
  String attCorrectionWindowHint(String from, String to) {
    return 'Accepted times: $from–$to';
  }

  @override
  String attOtClockOutBy(String time) {
    return 'Clock out by $time';
  }

  @override
  String get notificationsEmpty => 'No notifications yet';

  @override
  String get notificationsLoadFailed => 'Could not load notifications.';

  @override
  String get updateRequiredTitle => 'Update needed';

  @override
  String get updateRequiredBody =>
      'This version is too old. Please update NEXTON to keep using it.';

  @override
  String get updateRequiredButton => 'Update';

  @override
  String get updateFromAppStore => 'Please update from the App Store.';

  @override
  String get maintenanceTitle => 'Under maintenance';

  @override
  String get maintenanceDefaultBody =>
      'NEXTON is being upgraded. Please try again later.';

  @override
  String get personalName => 'Name';

  @override
  String get personalNameLo => 'Name (Lao)';

  @override
  String get personalEmployeeNumber => 'Employee number';

  @override
  String get personalMobilePhone => 'Mobile phone';

  @override
  String get personalWorkPhone => 'Work phone';

  @override
  String get personalPhoneExt => 'Ext.';

  @override
  String get personalHomePhone => 'Home phone';

  @override
  String get personalDepartment => 'Department';

  @override
  String get personalManager => 'Manager';

  @override
  String get personalHireDate => 'Hire date';

  @override
  String get personalEmergencyContacts => 'Emergency contacts';

  @override
  String get personalNoEmergencyContacts => 'None yet';

  @override
  String get personalAskHrToFix => 'If something is wrong, ask HR to fix it.';

  @override
  String get relationshipSpouse => 'Spouse';

  @override
  String get relationshipParent => 'Parent';

  @override
  String get relationshipSibling => 'Sibling';

  @override
  String get relationshipChild => 'Child';

  @override
  String get relationshipFriend => 'Friend';

  @override
  String get relationshipOther => 'Other';

  @override
  String get profilePhotoChanged => 'Profile photo changed';

  @override
  String get profilePhotoNotImage =>
      'This file is not a photo. Please choose another.';

  @override
  String get profilePhotoTooLarge =>
      'This photo is too large. Please choose another.';

  @override
  String get forgotPasswordAskHr =>
      'Please ask your HR to reset your password.';

  @override
  String get notificationsMarkAllRead => 'Mark all as read';

  @override
  String notificationsUnreadCount(int count) {
    return '$count new';
  }

  @override
  String get pushItemUnavailable =>
      'This item is no longer there, or it is not yours to see.';

  @override
  String leaveBalanceShortIn(String year, String remaining, String requested) {
    return 'Not enough leave days left in $year: $remaining left, $requested asked for.';
  }
}
