import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_lo.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'generated/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('lo'),
  ];

  /// Application name shown as the window/task title
  ///
  /// In en, this message translates to:
  /// **'NEXTON'**
  String get appTitle;

  /// Login screen heading and submit button
  ///
  /// In en, this message translates to:
  /// **'Login'**
  String get login;

  /// No description provided for @loginSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Enter your credentials to sign in to NEXTON'**
  String get loginSubtitle;

  /// No description provided for @email.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get email;

  /// No description provided for @emailHint.
  ///
  /// In en, this message translates to:
  /// **'example@gmail.com'**
  String get emailHint;

  /// No description provided for @password.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get password;

  /// No description provided for @passwordHint.
  ///
  /// In en, this message translates to:
  /// **'Enter your password'**
  String get passwordHint;

  /// No description provided for @forgotPassword.
  ///
  /// In en, this message translates to:
  /// **'Forgot password?'**
  String get forgotPassword;

  /// No description provided for @rememberMe.
  ///
  /// In en, this message translates to:
  /// **'Remember my email'**
  String get rememberMe;

  /// No description provided for @loginOrLoginWith.
  ///
  /// In en, this message translates to:
  /// **'Or log in with'**
  String get loginOrLoginWith;

  /// No description provided for @loginFooter.
  ///
  /// In en, this message translates to:
  /// **'NEXTON v{version} • Human resource management system'**
  String loginFooter(Object version);

  /// No description provided for @genericError.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong. Please try again.'**
  String get genericError;

  /// No description provided for @changePassword.
  ///
  /// In en, this message translates to:
  /// **'Change Password'**
  String get changePassword;

  /// No description provided for @changePasswordSecurityTitle.
  ///
  /// In en, this message translates to:
  /// **'Keep your account secure'**
  String get changePasswordSecurityTitle;

  /// No description provided for @changePasswordForcedNotice.
  ///
  /// In en, this message translates to:
  /// **'Please set a new password before continuing.'**
  String get changePasswordForcedNotice;

  /// No description provided for @changePasswordVoluntaryNotice.
  ///
  /// In en, this message translates to:
  /// **'Set a new password for your account.'**
  String get changePasswordVoluntaryNotice;

  /// No description provided for @currentPassword.
  ///
  /// In en, this message translates to:
  /// **'Current Password'**
  String get currentPassword;

  /// No description provided for @currentPasswordHint.
  ///
  /// In en, this message translates to:
  /// **'Enter your current password'**
  String get currentPasswordHint;

  /// No description provided for @newPassword.
  ///
  /// In en, this message translates to:
  /// **'New Password'**
  String get newPassword;

  /// No description provided for @newPasswordHint.
  ///
  /// In en, this message translates to:
  /// **'At least 8 characters'**
  String get newPasswordHint;

  /// No description provided for @confirmNewPassword.
  ///
  /// In en, this message translates to:
  /// **'Confirm New Password'**
  String get confirmNewPassword;

  /// No description provided for @confirmNewPasswordHint.
  ///
  /// In en, this message translates to:
  /// **'Re-enter your new password'**
  String get confirmNewPasswordHint;

  /// No description provided for @savePassword.
  ///
  /// In en, this message translates to:
  /// **'Save Password'**
  String get savePassword;

  /// No description provided for @logout.
  ///
  /// In en, this message translates to:
  /// **'Sign Out'**
  String get logout;

  /// No description provided for @changePasswordSuccess.
  ///
  /// In en, this message translates to:
  /// **'Password changed successfully'**
  String get changePasswordSuccess;

  /// No description provided for @clockInOut.
  ///
  /// In en, this message translates to:
  /// **'Clock In/Out'**
  String get clockInOut;

  /// No description provided for @attendanceHistoryMenu.
  ///
  /// In en, this message translates to:
  /// **'Attendance History'**
  String get attendanceHistoryMenu;

  /// No description provided for @leaveMenu.
  ///
  /// In en, this message translates to:
  /// **'Leave'**
  String get leaveMenu;

  /// No description provided for @leaveHistoryMenu.
  ///
  /// In en, this message translates to:
  /// **'Leave History'**
  String get leaveHistoryMenu;

  /// No description provided for @delegateTaskMenu.
  ///
  /// In en, this message translates to:
  /// **'Delegate Task'**
  String get delegateTaskMenu;

  /// No description provided for @delegateTaskHistoryMenu.
  ///
  /// In en, this message translates to:
  /// **'Delegation History'**
  String get delegateTaskHistoryMenu;

  /// No description provided for @salaryHistoryMenu.
  ///
  /// In en, this message translates to:
  /// **'Salary History'**
  String get salaryHistoryMenu;

  /// No description provided for @forgotClockInMenu.
  ///
  /// In en, this message translates to:
  /// **'Forgot to Clock In'**
  String get forgotClockInMenu;

  /// No description provided for @activities.
  ///
  /// In en, this message translates to:
  /// **'Activities'**
  String get activities;

  /// No description provided for @documents.
  ///
  /// In en, this message translates to:
  /// **'Documents'**
  String get documents;

  /// No description provided for @reports.
  ///
  /// In en, this message translates to:
  /// **'Reports'**
  String get reports;

  /// No description provided for @departments.
  ///
  /// In en, this message translates to:
  /// **'Departments'**
  String get departments;

  /// No description provided for @settings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settings;

  /// No description provided for @notifications.
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get notifications;

  /// No description provided for @profile.
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get profile;

  /// No description provided for @notCheckedIn.
  ///
  /// In en, this message translates to:
  /// **'Not checked in'**
  String get notCheckedIn;

  /// No description provided for @checkedInStatus.
  ///
  /// In en, this message translates to:
  /// **'Checked in'**
  String get checkedInStatus;

  /// No description provided for @clockInOpensAt.
  ///
  /// In en, this message translates to:
  /// **'Check-in opens {time}'**
  String clockInOpensAt(String time);

  /// No description provided for @timeIn.
  ///
  /// In en, this message translates to:
  /// **'Time in'**
  String get timeIn;

  /// No description provided for @timeOut.
  ///
  /// In en, this message translates to:
  /// **'Time out'**
  String get timeOut;

  /// No description provided for @currentTimeLabel.
  ///
  /// In en, this message translates to:
  /// **'Current time'**
  String get currentTimeLabel;

  /// No description provided for @regularTimeBadge.
  ///
  /// In en, this message translates to:
  /// **'REG - Regular Time'**
  String get regularTimeBadge;

  /// No description provided for @slideToClockIn.
  ///
  /// In en, this message translates to:
  /// **'Slide to check in'**
  String get slideToClockIn;

  /// No description provided for @clockMethodsLabel.
  ///
  /// In en, this message translates to:
  /// **'Clock methods:'**
  String get clockMethodsLabel;

  /// No description provided for @sessionClockInLabel.
  ///
  /// In en, this message translates to:
  /// **'In'**
  String get sessionClockInLabel;

  /// No description provided for @sessionClockOutLabel.
  ///
  /// In en, this message translates to:
  /// **'Out'**
  String get sessionClockOutLabel;

  /// No description provided for @sessionAwaitingClockOut.
  ///
  /// In en, this message translates to:
  /// **'(waiting)'**
  String get sessionAwaitingClockOut;

  /// No description provided for @methodGps.
  ///
  /// In en, this message translates to:
  /// **'GPS'**
  String get methodGps;

  /// No description provided for @methodWifi.
  ///
  /// In en, this message translates to:
  /// **'WiFi'**
  String get methodWifi;

  /// No description provided for @methodBiometric.
  ///
  /// In en, this message translates to:
  /// **'Biometric'**
  String get methodBiometric;

  /// No description provided for @methodField.
  ///
  /// In en, this message translates to:
  /// **'Field work'**
  String get methodField;

  /// No description provided for @slideToClockOut.
  ///
  /// In en, this message translates to:
  /// **'Slide to check out'**
  String get slideToClockOut;

  /// No description provided for @clockingIn.
  ///
  /// In en, this message translates to:
  /// **'Checking you in…'**
  String get clockingIn;

  /// No description provided for @clockingOut.
  ///
  /// In en, this message translates to:
  /// **'Checking you out…'**
  String get clockingOut;

  /// No description provided for @clockInSuccess.
  ///
  /// In en, this message translates to:
  /// **'Checked in successfully'**
  String get clockInSuccess;

  /// No description provided for @clockOutSuccess.
  ///
  /// In en, this message translates to:
  /// **'Checked out successfully'**
  String get clockOutSuccess;

  /// No description provided for @clockInSuccessInSession.
  ///
  /// In en, this message translates to:
  /// **'Checked in for {session}'**
  String clockInSuccessInSession(String session);

  /// No description provided for @clockOutSuccessInSession.
  ///
  /// In en, this message translates to:
  /// **'Checked out of {session}'**
  String clockOutSuccessInSession(String session);

  /// No description provided for @punchLateBy.
  ///
  /// In en, this message translates to:
  /// **'You are {minutes} min late'**
  String punchLateBy(int minutes);

  /// No description provided for @punchNotVerified.
  ///
  /// In en, this message translates to:
  /// **'Recorded, but your location could not be verified'**
  String get punchNotVerified;

  /// No description provided for @punchNotVerifiedBecause.
  ///
  /// In en, this message translates to:
  /// **'Recorded, but your location could not be verified: {reason}'**
  String punchNotVerifiedBecause(String reason);

  /// No description provided for @punchPendingVerification.
  ///
  /// In en, this message translates to:
  /// **'Recorded. The location check is still pending'**
  String get punchPendingVerification;

  /// No description provided for @rejectionOutsideGeofence.
  ///
  /// In en, this message translates to:
  /// **'you are outside the allowed area'**
  String get rejectionOutsideGeofence;

  /// No description provided for @rejectionMissingCoordinates.
  ///
  /// In en, this message translates to:
  /// **'no location was sent'**
  String get rejectionMissingCoordinates;

  /// No description provided for @rejectionUnknownWifi.
  ///
  /// In en, this message translates to:
  /// **'this WiFi network is not recognised'**
  String get rejectionUnknownWifi;

  /// No description provided for @rejectionMissingBssid.
  ///
  /// In en, this message translates to:
  /// **'no WiFi network was sent'**
  String get rejectionMissingBssid;

  /// No description provided for @ruleMockLocationDetected.
  ///
  /// In en, this message translates to:
  /// **'Fake GPS is on. Please turn it off and try again.'**
  String get ruleMockLocationDetected;

  /// No description provided for @ruleEmployeeNotFound.
  ///
  /// In en, this message translates to:
  /// **'Your account is not linked to an employee record. Please contact HR.'**
  String get ruleEmployeeNotFound;

  /// No description provided for @ruleNoShiftAssigned.
  ///
  /// In en, this message translates to:
  /// **'No work shift has been assigned yet. Please contact HR.'**
  String get ruleNoShiftAssigned;

  /// No description provided for @ruleOutsideShiftHours.
  ///
  /// In en, this message translates to:
  /// **'Check-in has closed for today.'**
  String get ruleOutsideShiftHours;

  /// No description provided for @ruleOvernightSessionDone.
  ///
  /// In en, this message translates to:
  /// **'You have already completed the overnight shift.'**
  String get ruleOvernightSessionDone;

  /// No description provided for @ruleSessionAlreadyStarted.
  ///
  /// In en, this message translates to:
  /// **'You have already checked in. Check out instead.'**
  String get ruleSessionAlreadyStarted;

  /// No description provided for @ruleSessionAlreadyCompleted.
  ///
  /// In en, this message translates to:
  /// **'This session already has both a check-in and a check-out.'**
  String get ruleSessionAlreadyCompleted;

  /// No description provided for @ruleSessionAlreadyCheckedOut.
  ///
  /// In en, this message translates to:
  /// **'You have already checked out of this session.'**
  String get ruleSessionAlreadyCheckedOut;

  /// No description provided for @ruleSessionNotStarted.
  ///
  /// In en, this message translates to:
  /// **'You have not checked in for this session yet.'**
  String get ruleSessionNotStarted;

  /// No description provided for @ruleAfterCheckoutWindow.
  ///
  /// In en, this message translates to:
  /// **'The check-out window has closed.'**
  String get ruleAfterCheckoutWindow;

  /// No description provided for @ruleEarlyCheckoutRequiresReason.
  ///
  /// In en, this message translates to:
  /// **'Checking out early needs a reason.'**
  String get ruleEarlyCheckoutRequiresReason;

  /// No description provided for @earlyCheckoutTitle.
  ///
  /// In en, this message translates to:
  /// **'Reason for leaving early'**
  String get earlyCheckoutTitle;

  /// No description provided for @earlyCheckoutPrompt.
  ///
  /// In en, this message translates to:
  /// **'You are checking out early. Please tell us why.'**
  String get earlyCheckoutPrompt;

  /// No description provided for @earlyCheckoutPromptBefore.
  ///
  /// In en, this message translates to:
  /// **'Checking out before {time} needs a reason.'**
  String earlyCheckoutPromptBefore(String time);

  /// No description provided for @earlyCheckoutHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. medical appointment'**
  String get earlyCheckoutHint;

  /// No description provided for @earlyCheckoutSubmit.
  ///
  /// In en, this message translates to:
  /// **'Send'**
  String get earlyCheckoutSubmit;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @ok.
  ///
  /// In en, this message translates to:
  /// **'OK'**
  String get ok;

  /// No description provided for @retry.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get retry;

  /// No description provided for @locationUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Your location is unavailable. Turn on GPS, allow location access, then try again.'**
  String get locationUnavailable;

  /// No description provided for @locationServiceDisabled.
  ///
  /// In en, this message translates to:
  /// **'Location Services are turned off. Turn them on, then try again.'**
  String get locationServiceDisabled;

  /// No description provided for @locationPermissionDenied.
  ///
  /// In en, this message translates to:
  /// **'NEXTON needs your location to check you in. Please allow location access and try again.'**
  String get locationPermissionDenied;

  /// No description provided for @locationPermissionDeniedForever.
  ///
  /// In en, this message translates to:
  /// **'Location access is blocked. Open Settings, allow location for NEXTON, then try again.'**
  String get locationPermissionDeniedForever;

  /// No description provided for @locationTimeout.
  ///
  /// In en, this message translates to:
  /// **'Could not get a location fix. Move somewhere with a clearer view of the sky and try again.'**
  String get locationTimeout;

  /// No description provided for @mockLocationDetected.
  ///
  /// In en, this message translates to:
  /// **'Fake GPS is on. Please turn it off and try again.'**
  String get mockLocationDetected;

  /// No description provided for @clockCooldownActive.
  ///
  /// In en, this message translates to:
  /// **'Too many attempts. Please wait a moment before trying again.'**
  String get clockCooldownActive;

  /// No description provided for @attendanceLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not load today\'s attendance.'**
  String get attendanceLoadFailed;

  /// No description provided for @noTimeYet.
  ///
  /// In en, this message translates to:
  /// **'--:--'**
  String get noTimeYet;

  /// No description provided for @navList.
  ///
  /// In en, this message translates to:
  /// **'List'**
  String get navList;

  /// No description provided for @homeServicesTitle.
  ///
  /// In en, this message translates to:
  /// **'Lists & Services'**
  String get homeServicesTitle;

  /// No description provided for @menuItemCount.
  ///
  /// In en, this message translates to:
  /// **'{count} items'**
  String menuItemCount(int count);

  /// No description provided for @navHome.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get navHome;

  /// No description provided for @navProfile.
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get navProfile;

  /// No description provided for @comingSoon.
  ///
  /// In en, this message translates to:
  /// **'Coming soon'**
  String get comingSoon;

  /// No description provided for @workHours.
  ///
  /// In en, this message translates to:
  /// **'Work Hours'**
  String get workHours;

  /// No description provided for @lateArrivals.
  ///
  /// In en, this message translates to:
  /// **'Late Arrivals'**
  String get lateArrivals;

  /// No description provided for @absences.
  ///
  /// In en, this message translates to:
  /// **'Absences'**
  String get absences;

  /// No description provided for @personal.
  ///
  /// In en, this message translates to:
  /// **'Personal'**
  String get personal;

  /// No description provided for @help.
  ///
  /// In en, this message translates to:
  /// **'Help'**
  String get help;

  /// No description provided for @profileStatusActive.
  ///
  /// In en, this message translates to:
  /// **'Active'**
  String get profileStatusActive;

  /// No description provided for @attendanceHistoryTitle.
  ///
  /// In en, this message translates to:
  /// **'Attendance History'**
  String get attendanceHistoryTitle;

  /// No description provided for @homeMonthStatsTitle.
  ///
  /// In en, this message translates to:
  /// **'This Month\'s Work Stats'**
  String get homeMonthStatsTitle;

  /// No description provided for @viewDetails.
  ///
  /// In en, this message translates to:
  /// **'View details'**
  String get viewDetails;

  /// No description provided for @daysPresent.
  ///
  /// In en, this message translates to:
  /// **'Days present'**
  String get daysPresent;

  /// No description provided for @daysLate.
  ///
  /// In en, this message translates to:
  /// **'Days late'**
  String get daysLate;

  /// No description provided for @daysAbsent.
  ///
  /// In en, this message translates to:
  /// **'Days absent'**
  String get daysAbsent;

  /// No description provided for @attendanceHistoryEmpty.
  ///
  /// In en, this message translates to:
  /// **'No records this month'**
  String get attendanceHistoryEmpty;

  /// No description provided for @attendancePresentStatus.
  ///
  /// In en, this message translates to:
  /// **'Present'**
  String get attendancePresentStatus;

  /// No description provided for @attendanceLateStatus.
  ///
  /// In en, this message translates to:
  /// **'Late'**
  String get attendanceLateStatus;

  /// No description provided for @attendanceLateByMinutes.
  ///
  /// In en, this message translates to:
  /// **'Late by {minutes} min'**
  String attendanceLateByMinutes(int minutes);

  /// No description provided for @attendanceEarlyExitStatus.
  ///
  /// In en, this message translates to:
  /// **'Left early'**
  String get attendanceEarlyExitStatus;

  /// No description provided for @attendanceEarlyExitByMinutes.
  ///
  /// In en, this message translates to:
  /// **'Left {minutes} min early'**
  String attendanceEarlyExitByMinutes(int minutes);

  /// No description provided for @hoursUnit.
  ///
  /// In en, this message translates to:
  /// **'h'**
  String get hoursUnit;

  /// No description provided for @shiftMorningLabel.
  ///
  /// In en, this message translates to:
  /// **'Morning'**
  String get shiftMorningLabel;

  /// No description provided for @shiftAfternoonLabel.
  ///
  /// In en, this message translates to:
  /// **'Afternoon'**
  String get shiftAfternoonLabel;

  /// No description provided for @salaryHistoryTitle.
  ///
  /// In en, this message translates to:
  /// **'Salary'**
  String get salaryHistoryTitle;

  /// No description provided for @salaryFilterAll.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get salaryFilterAll;

  /// No description provided for @salaryFilterPaid.
  ///
  /// In en, this message translates to:
  /// **'Paid'**
  String get salaryFilterPaid;

  /// No description provided for @salaryNetSalaryLabel.
  ///
  /// In en, this message translates to:
  /// **'Net Salary'**
  String get salaryNetSalaryLabel;

  /// No description provided for @salaryPaidOnLabel.
  ///
  /// In en, this message translates to:
  /// **'Paid on'**
  String get salaryPaidOnLabel;

  /// No description provided for @salaryIncomeSection.
  ///
  /// In en, this message translates to:
  /// **'Income'**
  String get salaryIncomeSection;

  /// No description provided for @salaryDeductionsSection.
  ///
  /// In en, this message translates to:
  /// **'Deductions'**
  String get salaryDeductionsSection;

  /// No description provided for @salaryBaseSalary.
  ///
  /// In en, this message translates to:
  /// **'Base Salary'**
  String get salaryBaseSalary;

  /// No description provided for @salarySocialSecurity.
  ///
  /// In en, this message translates to:
  /// **'Social Security'**
  String get salarySocialSecurity;

  /// No description provided for @salaryIncomeTax.
  ///
  /// In en, this message translates to:
  /// **'Income Tax'**
  String get salaryIncomeTax;

  /// No description provided for @salaryWorkingDaysLabel.
  ///
  /// In en, this message translates to:
  /// **'Working Days'**
  String get salaryWorkingDaysLabel;

  /// No description provided for @salaryOvertimeLabel.
  ///
  /// In en, this message translates to:
  /// **'OT Hours'**
  String get salaryOvertimeLabel;

  /// No description provided for @salaryUnpaidLeaveLabel.
  ///
  /// In en, this message translates to:
  /// **'Unpaid leave (days)'**
  String get salaryUnpaidLeaveLabel;

  /// No description provided for @salaryDownloadPdf.
  ///
  /// In en, this message translates to:
  /// **'View payslip (PDF)'**
  String get salaryDownloadPdf;

  /// No description provided for @payslipDetailTitle.
  ///
  /// In en, this message translates to:
  /// **'Payslip'**
  String get payslipDetailTitle;

  /// No description provided for @salaryGrossLabel.
  ///
  /// In en, this message translates to:
  /// **'Gross'**
  String get salaryGrossLabel;

  /// No description provided for @salaryTotalDeductionsLabel.
  ///
  /// In en, this message translates to:
  /// **'Deductions'**
  String get salaryTotalDeductionsLabel;

  /// No description provided for @salaryTaxableIncomeLabel.
  ///
  /// In en, this message translates to:
  /// **'Taxable income'**
  String get salaryTaxableIncomeLabel;

  /// No description provided for @salaryUnitTimes.
  ///
  /// In en, this message translates to:
  /// **'times'**
  String get salaryUnitTimes;

  /// No description provided for @salaryUnitDays.
  ///
  /// In en, this message translates to:
  /// **'days'**
  String get salaryUnitDays;

  /// No description provided for @salaryHistoryEmpty.
  ///
  /// In en, this message translates to:
  /// **'No salary records'**
  String get salaryHistoryEmpty;

  /// No description provided for @salaryHistoryLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'Unable to load salary records.'**
  String get salaryHistoryLoadFailed;

  /// No description provided for @payslipDetailLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'Unable to load the payslip.'**
  String get payslipDetailLoadFailed;

  /// No description provided for @salaryPdfInvalid.
  ///
  /// In en, this message translates to:
  /// **'The payslip PDF could not be read.'**
  String get salaryPdfInvalid;

  /// No description provided for @language.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get language;

  /// No description provided for @lao.
  ///
  /// In en, this message translates to:
  /// **'Lao'**
  String get lao;

  /// No description provided for @english.
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get english;

  /// No description provided for @emailRequired.
  ///
  /// In en, this message translates to:
  /// **'Please enter your email'**
  String get emailRequired;

  /// No description provided for @emailInvalid.
  ///
  /// In en, this message translates to:
  /// **'Invalid email format'**
  String get emailInvalid;

  /// No description provided for @passwordRequired.
  ///
  /// In en, this message translates to:
  /// **'Please enter your password'**
  String get passwordRequired;

  /// No description provided for @passwordTooShort.
  ///
  /// In en, this message translates to:
  /// **'Password must be at least {min} characters'**
  String passwordTooShort(int min);

  /// No description provided for @currentPasswordRequired.
  ///
  /// In en, this message translates to:
  /// **'Please enter your current password'**
  String get currentPasswordRequired;

  /// No description provided for @newPasswordSameAsCurrent.
  ///
  /// In en, this message translates to:
  /// **'New password must be different from the current password'**
  String get newPasswordSameAsCurrent;

  /// No description provided for @confirmPasswordMismatch.
  ///
  /// In en, this message translates to:
  /// **'Passwords do not match'**
  String get confirmPasswordMismatch;

  /// No description provided for @networkError.
  ///
  /// In en, this message translates to:
  /// **'Network error occurred. Please try again.'**
  String get networkError;

  /// No description provided for @serverError.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong on our end. Please try again later.'**
  String get serverError;

  /// No description provided for @requestTimeout.
  ///
  /// In en, this message translates to:
  /// **'Request timed out. Please try again.'**
  String get requestTimeout;

  /// No description provided for @requestCancelled.
  ///
  /// In en, this message translates to:
  /// **'Request was cancelled.'**
  String get requestCancelled;

  /// No description provided for @noInternetConnection.
  ///
  /// In en, this message translates to:
  /// **'No internet connection.'**
  String get noInternetConnection;

  /// No description provided for @invalidCredentials.
  ///
  /// In en, this message translates to:
  /// **'Incorrect email or password.'**
  String get invalidCredentials;

  /// No description provided for @userInactive.
  ///
  /// In en, this message translates to:
  /// **'Your account is inactive. Please contact your administrator.'**
  String get userInactive;

  /// No description provided for @tooManyAttempts.
  ///
  /// In en, this message translates to:
  /// **'Too many attempts. Please try again later.'**
  String get tooManyAttempts;

  /// No description provided for @currentPasswordIncorrect.
  ///
  /// In en, this message translates to:
  /// **'Current password is incorrect.'**
  String get currentPasswordIncorrect;

  /// No description provided for @resourceNotFound.
  ///
  /// In en, this message translates to:
  /// **'The requested resource was not found.'**
  String get resourceNotFound;

  /// No description provided for @sessionExpired.
  ///
  /// In en, this message translates to:
  /// **'Your session has expired. Please log in again.'**
  String get sessionExpired;

  /// No description provided for @unauthorized.
  ///
  /// In en, this message translates to:
  /// **'Unauthorized. Please log in again.'**
  String get unauthorized;

  /// No description provided for @accessForbidden.
  ///
  /// In en, this message translates to:
  /// **'Access forbidden. You don\'t have permission.'**
  String get accessForbidden;

  /// No description provided for @badRequest.
  ///
  /// In en, this message translates to:
  /// **'Bad request. Please check your input.'**
  String get badRequest;

  /// No description provided for @pageNotFoundTitle.
  ///
  /// In en, this message translates to:
  /// **'Page Not Found'**
  String get pageNotFoundTitle;

  /// No description provided for @pageNotFoundHeading.
  ///
  /// In en, this message translates to:
  /// **'404 - Page Not Found'**
  String get pageNotFoundHeading;

  /// No description provided for @pageNotFoundMessage.
  ///
  /// In en, this message translates to:
  /// **'The page you are looking for does not exist.'**
  String get pageNotFoundMessage;

  /// No description provided for @goHome.
  ///
  /// In en, this message translates to:
  /// **'Go Home'**
  String get goHome;

  /// No description provided for @errorDetailsLabel.
  ///
  /// In en, this message translates to:
  /// **'Error: {details}'**
  String errorDetailsLabel(String details);

  /// No description provided for @timeOffHistoryTab.
  ///
  /// In en, this message translates to:
  /// **'Leave History'**
  String get timeOffHistoryTab;

  /// No description provided for @timeOffRequestTab.
  ///
  /// In en, this message translates to:
  /// **'Request Leave'**
  String get timeOffRequestTab;

  /// No description provided for @leaveFilterAll.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get leaveFilterAll;

  /// No description provided for @leaveCategorySick.
  ///
  /// In en, this message translates to:
  /// **'Sick Leave'**
  String get leaveCategorySick;

  /// No description provided for @leaveCategoryPersonal.
  ///
  /// In en, this message translates to:
  /// **'Personal Leave'**
  String get leaveCategoryPersonal;

  /// No description provided for @leaveCategoryAnnual.
  ///
  /// In en, this message translates to:
  /// **'Annual Leave'**
  String get leaveCategoryAnnual;

  /// No description provided for @leaveCategoryRest.
  ///
  /// In en, this message translates to:
  /// **'Rest Leave'**
  String get leaveCategoryRest;

  /// No description provided for @leaveDateFrom.
  ///
  /// In en, this message translates to:
  /// **'From date'**
  String get leaveDateFrom;

  /// No description provided for @leaveDateTo.
  ///
  /// In en, this message translates to:
  /// **'To date'**
  String get leaveDateTo;

  /// No description provided for @daysCountUnit.
  ///
  /// In en, this message translates to:
  /// **'days'**
  String get daysCountUnit;

  /// No description provided for @leaveStatusPending.
  ///
  /// In en, this message translates to:
  /// **'In progress'**
  String get leaveStatusPending;

  /// No description provided for @leaveStatusApproved.
  ///
  /// In en, this message translates to:
  /// **'Approved'**
  String get leaveStatusApproved;

  /// No description provided for @leaveStatusRejected.
  ///
  /// In en, this message translates to:
  /// **'Not approved'**
  String get leaveStatusRejected;

  /// No description provided for @leaveStepSubmitted.
  ///
  /// In en, this message translates to:
  /// **'Submitted'**
  String get leaveStepSubmitted;

  /// No description provided for @leaveStepManagerReview.
  ///
  /// In en, this message translates to:
  /// **'Manager review'**
  String get leaveStepManagerReview;

  /// No description provided for @leaveStepManagerWaiting.
  ///
  /// In en, this message translates to:
  /// **'Awaiting manager review'**
  String get leaveStepManagerWaiting;

  /// No description provided for @leaveStepHrApproval.
  ///
  /// In en, this message translates to:
  /// **'HR approval'**
  String get leaveStepHrApproval;

  /// No description provided for @leaveReviewerCommentLabel.
  ///
  /// In en, this message translates to:
  /// **'Comment'**
  String get leaveReviewerCommentLabel;

  /// No description provided for @leaveHistoryLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not load your leave history.'**
  String get leaveHistoryLoadFailed;

  /// No description provided for @leaveHistoryEmpty.
  ///
  /// In en, this message translates to:
  /// **'No leave requests found'**
  String get leaveHistoryEmpty;

  /// No description provided for @leaveDaysSuffix.
  ///
  /// In en, this message translates to:
  /// **'{days} days'**
  String leaveDaysSuffix(String days);

  /// No description provided for @leaveTotalDaysSuffix.
  ///
  /// In en, this message translates to:
  /// **'{days} days total'**
  String leaveTotalDaysSuffix(int days);

  /// No description provided for @leaveRequestCategoryLabel.
  ///
  /// In en, this message translates to:
  /// **'Leave type'**
  String get leaveRequestCategoryLabel;

  /// No description provided for @leaveRequestReasonLabel.
  ///
  /// In en, this message translates to:
  /// **'Reason'**
  String get leaveRequestReasonLabel;

  /// No description provided for @leaveRequestReasonHint.
  ///
  /// In en, this message translates to:
  /// **'Describe the reason for your leave'**
  String get leaveRequestReasonHint;

  /// No description provided for @leaveRequestSubmit.
  ///
  /// In en, this message translates to:
  /// **'Submit'**
  String get leaveRequestSubmit;

  /// No description provided for @leaveRequestSubmitSuccess.
  ///
  /// In en, this message translates to:
  /// **'Leave request submitted'**
  String get leaveRequestSubmitSuccess;

  /// No description provided for @selectDate.
  ///
  /// In en, this message translates to:
  /// **'Select date'**
  String get selectDate;

  /// No description provided for @leaveBalanceRemainingLabel.
  ///
  /// In en, this message translates to:
  /// **'Leave days remaining'**
  String get leaveBalanceRemainingLabel;

  /// No description provided for @leaveBalanceUsedLabel.
  ///
  /// In en, this message translates to:
  /// **'Used {days} days'**
  String leaveBalanceUsedLabel(String days);

  /// No description provided for @leaveYearLabel.
  ///
  /// In en, this message translates to:
  /// **'Year {year}'**
  String leaveYearLabel(int year);

  /// No description provided for @leaveSelectDatesLabel.
  ///
  /// In en, this message translates to:
  /// **'Select leave dates'**
  String get leaveSelectDatesLabel;

  /// No description provided for @leaveDatesTotalPrefix.
  ///
  /// In en, this message translates to:
  /// **'Total:'**
  String get leaveDatesTotalPrefix;

  /// No description provided for @leaveNoDatesSelected.
  ///
  /// In en, this message translates to:
  /// **'No dates selected yet'**
  String get leaveNoDatesSelected;

  /// No description provided for @leaveReturnToWorkLabel.
  ///
  /// In en, this message translates to:
  /// **'Return-to-work date'**
  String get leaveReturnToWorkLabel;

  /// No description provided for @leaveSelectButtonLabel.
  ///
  /// In en, this message translates to:
  /// **'Select'**
  String get leaveSelectButtonLabel;

  /// No description provided for @leaveAttachFileLabel.
  ///
  /// In en, this message translates to:
  /// **'Attach file'**
  String get leaveAttachFileLabel;

  /// No description provided for @leaveOptionalBadge.
  ///
  /// In en, this message translates to:
  /// **'Optional'**
  String get leaveOptionalBadge;

  /// No description provided for @leaveChooseFileButton.
  ///
  /// In en, this message translates to:
  /// **'Choose file'**
  String get leaveChooseFileButton;

  /// No description provided for @leaveAttachNoFiles.
  ///
  /// In en, this message translates to:
  /// **'No file attached yet'**
  String get leaveAttachNoFiles;

  /// No description provided for @leaveAttachUploading.
  ///
  /// In en, this message translates to:
  /// **'Uploading…'**
  String get leaveAttachUploading;

  /// No description provided for @leaveAttachUploaded.
  ///
  /// In en, this message translates to:
  /// **'File uploaded'**
  String get leaveAttachUploaded;

  /// No description provided for @leaveAttachUploadFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t upload the file. Please try again.'**
  String get leaveAttachUploadFailed;

  /// No description provided for @leaveFileRemove.
  ///
  /// In en, this message translates to:
  /// **'Remove file'**
  String get leaveFileRemove;

  /// No description provided for @leaveFileOpenFailed.
  ///
  /// In en, this message translates to:
  /// **'This file can\'t be opened'**
  String get leaveFileOpenFailed;

  /// No description provided for @fileLinkExpired.
  ///
  /// In en, this message translates to:
  /// **'This link has expired. Close it and open it again.'**
  String get fileLinkExpired;

  /// No description provided for @fileLinkExpiredRefresh.
  ///
  /// In en, this message translates to:
  /// **'This link has expired. Pull down on the list to refresh it.'**
  String get fileLinkExpiredRefresh;

  /// No description provided for @timeOffApprovalsTab.
  ///
  /// In en, this message translates to:
  /// **'Team Approvals'**
  String get timeOffApprovalsTab;

  /// No description provided for @leaveApprovalsPendingHeader.
  ///
  /// In en, this message translates to:
  /// **'Needs your approval ({count})'**
  String leaveApprovalsPendingHeader(String count);

  /// No description provided for @leaveApprovalsHistoryHeader.
  ///
  /// In en, this message translates to:
  /// **'Approval history'**
  String get leaveApprovalsHistoryHeader;

  /// No description provided for @leaveApprovalNewBadge.
  ///
  /// In en, this message translates to:
  /// **'New'**
  String get leaveApprovalNewBadge;

  /// No description provided for @leaveApprovalApproveAction.
  ///
  /// In en, this message translates to:
  /// **'Approve'**
  String get leaveApprovalApproveAction;

  /// No description provided for @leaveApprovalFinalAction.
  ///
  /// In en, this message translates to:
  /// **'Final approval'**
  String get leaveApprovalFinalAction;

  /// No description provided for @leaveApprovalClearedNotice.
  ///
  /// In en, this message translates to:
  /// **'Approved by the department head'**
  String get leaveApprovalClearedNotice;

  /// No description provided for @leaveApprovalRejectAction.
  ///
  /// In en, this message translates to:
  /// **'Reject'**
  String get leaveApprovalRejectAction;

  /// No description provided for @leaveApprovalsLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not load the approval data.'**
  String get leaveApprovalsLoadFailed;

  /// No description provided for @leaveApprovalsPendingEmpty.
  ///
  /// In en, this message translates to:
  /// **'Nothing needs your approval'**
  String get leaveApprovalsPendingEmpty;

  /// No description provided for @leaveApprovalsHistoryEmpty.
  ///
  /// In en, this message translates to:
  /// **'No approval history yet'**
  String get leaveApprovalsHistoryEmpty;

  /// No description provided for @leaveApprovalDecideFailed.
  ///
  /// In en, this message translates to:
  /// **'That didn\'t go through. Please try again.'**
  String get leaveApprovalDecideFailed;

  /// No description provided for @leaveTypeLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t load leave types.'**
  String get leaveTypeLoadFailed;

  /// No description provided for @leaveStatusCancelled.
  ///
  /// In en, this message translates to:
  /// **'Cancelled'**
  String get leaveStatusCancelled;

  /// No description provided for @leaveStepDeptHead.
  ///
  /// In en, this message translates to:
  /// **'Manager'**
  String get leaveStepDeptHead;

  /// No description provided for @leaveStepHr.
  ///
  /// In en, this message translates to:
  /// **'HR'**
  String get leaveStepHr;

  /// No description provided for @leaveDurationLabel.
  ///
  /// In en, this message translates to:
  /// **'Day part'**
  String get leaveDurationLabel;

  /// No description provided for @leaveDurationFullDay.
  ///
  /// In en, this message translates to:
  /// **'Full day'**
  String get leaveDurationFullDay;

  /// No description provided for @leaveDurationFirstHalf.
  ///
  /// In en, this message translates to:
  /// **'Morning'**
  String get leaveDurationFirstHalf;

  /// No description provided for @leaveDurationSecondHalf.
  ///
  /// In en, this message translates to:
  /// **'Afternoon'**
  String get leaveDurationSecondHalf;

  /// No description provided for @leaveHalfDayLabel.
  ///
  /// In en, this message translates to:
  /// **'Half day (0.5)'**
  String get leaveHalfDayLabel;

  /// No description provided for @leaveRequiredBadge.
  ///
  /// In en, this message translates to:
  /// **'Required'**
  String get leaveRequiredBadge;

  /// No description provided for @leaveRequiresAttachmentBlocked.
  ///
  /// In en, this message translates to:
  /// **'This type needs a file; attach one before sending'**
  String get leaveRequiresAttachmentBlocked;

  /// No description provided for @leaveInsufficientBalanceHint.
  ///
  /// In en, this message translates to:
  /// **'Not enough leave balance for the days selected.'**
  String get leaveInsufficientBalanceHint;

  /// No description provided for @leaveReturnDateHint.
  ///
  /// In en, this message translates to:
  /// **'The return-to-work date must be after your last leave day.'**
  String get leaveReturnDateHint;

  /// No description provided for @leaveMaxDaysHint.
  ///
  /// In en, this message translates to:
  /// **'This leave type allows at most {days} days per request.'**
  String leaveMaxDaysHint(String days);

  /// No description provided for @leaveEditAction.
  ///
  /// In en, this message translates to:
  /// **'Edit request'**
  String get leaveEditAction;

  /// No description provided for @leaveCancelAction.
  ///
  /// In en, this message translates to:
  /// **'Cancel request'**
  String get leaveCancelAction;

  /// No description provided for @leaveCancelConfirm.
  ///
  /// In en, this message translates to:
  /// **'Cancel this leave request? The reserved days go back to your balance.'**
  String get leaveCancelConfirm;

  /// No description provided for @leaveRequestUpdated.
  ///
  /// In en, this message translates to:
  /// **'Leave request updated'**
  String get leaveRequestUpdated;

  /// No description provided for @leaveRequestCancelled.
  ///
  /// In en, this message translates to:
  /// **'Leave request cancelled'**
  String get leaveRequestCancelled;

  /// No description provided for @leaveRequestCancelFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t cancel the request.'**
  String get leaveRequestCancelFailed;

  /// No description provided for @leaveRejectReasonTitle.
  ///
  /// In en, this message translates to:
  /// **'Reason for rejection'**
  String get leaveRejectReasonTitle;

  /// No description provided for @leaveRejectReasonHint.
  ///
  /// In en, this message translates to:
  /// **'Let the employee know why'**
  String get leaveRejectReasonHint;

  /// No description provided for @leaveRejectReasonSubmit.
  ///
  /// In en, this message translates to:
  /// **'Reject'**
  String get leaveRejectReasonSubmit;

  /// No description provided for @leaveStepRefreshed.
  ///
  /// In en, this message translates to:
  /// **'Someone else just acted on this request — please review it again.'**
  String get leaveStepRefreshed;

  /// No description provided for @leaveDetailTitle.
  ///
  /// In en, this message translates to:
  /// **'Leave details'**
  String get leaveDetailTitle;

  /// No description provided for @leaveApprovalChainLabel.
  ///
  /// In en, this message translates to:
  /// **'Approval progress'**
  String get leaveApprovalChainLabel;

  /// No description provided for @leaveApproverNoteLabel.
  ///
  /// In en, this message translates to:
  /// **'Note'**
  String get leaveApproverNoteLabel;

  /// No description provided for @leaveAttachmentsLabel.
  ///
  /// In en, this message translates to:
  /// **'Attachments'**
  String get leaveAttachmentsLabel;

  /// No description provided for @leavePendingRequestExists.
  ///
  /// In en, this message translates to:
  /// **'You already have a leave request awaiting approval. Wait for it to be resolved first.'**
  String get leavePendingRequestExists;

  /// No description provided for @leaveOverlapping.
  ///
  /// In en, this message translates to:
  /// **'Those dates overlap with another leave request.'**
  String get leaveOverlapping;

  /// No description provided for @leaveInsufficientBalance.
  ///
  /// In en, this message translates to:
  /// **'You don\'t have enough leave balance for those dates.'**
  String get leaveInsufficientBalance;

  /// No description provided for @leaveStepChanged.
  ///
  /// In en, this message translates to:
  /// **'This request was just updated — please review it again.'**
  String get leaveStepChanged;

  /// No description provided for @leaveNotApprover.
  ///
  /// In en, this message translates to:
  /// **'You can\'t approve this step.'**
  String get leaveNotApprover;

  /// No description provided for @leaveInvalidStatus.
  ///
  /// In en, this message translates to:
  /// **'This request can no longer be changed.'**
  String get leaveInvalidStatus;

  /// No description provided for @leaveEmployeeNotFound.
  ///
  /// In en, this message translates to:
  /// **'Your account isn\'t linked to an employee record.'**
  String get leaveEmployeeNotFound;

  /// No description provided for @leaveTypePickerTitle.
  ///
  /// In en, this message translates to:
  /// **'Select leave type'**
  String get leaveTypePickerTitle;

  /// No description provided for @leaveTypeSearchHint.
  ///
  /// In en, this message translates to:
  /// **'Search'**
  String get leaveTypeSearchHint;

  /// No description provided for @leaveTypeSearchEmpty.
  ///
  /// In en, this message translates to:
  /// **'No matching leave types'**
  String get leaveTypeSearchEmpty;

  /// No description provided for @timeCorrectionTitle.
  ///
  /// In en, this message translates to:
  /// **'Time Correction'**
  String get timeCorrectionTitle;

  /// No description provided for @timeCorrectionNoticeTitle.
  ///
  /// In en, this message translates to:
  /// **'System notice'**
  String get timeCorrectionNoticeTitle;

  /// No description provided for @timeCorrectionNoticeBody.
  ///
  /// In en, this message translates to:
  /// **'Your request will be sent to your manager for approval.'**
  String get timeCorrectionNoticeBody;

  /// No description provided for @timeCorrectionDateLabel.
  ///
  /// In en, this message translates to:
  /// **'Date to correct'**
  String get timeCorrectionDateLabel;

  /// No description provided for @timeCorrectionTypeLabel.
  ///
  /// In en, this message translates to:
  /// **'Correction type'**
  String get timeCorrectionTypeLabel;

  /// No description provided for @timeCorrectionTypeForgotIn.
  ///
  /// In en, this message translates to:
  /// **'Missed clock-in'**
  String get timeCorrectionTypeForgotIn;

  /// No description provided for @timeCorrectionTypeForgotOut.
  ///
  /// In en, this message translates to:
  /// **'Missed clock-out'**
  String get timeCorrectionTypeForgotOut;

  /// No description provided for @timeCorrectionTypeBoth.
  ///
  /// In en, this message translates to:
  /// **'Both (in & out)'**
  String get timeCorrectionTypeBoth;

  /// No description provided for @timeCorrectionTypeWrongTime.
  ///
  /// In en, this message translates to:
  /// **'Wrong time'**
  String get timeCorrectionTypeWrongTime;

  /// No description provided for @timeCorrectionShiftLabel.
  ///
  /// In en, this message translates to:
  /// **'Related shift'**
  String get timeCorrectionShiftLabel;

  /// No description provided for @timeCorrectionClockInLabel.
  ///
  /// In en, this message translates to:
  /// **'Corrected clock-in'**
  String get timeCorrectionClockInLabel;

  /// No description provided for @timeCorrectionClockOutLabel.
  ///
  /// In en, this message translates to:
  /// **'Corrected clock-out'**
  String get timeCorrectionClockOutLabel;

  /// No description provided for @timeCorrectionMorning.
  ///
  /// In en, this message translates to:
  /// **'morning'**
  String get timeCorrectionMorning;

  /// No description provided for @timeCorrectionAfternoon.
  ///
  /// In en, this message translates to:
  /// **'afternoon'**
  String get timeCorrectionAfternoon;

  /// No description provided for @timeCorrectionEvening.
  ///
  /// In en, this message translates to:
  /// **'evening'**
  String get timeCorrectionEvening;

  /// No description provided for @timeCorrectionInvalidTimes.
  ///
  /// In en, this message translates to:
  /// **'Clock-out must be after clock-in.'**
  String get timeCorrectionInvalidTimes;

  /// No description provided for @timeCorrectionReasonLabel.
  ///
  /// In en, this message translates to:
  /// **'Reason / details'**
  String get timeCorrectionReasonLabel;

  /// No description provided for @timeCorrectionReasonHint.
  ///
  /// In en, this message translates to:
  /// **'Describe what happened'**
  String get timeCorrectionReasonHint;

  /// No description provided for @timeCorrectionAttachmentLabel.
  ///
  /// In en, this message translates to:
  /// **'File or photo'**
  String get timeCorrectionAttachmentLabel;

  /// No description provided for @timeCorrectionUploadTitle.
  ///
  /// In en, this message translates to:
  /// **'Tap to upload or take a photo of your evidence'**
  String get timeCorrectionUploadTitle;

  /// No description provided for @timeCorrectionUploadHint.
  ///
  /// In en, this message translates to:
  /// **'Request form photos or evidence: JPG, PNG, PDF\n(max 5MB)'**
  String get timeCorrectionUploadHint;

  /// No description provided for @timeCorrectionTakePhoto.
  ///
  /// In en, this message translates to:
  /// **'Take photo'**
  String get timeCorrectionTakePhoto;

  /// No description provided for @timeCorrectionChooseFile.
  ///
  /// In en, this message translates to:
  /// **'Choose file'**
  String get timeCorrectionChooseFile;

  /// No description provided for @timeCorrectionFileTooLarge.
  ///
  /// In en, this message translates to:
  /// **'The file is larger than 5MB.'**
  String get timeCorrectionFileTooLarge;

  /// No description provided for @timeCorrectionSubmit.
  ///
  /// In en, this message translates to:
  /// **'Submit correction'**
  String get timeCorrectionSubmit;

  /// No description provided for @timeCorrectionNoShift.
  ///
  /// In en, this message translates to:
  /// **'No shift is assigned to you yet.'**
  String get timeCorrectionNoShift;

  /// No description provided for @timeCorrectionPickSegment.
  ///
  /// In en, this message translates to:
  /// **'Select a shift segment'**
  String get timeCorrectionPickSegment;

  /// No description provided for @timeCorrectionDateInFuture.
  ///
  /// In en, this message translates to:
  /// **'The date can\'t be in the future.'**
  String get timeCorrectionDateInFuture;

  /// No description provided for @timeCorrectionDateTooOld.
  ///
  /// In en, this message translates to:
  /// **'You can only correct the last {days} days.'**
  String timeCorrectionDateTooOld(int days);

  /// No description provided for @timeCorrectionShiftRequired.
  ///
  /// In en, this message translates to:
  /// **'No shift is assigned to you, so a correction can\'t be filed.'**
  String get timeCorrectionShiftRequired;

  /// No description provided for @timeCorrectionTimeRequired.
  ///
  /// In en, this message translates to:
  /// **'Please pick the corrected time.'**
  String get timeCorrectionTimeRequired;

  /// No description provided for @timeCorrectionReasonRequired.
  ///
  /// In en, this message translates to:
  /// **'Please enter a reason.'**
  String get timeCorrectionReasonRequired;

  /// No description provided for @timeCorrectionReasonTooLong.
  ///
  /// In en, this message translates to:
  /// **'The reason can be at most {max} characters.'**
  String timeCorrectionReasonTooLong(int max);

  /// No description provided for @timeCorrectionSubmitSuccess.
  ///
  /// In en, this message translates to:
  /// **'Correction request submitted'**
  String get timeCorrectionSubmitSuccess;

  /// No description provided for @cameraUnavailable.
  ///
  /// In en, this message translates to:
  /// **'No camera was found on this device.'**
  String get cameraUnavailable;

  /// No description provided for @cameraPermissionDenied.
  ///
  /// In en, this message translates to:
  /// **'Allow camera access in Settings to take a photo.'**
  String get cameraPermissionDenied;

  /// No description provided for @cameraCaptureFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t take the photo. Please try again.'**
  String get cameraCaptureFailed;

  /// No description provided for @cameraRetake.
  ///
  /// In en, this message translates to:
  /// **'Retake'**
  String get cameraRetake;

  /// No description provided for @cameraUsePhoto.
  ///
  /// In en, this message translates to:
  /// **'Use photo'**
  String get cameraUsePhoto;

  /// No description provided for @timeCorrectionHistoryMenu.
  ///
  /// In en, this message translates to:
  /// **'Time Correction History'**
  String get timeCorrectionHistoryMenu;

  /// No description provided for @timeCorrectionHistoryTitle.
  ///
  /// In en, this message translates to:
  /// **'Time Correction History'**
  String get timeCorrectionHistoryTitle;

  /// No description provided for @timeCorrectionSummaryTotal.
  ///
  /// In en, this message translates to:
  /// **'Total'**
  String get timeCorrectionSummaryTotal;

  /// No description provided for @timeCorrectionSummaryTotalUnit.
  ///
  /// In en, this message translates to:
  /// **'items'**
  String get timeCorrectionSummaryTotalUnit;

  /// No description provided for @timeCorrectionSummaryPending.
  ///
  /// In en, this message translates to:
  /// **'Awaiting review'**
  String get timeCorrectionSummaryPending;

  /// No description provided for @timeCorrectionSummaryPendingUnit.
  ///
  /// In en, this message translates to:
  /// **'pending'**
  String get timeCorrectionSummaryPendingUnit;

  /// No description provided for @timeCorrectionSummaryApproved.
  ///
  /// In en, this message translates to:
  /// **'Approved'**
  String get timeCorrectionSummaryApproved;

  /// No description provided for @timeCorrectionSummaryApprovedUnit.
  ///
  /// In en, this message translates to:
  /// **'done'**
  String get timeCorrectionSummaryApprovedUnit;

  /// No description provided for @timeCorrectionFilterAll.
  ///
  /// In en, this message translates to:
  /// **'All ({count})'**
  String timeCorrectionFilterAll(int count);

  /// No description provided for @timeCorrectionFilterPending.
  ///
  /// In en, this message translates to:
  /// **'Pending ({count})'**
  String timeCorrectionFilterPending(int count);

  /// No description provided for @timeCorrectionFilterApproved.
  ///
  /// In en, this message translates to:
  /// **'Approved ({count})'**
  String timeCorrectionFilterApproved(int count);

  /// No description provided for @timeCorrectionFilterRejected.
  ///
  /// In en, this message translates to:
  /// **'Rejected ({count})'**
  String timeCorrectionFilterRejected(int count);

  /// No description provided for @timeCorrectionStatusPending.
  ///
  /// In en, this message translates to:
  /// **'Awaiting approval'**
  String get timeCorrectionStatusPending;

  /// No description provided for @timeCorrectionStatusApproved.
  ///
  /// In en, this message translates to:
  /// **'Approved'**
  String get timeCorrectionStatusApproved;

  /// No description provided for @timeCorrectionStatusRejected.
  ///
  /// In en, this message translates to:
  /// **'Rejected'**
  String get timeCorrectionStatusRejected;

  /// No description provided for @timeCorrectionClockInAt.
  ///
  /// In en, this message translates to:
  /// **'In {time}'**
  String timeCorrectionClockInAt(String time);

  /// No description provided for @timeCorrectionClockOutAt.
  ///
  /// In en, this message translates to:
  /// **'Out {time}'**
  String timeCorrectionClockOutAt(String time);

  /// No description provided for @timeCorrectionHistoryEmpty.
  ///
  /// In en, this message translates to:
  /// **'No correction requests'**
  String get timeCorrectionHistoryEmpty;

  /// No description provided for @timeCorrectionNewRequestTitle.
  ///
  /// In en, this message translates to:
  /// **'New request'**
  String get timeCorrectionNewRequestTitle;

  /// No description provided for @timeCorrectionNewRequestSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Request a clock-in/out time correction'**
  String get timeCorrectionNewRequestSubtitle;

  /// No description provided for @timeCorrectionHistoryLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not load your correction requests.'**
  String get timeCorrectionHistoryLoadFailed;

  /// No description provided for @timeCorrectionStatusCancelled.
  ///
  /// In en, this message translates to:
  /// **'Cancelled'**
  String get timeCorrectionStatusCancelled;

  /// No description provided for @timeCorrectionDetailTitle.
  ///
  /// In en, this message translates to:
  /// **'Request Details'**
  String get timeCorrectionDetailTitle;

  /// No description provided for @timeCorrectionDetailLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not load this request.'**
  String get timeCorrectionDetailLoadFailed;

  /// No description provided for @timeCorrectionSubmittedOn.
  ///
  /// In en, this message translates to:
  /// **'Submitted: {date}'**
  String timeCorrectionSubmittedOn(String date);

  /// No description provided for @timeCorrectionRequestDateLabel.
  ///
  /// In en, this message translates to:
  /// **'Request date'**
  String get timeCorrectionRequestDateLabel;

  /// No description provided for @timeCorrectionDetailsSection.
  ///
  /// In en, this message translates to:
  /// **'Correction details'**
  String get timeCorrectionDetailsSection;

  /// No description provided for @timeCorrectionRequestedIn.
  ///
  /// In en, this message translates to:
  /// **'Clock in (Requested)'**
  String get timeCorrectionRequestedIn;

  /// No description provided for @timeCorrectionRequestedOut.
  ///
  /// In en, this message translates to:
  /// **'Clock out (Requested)'**
  String get timeCorrectionRequestedOut;

  /// No description provided for @timeCorrectionNormalTime.
  ///
  /// In en, this message translates to:
  /// **'Normal: {time}'**
  String timeCorrectionNormalTime(String time);

  /// No description provided for @timeCorrectionTotalHours.
  ///
  /// In en, this message translates to:
  /// **'Total corrected hours:'**
  String get timeCorrectionTotalHours;

  /// No description provided for @timeCorrectionHoursValue.
  ///
  /// In en, this message translates to:
  /// **'{hours} h'**
  String timeCorrectionHoursValue(String hours);

  /// No description provided for @timeCorrectionShiftGroup.
  ///
  /// In en, this message translates to:
  /// **'Shift group (SHIFT)'**
  String get timeCorrectionShiftGroup;

  /// No description provided for @timeCorrectionOtEligible.
  ///
  /// In en, this message translates to:
  /// **'OT Eligible'**
  String get timeCorrectionOtEligible;

  /// No description provided for @timeCorrectionShiftBreak.
  ///
  /// In en, this message translates to:
  /// **'{hours} ({minutes} min break)'**
  String timeCorrectionShiftBreak(String hours, int minutes);

  /// No description provided for @timeCorrectionShiftType.
  ///
  /// In en, this message translates to:
  /// **'Type: {type}'**
  String timeCorrectionShiftType(String type);

  /// No description provided for @timeCorrectionReasonSection.
  ///
  /// In en, this message translates to:
  /// **'Reason'**
  String get timeCorrectionReasonSection;

  /// No description provided for @timeCorrectionAttachmentsSection.
  ///
  /// In en, this message translates to:
  /// **'Attachments'**
  String get timeCorrectionAttachmentsSection;

  /// No description provided for @timeCorrectionFileCount.
  ///
  /// In en, this message translates to:
  /// **'{count} file(s)'**
  String timeCorrectionFileCount(int count);

  /// No description provided for @timeCorrectionEvidencePhoto.
  ///
  /// In en, this message translates to:
  /// **'Evidence photo'**
  String get timeCorrectionEvidencePhoto;

  /// No description provided for @timeCorrectionEvidenceDocument.
  ///
  /// In en, this message translates to:
  /// **'Evidence document'**
  String get timeCorrectionEvidenceDocument;

  /// No description provided for @timeCorrectionWorkflowSection.
  ///
  /// In en, this message translates to:
  /// **'Approval Workflow'**
  String get timeCorrectionWorkflowSection;

  /// No description provided for @timeCorrectionStepOf.
  ///
  /// In en, this message translates to:
  /// **'Step {current} of {total}'**
  String timeCorrectionStepOf(int current, int total);

  /// No description provided for @timeCorrectionRoleDeptHead.
  ///
  /// In en, this message translates to:
  /// **'Department Head'**
  String get timeCorrectionRoleDeptHead;

  /// No description provided for @timeCorrectionRoleHr.
  ///
  /// In en, this message translates to:
  /// **'Human Resources (HR)'**
  String get timeCorrectionRoleHr;

  /// No description provided for @timeCorrectionRoleOther.
  ///
  /// In en, this message translates to:
  /// **'Approver'**
  String get timeCorrectionRoleOther;

  /// No description provided for @timeCorrectionStepReviewing.
  ///
  /// In en, this message translates to:
  /// **'Reviewing'**
  String get timeCorrectionStepReviewing;

  /// No description provided for @timeCorrectionStepWaitingFor.
  ///
  /// In en, this message translates to:
  /// **'Waiting for step {step}'**
  String timeCorrectionStepWaitingFor(int step);

  /// No description provided for @timeCorrectionStepApproved.
  ///
  /// In en, this message translates to:
  /// **'Approved'**
  String get timeCorrectionStepApproved;

  /// No description provided for @timeCorrectionStepRejected.
  ///
  /// In en, this message translates to:
  /// **'Rejected'**
  String get timeCorrectionStepRejected;

  /// No description provided for @timeCorrectionApproverUnassigned.
  ///
  /// In en, this message translates to:
  /// **'To be assigned'**
  String get timeCorrectionApproverUnassigned;

  /// No description provided for @timeCorrectionSentAt.
  ///
  /// In en, this message translates to:
  /// **'Sent: {time}'**
  String timeCorrectionSentAt(String time);

  /// No description provided for @timeCorrectionActedAt.
  ///
  /// In en, this message translates to:
  /// **'Decided: {time}'**
  String timeCorrectionActedAt(String time);

  /// No description provided for @timeCorrectionCancelAction.
  ///
  /// In en, this message translates to:
  /// **'Cancel Request'**
  String get timeCorrectionCancelAction;

  /// No description provided for @timeCorrectionCancelConfirm.
  ///
  /// In en, this message translates to:
  /// **'Cancel this time correction request?'**
  String get timeCorrectionCancelConfirm;

  /// No description provided for @timeCorrectionCancelled.
  ///
  /// In en, this message translates to:
  /// **'Request cancelled'**
  String get timeCorrectionCancelled;

  /// No description provided for @timeCorrectionCancelFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t cancel the request.'**
  String get timeCorrectionCancelFailed;

  /// No description provided for @timeCorrectionContactNote.
  ///
  /// In en, this message translates to:
  /// **'Questions? Contact your department head or HR directly.'**
  String get timeCorrectionContactNote;

  /// No description provided for @timeCorrectionAttachmentSaved.
  ///
  /// In en, this message translates to:
  /// **'File saved'**
  String get timeCorrectionAttachmentSaved;

  /// No description provided for @timeCorrectionAttachmentSaveFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t download the file.'**
  String get timeCorrectionAttachmentSaveFailed;

  /// No description provided for @timeCorrectionApprovalsMenu.
  ///
  /// In en, this message translates to:
  /// **'Approve Time Corrections'**
  String get timeCorrectionApprovalsMenu;

  /// No description provided for @timeCorrectionApprovalStatusPending.
  ///
  /// In en, this message translates to:
  /// **'Awaiting review'**
  String get timeCorrectionApprovalStatusPending;

  /// No description provided for @timeCorrectionApprovalDepartment.
  ///
  /// In en, this message translates to:
  /// **'Department: {name}'**
  String timeCorrectionApprovalDepartment(String name);

  /// No description provided for @timeCorrectionApprovalShift.
  ///
  /// In en, this message translates to:
  /// **'Shift {name} ({hours})'**
  String timeCorrectionApprovalShift(String name, String hours);

  /// No description provided for @timeCorrectionApprovalTypeMissingIn.
  ///
  /// In en, this message translates to:
  /// **'Missing In'**
  String get timeCorrectionApprovalTypeMissingIn;

  /// No description provided for @timeCorrectionApprovalTypeMissingOut.
  ///
  /// In en, this message translates to:
  /// **'Missing Out'**
  String get timeCorrectionApprovalTypeMissingOut;

  /// No description provided for @timeCorrectionApprovalTypeBoth.
  ///
  /// In en, this message translates to:
  /// **'Both in & out'**
  String get timeCorrectionApprovalTypeBoth;

  /// No description provided for @timeCorrectionApprovalTypeWrongTime.
  ///
  /// In en, this message translates to:
  /// **'Wrong time'**
  String get timeCorrectionApprovalTypeWrongTime;

  /// No description provided for @timeCorrectionApprovalClockIn.
  ///
  /// In en, this message translates to:
  /// **'Clock in (In)'**
  String get timeCorrectionApprovalClockIn;

  /// No description provided for @timeCorrectionApprovalClockOut.
  ///
  /// In en, this message translates to:
  /// **'Clock out (Out)'**
  String get timeCorrectionApprovalClockOut;

  /// No description provided for @timeCorrectionApprovalNewIn.
  ///
  /// In en, this message translates to:
  /// **'Requested in (New In)'**
  String get timeCorrectionApprovalNewIn;

  /// No description provided for @timeCorrectionApprovalNewOut.
  ///
  /// In en, this message translates to:
  /// **'Requested out (New Out)'**
  String get timeCorrectionApprovalNewOut;

  /// No description provided for @timeCorrectionApprovalReason.
  ///
  /// In en, this message translates to:
  /// **'Reason:'**
  String get timeCorrectionApprovalReason;

  /// No description provided for @timeCorrectionApprovalNoAttachment.
  ///
  /// In en, this message translates to:
  /// **'No attachment'**
  String get timeCorrectionApprovalNoAttachment;

  /// No description provided for @timeCorrectionApprovalAttachmentSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Attached evidence'**
  String get timeCorrectionApprovalAttachmentSubtitle;

  /// No description provided for @timeCorrectionApprovalViewImage.
  ///
  /// In en, this message translates to:
  /// **'View'**
  String get timeCorrectionApprovalViewImage;

  /// No description provided for @timeCorrectionApprovalApprove.
  ///
  /// In en, this message translates to:
  /// **'Approve'**
  String get timeCorrectionApprovalApprove;

  /// No description provided for @timeCorrectionApprovalReject.
  ///
  /// In en, this message translates to:
  /// **'Reject'**
  String get timeCorrectionApprovalReject;

  /// No description provided for @timeCorrectionApprovalsLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t load the correction requests.'**
  String get timeCorrectionApprovalsLoadFailed;

  /// No description provided for @approvalsMenu.
  ///
  /// In en, this message translates to:
  /// **'Approvals'**
  String get approvalsMenu;

  /// No description provided for @apprApproveConfirmTitle.
  ///
  /// In en, this message translates to:
  /// **'Approve this request?'**
  String get apprApproveConfirmTitle;

  /// No description provided for @apprApproveNoteHint.
  ///
  /// In en, this message translates to:
  /// **'Note (optional)'**
  String get apprApproveNoteHint;

  /// No description provided for @apprApproveLastStepHint.
  ///
  /// In en, this message translates to:
  /// **'This is the last step: the days come off the balance now.'**
  String get apprApproveLastStepHint;

  /// No description provided for @apprApprovedToast.
  ///
  /// In en, this message translates to:
  /// **'Approved'**
  String get apprApprovedToast;

  /// No description provided for @apprRejectedToast.
  ///
  /// In en, this message translates to:
  /// **'Rejected'**
  String get apprRejectedToast;

  /// No description provided for @apprRequestNotFound.
  ///
  /// In en, this message translates to:
  /// **'This request is not available'**
  String get apprRequestNotFound;

  /// No description provided for @apprSectionTeam.
  ///
  /// In en, this message translates to:
  /// **'My team'**
  String get apprSectionTeam;

  /// No description provided for @apprTeamLeave.
  ///
  /// In en, this message translates to:
  /// **'Leave'**
  String get apprTeamLeave;

  /// No description provided for @apprTeamCorrections.
  ///
  /// In en, this message translates to:
  /// **'Forgot to scan'**
  String get apprTeamCorrections;

  /// No description provided for @apprTeamEmpty.
  ///
  /// In en, this message translates to:
  /// **'No requests from your team'**
  String get apprTeamEmpty;

  /// No description provided for @apprReasonRequired.
  ///
  /// In en, this message translates to:
  /// **'Write a reason'**
  String get apprReasonRequired;

  /// No description provided for @otApprovedToast.
  ///
  /// In en, this message translates to:
  /// **'OT approved'**
  String get otApprovedToast;

  /// No description provided for @otRejectedToast.
  ///
  /// In en, this message translates to:
  /// **'OT rejected'**
  String get otRejectedToast;

  /// No description provided for @otCancelApprovedAction.
  ///
  /// In en, this message translates to:
  /// **'Cancel this OT'**
  String get otCancelApprovedAction;

  /// No description provided for @otCancelApprovedConfirm.
  ///
  /// In en, this message translates to:
  /// **'Cancel this approved OT? The employee is told.'**
  String get otCancelApprovedConfirm;

  /// No description provided for @apprSectionOt.
  ///
  /// In en, this message translates to:
  /// **'OT'**
  String get apprSectionOt;

  /// No description provided for @apprOtWaitingEmpty.
  ///
  /// In en, this message translates to:
  /// **'No OT is waiting for you'**
  String get apprOtWaitingEmpty;

  /// No description provided for @apprWaitingHours.
  ///
  /// In en, this message translates to:
  /// **'Waiting {hours} h'**
  String apprWaitingHours(int hours);

  /// No description provided for @apprAlreadyDecided.
  ///
  /// In en, this message translates to:
  /// **'Someone already decided this request'**
  String get apprAlreadyDecided;

  /// No description provided for @apprCannotDecideOwn.
  ///
  /// In en, this message translates to:
  /// **'You can\'t decide your own request'**
  String get apprCannotDecideOwn;

  /// No description provided for @apprAnotherApprover.
  ///
  /// In en, this message translates to:
  /// **'Another approver must decide this step'**
  String get apprAnotherApprover;

  /// No description provided for @apprApproveCheckinFirst.
  ///
  /// In en, this message translates to:
  /// **'Approve this person\'s check-in first'**
  String get apprApproveCheckinFirst;

  /// No description provided for @apprCheckinNotApproved.
  ///
  /// In en, this message translates to:
  /// **'The check-in was rejected or cancelled; this can only be rejected'**
  String get apprCheckinNotApproved;

  /// No description provided for @apprEmployeeLabel.
  ///
  /// In en, this message translates to:
  /// **'Employee'**
  String get apprEmployeeLabel;

  /// No description provided for @uploadTakePhoto.
  ///
  /// In en, this message translates to:
  /// **'Take a photo'**
  String get uploadTakePhoto;

  /// No description provided for @uploadPickPhoto.
  ///
  /// In en, this message translates to:
  /// **'Choose from photos'**
  String get uploadPickPhoto;

  /// No description provided for @uploadPickFile.
  ///
  /// In en, this message translates to:
  /// **'Choose a file'**
  String get uploadPickFile;

  /// No description provided for @uploadInProgress.
  ///
  /// In en, this message translates to:
  /// **'Uploading…'**
  String get uploadInProgress;

  /// No description provided for @uploadFileTooLarge.
  ///
  /// In en, this message translates to:
  /// **'The file is over 5 MB'**
  String get uploadFileTooLarge;

  /// No description provided for @uploadInvalidFile.
  ///
  /// In en, this message translates to:
  /// **'Could not read the file; choose it again'**
  String get uploadInvalidFile;

  /// No description provided for @uploadStorageUnavailable.
  ///
  /// In en, this message translates to:
  /// **'File upload is not available; contact HR'**
  String get uploadStorageUnavailable;

  /// No description provided for @uploadPermissionDenied.
  ///
  /// In en, this message translates to:
  /// **'Allow the App to use the camera or photos in the phone\'s settings'**
  String get uploadPermissionDenied;

  /// No description provided for @approvalsLeaveTab.
  ///
  /// In en, this message translates to:
  /// **'Leave'**
  String get approvalsLeaveTab;

  /// No description provided for @approvalsTimeCorrectionTab.
  ///
  /// In en, this message translates to:
  /// **'Forgot to scan'**
  String get approvalsTimeCorrectionTab;

  /// No description provided for @offsiteTitle.
  ///
  /// In en, this message translates to:
  /// **'Off-site Clock-in'**
  String get offsiteTitle;

  /// No description provided for @offsiteNoticeTitle.
  ///
  /// In en, this message translates to:
  /// **'Clocking in outside the work area'**
  String get offsiteNoticeTitle;

  /// No description provided for @offsiteNoticeBody.
  ///
  /// In en, this message translates to:
  /// **'Your position is outside every work area. Attach a photo and a reason: if you are cleared for off-site work your punch is recorded at once, otherwise HR reviews the request first.'**
  String get offsiteNoticeBody;

  /// No description provided for @offsiteMethodLabel.
  ///
  /// In en, this message translates to:
  /// **'Clock-in type'**
  String get offsiteMethodLabel;

  /// No description provided for @offsiteMethodCheckIn.
  ///
  /// In en, this message translates to:
  /// **'Clock in'**
  String get offsiteMethodCheckIn;

  /// No description provided for @offsiteMethodCheckOut.
  ///
  /// In en, this message translates to:
  /// **'Clock out'**
  String get offsiteMethodCheckOut;

  /// No description provided for @offsiteLocationLabel.
  ///
  /// In en, this message translates to:
  /// **'Your position'**
  String get offsiteLocationLabel;

  /// No description provided for @offsiteLocating.
  ///
  /// In en, this message translates to:
  /// **'Reading your position…'**
  String get offsiteLocating;

  /// No description provided for @offsiteAccuracy.
  ///
  /// In en, this message translates to:
  /// **'Accurate to about {metres} m'**
  String offsiteAccuracy(int metres);

  /// No description provided for @offsiteReasonLabel.
  ///
  /// In en, this message translates to:
  /// **'Reason'**
  String get offsiteReasonLabel;

  /// No description provided for @offsiteReasonHint.
  ///
  /// In en, this message translates to:
  /// **'Why are you clocking in from outside the work area?'**
  String get offsiteReasonHint;

  /// No description provided for @offsiteReasonRequired.
  ///
  /// In en, this message translates to:
  /// **'Please enter a reason.'**
  String get offsiteReasonRequired;

  /// No description provided for @offsiteReasonTooLong.
  ///
  /// In en, this message translates to:
  /// **'The reason can be at most {max} characters.'**
  String offsiteReasonTooLong(int max);

  /// No description provided for @offsitePhotoLabel.
  ///
  /// In en, this message translates to:
  /// **'Photo'**
  String get offsitePhotoLabel;

  /// No description provided for @offsitePhotoTitle.
  ///
  /// In en, this message translates to:
  /// **'Tap to take a photo of where you are'**
  String get offsitePhotoTitle;

  /// No description provided for @offsitePhotoHint.
  ///
  /// In en, this message translates to:
  /// **'A photo is required: JPG, PNG, HEIC or WEBP\n(max 5MB)'**
  String get offsitePhotoHint;

  /// No description provided for @offsitePhotoRequired.
  ///
  /// In en, this message translates to:
  /// **'Please attach a photo.'**
  String get offsitePhotoRequired;

  /// No description provided for @offsiteSubmit.
  ///
  /// In en, this message translates to:
  /// **'Send request'**
  String get offsiteSubmit;

  /// No description provided for @offsiteSubmitApproved.
  ///
  /// In en, this message translates to:
  /// **'Off-site clock-in recorded'**
  String get offsiteSubmitApproved;

  /// No description provided for @offsiteSubmitPending.
  ///
  /// In en, this message translates to:
  /// **'Request sent — waiting for approval'**
  String get offsiteSubmitPending;

  /// No description provided for @ruleOutsideWorkArea.
  ///
  /// In en, this message translates to:
  /// **'You are outside every work area, so this punch was not accepted.'**
  String get ruleOutsideWorkArea;

  /// No description provided for @ruleOffsiteRequestExists.
  ///
  /// In en, this message translates to:
  /// **'You already have an off-site request for this session. Please wait for the decision.'**
  String get ruleOffsiteRequestExists;

  /// No description provided for @ruleTooEarlyCheckin.
  ///
  /// In en, this message translates to:
  /// **'It isn\'t time to clock in yet.'**
  String get ruleTooEarlyCheckin;

  /// No description provided for @ruleTooEarlyCheckinAt.
  ///
  /// In en, this message translates to:
  /// **'It isn\'t time to clock in yet — clock-in opens at {time}.'**
  String ruleTooEarlyCheckinAt(String time);

  /// No description provided for @approvalsOffsiteTab.
  ///
  /// In en, this message translates to:
  /// **'Off-site scans'**
  String get approvalsOffsiteTab;

  /// No description provided for @offsiteHistoryEmpty.
  ///
  /// In en, this message translates to:
  /// **'No off-site clock-in requests'**
  String get offsiteHistoryEmpty;

  /// No description provided for @attMyRequestsMenu.
  ///
  /// In en, this message translates to:
  /// **'My requests'**
  String get attMyRequestsMenu;

  /// No description provided for @attMyRequestsTitle.
  ///
  /// In en, this message translates to:
  /// **'My requests'**
  String get attMyRequestsTitle;

  /// No description provided for @attOffsiteTab.
  ///
  /// In en, this message translates to:
  /// **'Off-site scans'**
  String get attOffsiteTab;

  /// No description provided for @attView.
  ///
  /// In en, this message translates to:
  /// **'View'**
  String get attView;

  /// No description provided for @attCorrectionTab.
  ///
  /// In en, this message translates to:
  /// **'Forgot to scan'**
  String get attCorrectionTab;

  /// No description provided for @attCorrectionResult.
  ///
  /// In en, this message translates to:
  /// **'After the correction'**
  String get attCorrectionResult;

  /// No description provided for @attCorrectionRequested.
  ///
  /// In en, this message translates to:
  /// **'Requested time'**
  String get attCorrectionRequested;

  /// No description provided for @attOffsiteDetailTitle.
  ///
  /// In en, this message translates to:
  /// **'Off-site scan request'**
  String get attOffsiteDetailTitle;

  /// No description provided for @attCheckinPendingApproval.
  ///
  /// In en, this message translates to:
  /// **'Your check-in is still waiting for approval'**
  String get attCheckinPendingApproval;

  /// No description provided for @offsiteHistoryLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not load your off-site clock-in requests.'**
  String get offsiteHistoryLoadFailed;

  /// No description provided for @offsiteOfferTitle.
  ///
  /// In en, this message translates to:
  /// **'Outside the work area'**
  String get offsiteOfferTitle;

  /// No description provided for @offsiteOfferClockIn.
  ///
  /// In en, this message translates to:
  /// **'You are outside every work area, so this clock-in was recorded but not accepted. Do you want to request an off-site clock-in from here?'**
  String get offsiteOfferClockIn;

  /// No description provided for @offsiteOfferClockOut.
  ///
  /// In en, this message translates to:
  /// **'You are outside every work area, so this clock-out was recorded but not accepted. Do you want to request an off-site clock-out from here?'**
  String get offsiteOfferClockOut;

  /// No description provided for @offsiteOfferRefusedClockIn.
  ///
  /// In en, this message translates to:
  /// **'You are outside every work area, so this clock-in was not accepted and nothing was recorded. Do you want to request an off-site clock-in from here?'**
  String get offsiteOfferRefusedClockIn;

  /// No description provided for @offsiteOfferRefusedClockOut.
  ///
  /// In en, this message translates to:
  /// **'You are outside every work area, so this clock-out was not accepted and nothing was recorded. Do you want to request an off-site clock-out from here?'**
  String get offsiteOfferRefusedClockOut;

  /// No description provided for @offsiteOfferConfirm.
  ///
  /// In en, this message translates to:
  /// **'Request off-site clock-in'**
  String get offsiteOfferConfirm;

  /// No description provided for @offsiteCancelAction.
  ///
  /// In en, this message translates to:
  /// **'Cancel request'**
  String get offsiteCancelAction;

  /// No description provided for @offsiteCancelConfirm.
  ///
  /// In en, this message translates to:
  /// **'Withdraw this off-site clock-in request? You will have to file the clock-in again.'**
  String get offsiteCancelConfirm;

  /// No description provided for @offsiteCancelled.
  ///
  /// In en, this message translates to:
  /// **'Request withdrawn'**
  String get offsiteCancelled;

  /// No description provided for @offsiteCannotCancel.
  ///
  /// In en, this message translates to:
  /// **'This request can no longer be withdrawn — it has already been decided.'**
  String get offsiteCannotCancel;

  /// No description provided for @offsiteApprovalScannedAt.
  ///
  /// In en, this message translates to:
  /// **'Clocked in at'**
  String get offsiteApprovalScannedAt;

  /// No description provided for @offsiteApprovalPosition.
  ///
  /// In en, this message translates to:
  /// **'Position'**
  String get offsiteApprovalPosition;

  /// No description provided for @offsiteApprovalNoFix.
  ///
  /// In en, this message translates to:
  /// **'No position'**
  String get offsiteApprovalNoFix;

  /// No description provided for @offsiteApprovalNoScanDate.
  ///
  /// In en, this message translates to:
  /// **'No clock-in date'**
  String get offsiteApprovalNoScanDate;

  /// No description provided for @offsiteApprovalsLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t load the off-site clock-in requests.'**
  String get offsiteApprovalsLoadFailed;

  /// No description provided for @offsiteApprovalsEmpty.
  ///
  /// In en, this message translates to:
  /// **'No off-site clock-in requests'**
  String get offsiteApprovalsEmpty;

  /// No description provided for @offsiteTooEarlyCheckin.
  ///
  /// In en, this message translates to:
  /// **'Approved, but it isn\'t time to clock in yet — the punch was not recorded.'**
  String get offsiteTooEarlyCheckin;

  /// No description provided for @errorWrongServer.
  ///
  /// In en, this message translates to:
  /// **'This App is connected to the wrong address. Please update the App.'**
  String get errorWrongServer;

  /// No description provided for @errorTenantNotFound.
  ///
  /// In en, this message translates to:
  /// **'This company was not found.'**
  String get errorTenantNotFound;

  /// No description provided for @errorTenantInactive.
  ///
  /// In en, this message translates to:
  /// **'Your company\'s account is switched off. Please contact HR.'**
  String get errorTenantInactive;

  /// No description provided for @errorTenantUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Your company\'s system is not ready. Please try again in a few minutes.'**
  String get errorTenantUnavailable;

  /// No description provided for @errorTenantMismatch.
  ///
  /// In en, this message translates to:
  /// **'This login belongs to another company. Please sign out and sign in again.'**
  String get errorTenantMismatch;

  /// No description provided for @errorModuleNotActive.
  ///
  /// In en, this message translates to:
  /// **'Your company has not turned this on.'**
  String get errorModuleNotActive;

  /// No description provided for @errorRateLimited.
  ///
  /// In en, this message translates to:
  /// **'Too many requests. Please wait a minute and try again.'**
  String get errorRateLimited;

  /// No description provided for @passwordChangedSignInAgain.
  ///
  /// In en, this message translates to:
  /// **'Password changed. Please sign in with your new password.'**
  String get passwordChangedSignInAgain;

  /// No description provided for @tooManyAttemptsWait.
  ///
  /// In en, this message translates to:
  /// **'Too many attempts. You can try again in {minutes} min.'**
  String tooManyAttemptsWait(int minutes);

  /// No description provided for @ruleClockOutBeforeClockInAt.
  ///
  /// In en, this message translates to:
  /// **'You clocked in at {time}. You can\'t clock out before that.'**
  String ruleClockOutBeforeClockInAt(String time);

  /// No description provided for @ruleClockOutBeforeClockIn.
  ///
  /// In en, this message translates to:
  /// **'You can\'t clock out before your clock-in time.'**
  String get ruleClockOutBeforeClockIn;

  /// No description provided for @ruleOtChanged.
  ///
  /// In en, this message translates to:
  /// **'Your OT just changed. Please try again.'**
  String get ruleOtChanged;

  /// No description provided for @ruleAfterCheckoutWindowAt.
  ///
  /// In en, this message translates to:
  /// **'The clock-out window has closed (it was open until {time}).'**
  String ruleAfterCheckoutWindowAt(String time);

  /// No description provided for @ruleOutsideShiftHoursAt.
  ///
  /// In en, this message translates to:
  /// **'Check-in has closed for today (the last shift ended at {time}).'**
  String ruleOutsideShiftHoursAt(String time);

  /// No description provided for @attendanceAbsentStatus.
  ///
  /// In en, this message translates to:
  /// **'Absent'**
  String get attendanceAbsentStatus;

  /// No description provided for @attendanceIncompleteStatus.
  ///
  /// In en, this message translates to:
  /// **'Incomplete'**
  String get attendanceIncompleteStatus;

  /// No description provided for @attendanceHalfDayStatus.
  ///
  /// In en, this message translates to:
  /// **'Half day'**
  String get attendanceHalfDayStatus;

  /// No description provided for @leaveDays.
  ///
  /// In en, this message translates to:
  /// **'Leave Days'**
  String get leaveDays;

  /// No description provided for @attWorkingDaysBase.
  ///
  /// In en, this message translates to:
  /// **'Out of {days} working days'**
  String attWorkingDaysBase(int days);

  /// No description provided for @attOvertimeTileLabel.
  ///
  /// In en, this message translates to:
  /// **'OT Hours'**
  String get attOvertimeTileLabel;

  /// No description provided for @attOvertimeHoursLine.
  ///
  /// In en, this message translates to:
  /// **'OT {hours} h'**
  String attOvertimeHoursLine(String hours);

  /// No description provided for @attSummaryLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not load attendance.'**
  String get attSummaryLoadFailed;

  /// No description provided for @profileLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not load your profile.'**
  String get profileLoadFailed;

  /// No description provided for @leaveModeRange.
  ///
  /// In en, this message translates to:
  /// **'Date range'**
  String get leaveModeRange;

  /// No description provided for @leaveModeSeparateDays.
  ///
  /// In en, this message translates to:
  /// **'Separate days'**
  String get leaveModeSeparateDays;

  /// No description provided for @leaveRangeSkipsDaysOff.
  ///
  /// In en, this message translates to:
  /// **'Company days off are not counted.'**
  String get leaveRangeSkipsDaysOff;

  /// No description provided for @leaveRangeCountByServer.
  ///
  /// In en, this message translates to:
  /// **'The server counts the days when you send.'**
  String get leaveRangeCountByServer;

  /// No description provided for @leaveDayOffLegend.
  ///
  /// In en, this message translates to:
  /// **'Company day off'**
  String get leaveDayOffLegend;

  /// No description provided for @leaveAllDaysOff.
  ///
  /// In en, this message translates to:
  /// **'Every day you picked is a day off.'**
  String get leaveAllDaysOff;

  /// No description provided for @leaveDayOffPicked.
  ///
  /// In en, this message translates to:
  /// **'{date} is a company day off. Remove it to send.'**
  String leaveDayOffPicked(String date);

  /// No description provided for @leaveDaysOffLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not load the company\'s days off.'**
  String get leaveDaysOffLoadFailed;

  /// No description provided for @leaveRangeSkipsHolidays.
  ///
  /// In en, this message translates to:
  /// **'Company days off and public holidays are not counted.'**
  String get leaveRangeSkipsHolidays;

  /// No description provided for @leaveHolidayLegend.
  ///
  /// In en, this message translates to:
  /// **'Public holiday'**
  String get leaveHolidayLegend;

  /// No description provided for @leaveHolidayPicked.
  ///
  /// In en, this message translates to:
  /// **'{date} is a public holiday. Remove it to send.'**
  String leaveHolidayPicked(String date);

  /// No description provided for @leaveHolidaysLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not load the public holidays.'**
  String get leaveHolidaysLoadFailed;

  /// No description provided for @leavePickRangeStart.
  ///
  /// In en, this message translates to:
  /// **'Pick the first day'**
  String get leavePickRangeStart;

  /// No description provided for @leavePickRangeEnd.
  ///
  /// In en, this message translates to:
  /// **'Pick the last day'**
  String get leavePickRangeEnd;

  /// No description provided for @leaveChanged.
  ///
  /// In en, this message translates to:
  /// **'This leave just changed. It has been reloaded; please check and try again.'**
  String get leaveChanged;

  /// No description provided for @leaveApprovalInsufficientBalance.
  ///
  /// In en, this message translates to:
  /// **'This employee does not have enough days left for this leave. HR must add days, or the request has to be rejected.'**
  String get leaveApprovalInsufficientBalance;

  /// No description provided for @leaveApprovalNoLongerWaiting.
  ///
  /// In en, this message translates to:
  /// **'This request is no longer waiting (someone decided it, or it was cancelled).'**
  String get leaveApprovalNoLongerWaiting;

  /// No description provided for @leaveRequestGone.
  ///
  /// In en, this message translates to:
  /// **'This request no longer exists, or you cannot view it.'**
  String get leaveRequestGone;

  /// No description provided for @leaveRequestPendingBanner.
  ///
  /// In en, this message translates to:
  /// **'You have a leave request waiting for approval. You can send a new one once it is decided.'**
  String get leaveRequestPendingBanner;

  /// No description provided for @leaveViewRequest.
  ///
  /// In en, this message translates to:
  /// **'View request'**
  String get leaveViewRequest;

  /// No description provided for @leaveCancelApprovedConfirm.
  ///
  /// In en, this message translates to:
  /// **'This leave is approved. Cancel it and return the days to your balance?'**
  String get leaveCancelApprovedConfirm;

  /// No description provided for @leaveRuleTypeInactive.
  ///
  /// In en, this message translates to:
  /// **'This leave type has been switched off. Please choose another.'**
  String get leaveRuleTypeInactive;

  /// No description provided for @leaveRuleTypeNotFound.
  ///
  /// In en, this message translates to:
  /// **'This leave type no longer exists. Please choose another.'**
  String get leaveRuleTypeNotFound;

  /// No description provided for @leaveRuleGenderNotAllowed.
  ///
  /// In en, this message translates to:
  /// **'This leave type is not available for your gender.'**
  String get leaveRuleGenderNotAllowed;

  /// No description provided for @leaveRuleGenderNotSet.
  ///
  /// In en, this message translates to:
  /// **'Your staff record has no gender set. Please ask HR to set it.'**
  String get leaveRuleGenderNotSet;

  /// No description provided for @leaveRuleNotYetAvailable.
  ///
  /// In en, this message translates to:
  /// **'You cannot use this leave type yet. Please ask HR.'**
  String get leaveRuleNotYetAvailable;

  /// No description provided for @leaveRuleNotYetAvailableFrom.
  ///
  /// In en, this message translates to:
  /// **'This leave type can be used for leave days from {date} onwards.'**
  String leaveRuleNotYetAvailableFrom(String date);

  /// No description provided for @leaveRuleHalfDayNotAllowed.
  ///
  /// In en, this message translates to:
  /// **'This leave type cannot be taken as a half day.'**
  String get leaveRuleHalfDayNotAllowed;

  /// No description provided for @leaveRuleNoticeTooShort.
  ///
  /// In en, this message translates to:
  /// **'This leave type must be requested further ahead.'**
  String get leaveRuleNoticeTooShort;

  /// No description provided for @leaveRuleNoticeTooShortBy.
  ///
  /// In en, this message translates to:
  /// **'This leave type needs {days} day(s) of notice. The earliest first day is {date}.'**
  String leaveRuleNoticeTooShortBy(String days, String date);

  /// No description provided for @leaveRuleTooLong.
  ///
  /// In en, this message translates to:
  /// **'This is more days in a row than this leave type allows. Days off in between count too.'**
  String get leaveRuleTooLong;

  /// No description provided for @leaveRuleTooLongBy.
  ///
  /// In en, this message translates to:
  /// **'This leave type allows at most {max} day(s) in a row. Days off in between count too.'**
  String leaveRuleTooLongBy(String max);

  /// No description provided for @leaveRuleSpanTooLong.
  ///
  /// In en, this message translates to:
  /// **'The first and last day of one request can be at most 1 year apart.'**
  String get leaveRuleSpanTooLong;

  /// No description provided for @leaveStartedContactHr.
  ///
  /// In en, this message translates to:
  /// **'This leave has started, so it cannot be cancelled in the App. To change it, contact HR.'**
  String get leaveStartedContactHr;

  /// No description provided for @listLoadMoreFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not load more.'**
  String get listLoadMoreFailed;

  /// No description provided for @leaveOwnRequestNoActions.
  ///
  /// In en, this message translates to:
  /// **'This is your own request. Someone else must decide it.'**
  String get leaveOwnRequestNoActions;

  /// No description provided for @leaveDecidedByMeApproved.
  ///
  /// In en, this message translates to:
  /// **'I approved'**
  String get leaveDecidedByMeApproved;

  /// No description provided for @leaveDecidedByMeRejected.
  ///
  /// In en, this message translates to:
  /// **'I rejected'**
  String get leaveDecidedByMeRejected;

  /// No description provided for @leaveWaitingForStep.
  ///
  /// In en, this message translates to:
  /// **'Waiting for {role}'**
  String leaveWaitingForStep(String role);

  /// No description provided for @salaryStatusApproved.
  ///
  /// In en, this message translates to:
  /// **'Approved'**
  String get salaryStatusApproved;

  /// No description provided for @salaryPaymentFailed.
  ///
  /// In en, this message translates to:
  /// **'Payment failed'**
  String get salaryPaymentFailed;

  /// No description provided for @salaryPaymentFailedContactHr.
  ///
  /// In en, this message translates to:
  /// **'The payment failed. Please contact HR.'**
  String get salaryPaymentFailedContactHr;

  /// No description provided for @payslipLineOvertime.
  ///
  /// In en, this message translates to:
  /// **'Overtime (OT)'**
  String get payslipLineOvertime;

  /// No description provided for @payslipLineLate.
  ///
  /// In en, this message translates to:
  /// **'Late arrival'**
  String get payslipLineLate;

  /// No description provided for @payslipLineAbsentLate.
  ///
  /// In en, this message translates to:
  /// **'Late past the limit (counted as a day)'**
  String get payslipLineAbsentLate;

  /// No description provided for @payslipLineEarlyOut.
  ///
  /// In en, this message translates to:
  /// **'Left early'**
  String get payslipLineEarlyOut;

  /// No description provided for @payslipLineMissedPart.
  ///
  /// In en, this message translates to:
  /// **'Missed part of a shift'**
  String get payslipLineMissedPart;

  /// No description provided for @payslipLineAbsence.
  ///
  /// In en, this message translates to:
  /// **'Absence'**
  String get payslipLineAbsence;

  /// No description provided for @payslipLineUnpaidLeave.
  ///
  /// In en, this message translates to:
  /// **'Unpaid leave'**
  String get payslipLineUnpaidLeave;

  /// No description provided for @payslipLineAttendanceSettlement.
  ///
  /// In en, this message translates to:
  /// **'Attendance settlement (earlier days)'**
  String get payslipLineAttendanceSettlement;

  /// No description provided for @payslipLineLoan.
  ///
  /// In en, this message translates to:
  /// **'Loan repayment'**
  String get payslipLineLoan;

  /// No description provided for @payslipCaptionHoursMinutes.
  ///
  /// In en, this message translates to:
  /// **'{h} h {m} min'**
  String payslipCaptionHoursMinutes(String h, String m);

  /// No description provided for @payslipCaptionMinutes.
  ///
  /// In en, this message translates to:
  /// **'{m} min'**
  String payslipCaptionMinutes(String m);

  /// No description provided for @payslipCaptionTimes.
  ///
  /// In en, this message translates to:
  /// **'{n} times'**
  String payslipCaptionTimes(String n);

  /// No description provided for @payslipCaptionDays.
  ///
  /// In en, this message translates to:
  /// **'{n} days'**
  String payslipCaptionDays(String n);

  /// No description provided for @payslipCaptionHours.
  ///
  /// In en, this message translates to:
  /// **'{n} hours'**
  String payslipCaptionHours(String n);

  /// No description provided for @payslipSectionAttendance.
  ///
  /// In en, this message translates to:
  /// **'Deductions — attendance'**
  String get payslipSectionAttendance;

  /// No description provided for @payslipSectionStatutory.
  ///
  /// In en, this message translates to:
  /// **'Deductions — by law'**
  String get payslipSectionStatutory;

  /// No description provided for @payslipSectionOther.
  ///
  /// In en, this message translates to:
  /// **'Other deductions'**
  String get payslipSectionOther;

  /// No description provided for @payslipNotAvailable.
  ///
  /// In en, this message translates to:
  /// **'This payslip is not available'**
  String get payslipNotAvailable;

  /// No description provided for @back.
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get back;

  /// No description provided for @payslipOtDetailsTitle.
  ///
  /// In en, this message translates to:
  /// **'OT details'**
  String get payslipOtDetailsTitle;

  /// No description provided for @payslipOtNotPaidNote.
  ///
  /// In en, this message translates to:
  /// **'Not paid as OT: the time was inside your shift, or not clocked'**
  String get payslipOtNotPaidNote;

  /// No description provided for @payslipOtKipPerHour.
  ///
  /// In en, this message translates to:
  /// **'{amount} kip/h'**
  String payslipOtKipPerHour(String amount);

  /// No description provided for @payslipOtTotal.
  ///
  /// In en, this message translates to:
  /// **'Total'**
  String get payslipOtTotal;

  /// No description provided for @payslipPdfTitle.
  ///
  /// In en, this message translates to:
  /// **'Payslip (PDF)'**
  String get payslipPdfTitle;

  /// No description provided for @payslipPdfLoading.
  ///
  /// In en, this message translates to:
  /// **'Making the PDF…'**
  String get payslipPdfLoading;

  /// No description provided for @payslipPdfMakeFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not make the PDF. Please try again'**
  String get payslipPdfMakeFailed;

  /// No description provided for @payslipPdfShare.
  ///
  /// In en, this message translates to:
  /// **'Share'**
  String get payslipPdfShare;

  /// No description provided for @payslipPdfShareFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not share the PDF'**
  String get payslipPdfShareFailed;

  /// No description provided for @otDisabled.
  ///
  /// In en, this message translates to:
  /// **'Your company has not turned on OT.'**
  String get otDisabled;

  /// No description provided for @otNotEligible.
  ///
  /// In en, this message translates to:
  /// **'You may not ask for OT yet. Please contact HR.'**
  String get otNotEligible;

  /// No description provided for @otTooFarBack.
  ///
  /// In en, this message translates to:
  /// **'This date is further back than your company allows.'**
  String get otTooFarBack;

  /// No description provided for @otOverlap.
  ///
  /// In en, this message translates to:
  /// **'This time overlaps another OT of yours.'**
  String get otOverlap;

  /// No description provided for @otOverlapsShift.
  ///
  /// In en, this message translates to:
  /// **'This time overlaps your shift. OT must be outside your shift.'**
  String get otOverlapsShift;

  /// No description provided for @otEmployeeLeft.
  ///
  /// In en, this message translates to:
  /// **'OT cannot be asked for this date. Please contact HR.'**
  String get otEmployeeLeft;

  /// No description provided for @otAlreadyDecided.
  ///
  /// In en, this message translates to:
  /// **'This request is already decided and cannot change. Ask your approver or HR.'**
  String get otAlreadyDecided;

  /// No description provided for @otAnnounced.
  ///
  /// In en, this message translates to:
  /// **'This OT is from an HR post; its time cannot change. Cancel it if you cannot come.'**
  String get otAnnounced;

  /// No description provided for @otFull.
  ///
  /// In en, this message translates to:
  /// **'All places are taken.'**
  String get otFull;

  /// No description provided for @otJoinClosed.
  ///
  /// In en, this message translates to:
  /// **'Joining is closed.'**
  String get otJoinClosed;

  /// No description provided for @otStepChanged.
  ///
  /// In en, this message translates to:
  /// **'This request just changed — please check again.'**
  String get otStepChanged;

  /// No description provided for @otStarted.
  ///
  /// In en, this message translates to:
  /// **'This OT has started. Only HR can cancel it.'**
  String get otStarted;

  /// No description provided for @otAlreadyPaid.
  ///
  /// In en, this message translates to:
  /// **'An approved payroll already pays this OT; it cannot be cancelled.'**
  String get otAlreadyPaid;

  /// No description provided for @otPaidByHand.
  ///
  /// In en, this message translates to:
  /// **'HR marked this OT as paid in cash. Please ask HR.'**
  String get otPaidByHand;

  /// No description provided for @otCancelForbidden.
  ///
  /// In en, this message translates to:
  /// **'A waiting request: reject it instead.'**
  String get otCancelForbidden;

  /// No description provided for @otMenu.
  ///
  /// In en, this message translates to:
  /// **'OT'**
  String get otMenu;

  /// No description provided for @otListEmpty.
  ///
  /// In en, this message translates to:
  /// **'No OT requests yet'**
  String get otListEmpty;

  /// No description provided for @otListLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not load OT'**
  String get otListLoadFailed;

  /// No description provided for @otAllMonths.
  ///
  /// In en, this message translates to:
  /// **'All months'**
  String get otAllMonths;

  /// No description provided for @otNextDay.
  ///
  /// In en, this message translates to:
  /// **'(next day)'**
  String get otNextDay;

  /// No description provided for @otFromPost.
  ///
  /// In en, this message translates to:
  /// **'From an HR post'**
  String get otFromPost;

  /// No description provided for @otDidNotCome.
  ///
  /// In en, this message translates to:
  /// **'Did not come'**
  String get otDidNotCome;

  /// No description provided for @otPickMonth.
  ///
  /// In en, this message translates to:
  /// **'Choose a month'**
  String get otPickMonth;

  /// No description provided for @otWaitingFor.
  ///
  /// In en, this message translates to:
  /// **'Waiting for: {role}'**
  String otWaitingFor(String role);

  /// No description provided for @otPiecesSetOnApproval.
  ///
  /// In en, this message translates to:
  /// **'HR sets the time and pay when approving'**
  String get otPiecesSetOnApproval;

  /// No description provided for @otAgreementNoteLabel.
  ///
  /// In en, this message translates to:
  /// **'Note from HR'**
  String get otAgreementNoteLabel;

  /// No description provided for @otNoteDidNotCome.
  ///
  /// In en, this message translates to:
  /// **'Did not come: no time clocked in the OT'**
  String get otNoteDidNotCome;

  /// No description provided for @otNotePaidByHand.
  ///
  /// In en, this message translates to:
  /// **'HR paid this in cash — it is not on a payslip'**
  String get otNotePaidByHand;

  /// No description provided for @otNoteHrOnly.
  ///
  /// In en, this message translates to:
  /// **'This is a leave day: HR decides'**
  String get otNoteHrOnly;

  /// No description provided for @otNoteFromPost.
  ///
  /// In en, this message translates to:
  /// **'From an HR post'**
  String get otNoteFromPost;

  /// No description provided for @otPaidOnPayslip.
  ///
  /// In en, this message translates to:
  /// **'Paid hours and money are on your payslip'**
  String get otPaidOnPayslip;

  /// No description provided for @otRequestGone.
  ///
  /// In en, this message translates to:
  /// **'This OT request is not available'**
  String get otRequestGone;

  /// No description provided for @otAsk.
  ///
  /// In en, this message translates to:
  /// **'Ask for OT'**
  String get otAsk;

  /// No description provided for @otDateLabel.
  ///
  /// In en, this message translates to:
  /// **'Date'**
  String get otDateLabel;

  /// No description provided for @otStartLabel.
  ///
  /// In en, this message translates to:
  /// **'Start'**
  String get otStartLabel;

  /// No description provided for @otEndLabel.
  ///
  /// In en, this message translates to:
  /// **'End'**
  String get otEndLabel;

  /// No description provided for @otReasonOptional.
  ///
  /// In en, this message translates to:
  /// **'Reason (optional)'**
  String get otReasonOptional;

  /// No description provided for @otPastDateWarning.
  ///
  /// In en, this message translates to:
  /// **'This date has passed. Time worked before the OT was approved may pay little or nothing, because it could not be clocked as OT.'**
  String get otPastDateWarning;

  /// No description provided for @otEndEqualsStart.
  ///
  /// In en, this message translates to:
  /// **'End must not equal the start'**
  String get otEndEqualsStart;

  /// No description provided for @otAskSent.
  ///
  /// In en, this message translates to:
  /// **'OT request sent'**
  String get otAskSent;

  /// No description provided for @otClockHintsTitle.
  ///
  /// In en, this message translates to:
  /// **'How to clock OT'**
  String get otClockHintsTitle;

  /// No description provided for @otClockHintAfterShift.
  ///
  /// In en, this message translates to:
  /// **'OT right after your shift: do not clock out when the shift ends. Clock out once, when the OT ends.'**
  String get otClockHintAfterShift;

  /// No description provided for @otClockHintWindow.
  ///
  /// In en, this message translates to:
  /// **'OT with a gap, on a day off or on leave: clock in from 30 minutes before the start; clock out by 60 minutes after the end.'**
  String get otClockHintWindow;

  /// No description provided for @otClockHintTwoOts.
  ///
  /// In en, this message translates to:
  /// **'Two OTs less than 60 minutes apart: clock in once; the last clock-out closes both.'**
  String get otClockHintTwoOts;

  /// No description provided for @otClockHintThisApp.
  ///
  /// In en, this message translates to:
  /// **'Clock OT with this App, not the door scanner. A forgotten OT clock-out pays nothing.'**
  String get otClockHintThisApp;

  /// No description provided for @otEditAction.
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get otEditAction;

  /// No description provided for @otCancelAction.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get otCancelAction;

  /// No description provided for @otAskApproverToChange.
  ///
  /// In en, this message translates to:
  /// **'Need a change or to cancel? Ask your approver or HR.'**
  String get otAskApproverToChange;

  /// No description provided for @otEditRestartsApproval.
  ///
  /// In en, this message translates to:
  /// **'When you save, the approval starts again from the first step.'**
  String get otEditRestartsApproval;

  /// No description provided for @otSaved.
  ///
  /// In en, this message translates to:
  /// **'Saved'**
  String get otSaved;

  /// No description provided for @otSaveAction.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get otSaveAction;

  /// No description provided for @otCancelConfirm.
  ///
  /// In en, this message translates to:
  /// **'Cancel this OT request?'**
  String get otCancelConfirm;

  /// No description provided for @otCancelledToast.
  ///
  /// In en, this message translates to:
  /// **'OT request cancelled'**
  String get otCancelledToast;

  /// No description provided for @otApprovedCancelledToast.
  ///
  /// In en, this message translates to:
  /// **'OT cancelled'**
  String get otApprovedCancelledToast;

  /// No description provided for @otPostsTitle.
  ///
  /// In en, this message translates to:
  /// **'OT posts'**
  String get otPostsTitle;

  /// No description provided for @otPostPlacesLeft.
  ///
  /// In en, this message translates to:
  /// **'{n} places left'**
  String otPostPlacesLeft(int n);

  /// No description provided for @otPostNoLimit.
  ///
  /// In en, this message translates to:
  /// **'No limit'**
  String get otPostNoLimit;

  /// No description provided for @otPostCloses.
  ///
  /// In en, this message translates to:
  /// **'Closes {time}'**
  String otPostCloses(String time);

  /// No description provided for @otPostJoin.
  ///
  /// In en, this message translates to:
  /// **'Join'**
  String get otPostJoin;

  /// No description provided for @otPostJoinConfirm.
  ///
  /// In en, this message translates to:
  /// **'Ask to join this OT?'**
  String get otPostJoinConfirm;

  /// No description provided for @otPostWaitingHr.
  ///
  /// In en, this message translates to:
  /// **'Waiting for HR'**
  String get otPostWaitingHr;

  /// No description provided for @otPostAccepted.
  ///
  /// In en, this message translates to:
  /// **'Accepted'**
  String get otPostAccepted;

  /// No description provided for @otPostFull.
  ///
  /// In en, this message translates to:
  /// **'Full'**
  String get otPostFull;

  /// No description provided for @otPostCannotJoin.
  ///
  /// In en, this message translates to:
  /// **'Cannot join now'**
  String get otPostCannotJoin;

  /// No description provided for @otPostJoinSent.
  ///
  /// In en, this message translates to:
  /// **'Join asked, waiting for HR'**
  String get otPostJoinSent;

  /// No description provided for @otPostGone.
  ///
  /// In en, this message translates to:
  /// **'This post is gone or is not for your department.'**
  String get otPostGone;

  /// No description provided for @otPostsEmpty.
  ///
  /// In en, this message translates to:
  /// **'No OT posts for your department'**
  String get otPostsEmpty;

  /// No description provided for @attOffsiteCheckinWaiting.
  ///
  /// In en, this message translates to:
  /// **'Check-in outside the area at {time}: waiting for approval'**
  String attOffsiteCheckinWaiting(String time);

  /// No description provided for @attOffsiteBothWaiting.
  ///
  /// In en, this message translates to:
  /// **'Check-in and check-out outside the area: waiting for approval'**
  String get attOffsiteBothWaiting;

  /// No description provided for @attCorrectionDuplicate.
  ///
  /// In en, this message translates to:
  /// **'You already asked for this day and shift part'**
  String get attCorrectionDuplicate;

  /// No description provided for @attCorrectionTooEarly.
  ///
  /// In en, this message translates to:
  /// **'Clock-in for that shift opens at {time}'**
  String attCorrectionTooEarly(String time);

  /// No description provided for @attCorrectionOutOfRange.
  ///
  /// In en, this message translates to:
  /// **'Pick a date from {earliest} to {latest}'**
  String attCorrectionOutOfRange(String earliest, String latest);

  /// No description provided for @attCorrectionInvalid.
  ///
  /// In en, this message translates to:
  /// **'Please check the date, times and shift part again'**
  String get attCorrectionInvalid;

  /// No description provided for @attCorrectionOutsideWindow.
  ///
  /// In en, this message translates to:
  /// **'The time is outside the shift part ({from}–{to})'**
  String attCorrectionOutsideWindow(String from, String to);

  /// No description provided for @attCorrectionWindowHint.
  ///
  /// In en, this message translates to:
  /// **'Accepted times: {from}–{to}'**
  String attCorrectionWindowHint(String from, String to);

  /// No description provided for @attOtClockOutBy.
  ///
  /// In en, this message translates to:
  /// **'Clock out by {time}'**
  String attOtClockOutBy(String time);

  /// No description provided for @notificationsEmpty.
  ///
  /// In en, this message translates to:
  /// **'No notifications yet'**
  String get notificationsEmpty;

  /// No description provided for @notificationsLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not load notifications.'**
  String get notificationsLoadFailed;

  /// No description provided for @updateRequiredTitle.
  ///
  /// In en, this message translates to:
  /// **'Update needed'**
  String get updateRequiredTitle;

  /// No description provided for @updateRequiredBody.
  ///
  /// In en, this message translates to:
  /// **'This version is too old. Please update NEXTON to keep using it.'**
  String get updateRequiredBody;

  /// No description provided for @updateRequiredButton.
  ///
  /// In en, this message translates to:
  /// **'Update'**
  String get updateRequiredButton;

  /// No description provided for @updateFromAppStore.
  ///
  /// In en, this message translates to:
  /// **'Please update from the App Store.'**
  String get updateFromAppStore;

  /// No description provided for @maintenanceTitle.
  ///
  /// In en, this message translates to:
  /// **'Under maintenance'**
  String get maintenanceTitle;

  /// No description provided for @maintenanceDefaultBody.
  ///
  /// In en, this message translates to:
  /// **'NEXTON is being upgraded. Please try again later.'**
  String get maintenanceDefaultBody;

  /// No description provided for @personalName.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get personalName;

  /// No description provided for @personalNameLo.
  ///
  /// In en, this message translates to:
  /// **'Name (Lao)'**
  String get personalNameLo;

  /// No description provided for @personalEmployeeNumber.
  ///
  /// In en, this message translates to:
  /// **'Employee number'**
  String get personalEmployeeNumber;

  /// No description provided for @personalMobilePhone.
  ///
  /// In en, this message translates to:
  /// **'Mobile phone'**
  String get personalMobilePhone;

  /// No description provided for @personalWorkPhone.
  ///
  /// In en, this message translates to:
  /// **'Work phone'**
  String get personalWorkPhone;

  /// No description provided for @personalPhoneExt.
  ///
  /// In en, this message translates to:
  /// **'Ext.'**
  String get personalPhoneExt;

  /// No description provided for @personalHomePhone.
  ///
  /// In en, this message translates to:
  /// **'Home phone'**
  String get personalHomePhone;

  /// No description provided for @personalDepartment.
  ///
  /// In en, this message translates to:
  /// **'Department'**
  String get personalDepartment;

  /// No description provided for @personalManager.
  ///
  /// In en, this message translates to:
  /// **'Manager'**
  String get personalManager;

  /// No description provided for @personalHireDate.
  ///
  /// In en, this message translates to:
  /// **'Hire date'**
  String get personalHireDate;

  /// No description provided for @personalEmergencyContacts.
  ///
  /// In en, this message translates to:
  /// **'Emergency contacts'**
  String get personalEmergencyContacts;

  /// No description provided for @personalNoEmergencyContacts.
  ///
  /// In en, this message translates to:
  /// **'None yet'**
  String get personalNoEmergencyContacts;

  /// No description provided for @personalAskHrToFix.
  ///
  /// In en, this message translates to:
  /// **'If something is wrong, ask HR to fix it.'**
  String get personalAskHrToFix;

  /// No description provided for @relationshipSpouse.
  ///
  /// In en, this message translates to:
  /// **'Spouse'**
  String get relationshipSpouse;

  /// No description provided for @relationshipParent.
  ///
  /// In en, this message translates to:
  /// **'Parent'**
  String get relationshipParent;

  /// No description provided for @relationshipSibling.
  ///
  /// In en, this message translates to:
  /// **'Sibling'**
  String get relationshipSibling;

  /// No description provided for @relationshipChild.
  ///
  /// In en, this message translates to:
  /// **'Child'**
  String get relationshipChild;

  /// No description provided for @relationshipFriend.
  ///
  /// In en, this message translates to:
  /// **'Friend'**
  String get relationshipFriend;

  /// No description provided for @relationshipOther.
  ///
  /// In en, this message translates to:
  /// **'Other'**
  String get relationshipOther;

  /// No description provided for @profilePhotoChanged.
  ///
  /// In en, this message translates to:
  /// **'Profile photo changed'**
  String get profilePhotoChanged;

  /// No description provided for @profilePhotoNotImage.
  ///
  /// In en, this message translates to:
  /// **'This file is not a photo. Please choose another.'**
  String get profilePhotoNotImage;

  /// No description provided for @profilePhotoTooLarge.
  ///
  /// In en, this message translates to:
  /// **'This photo is too large. Please choose another.'**
  String get profilePhotoTooLarge;

  /// No description provided for @forgotPasswordAskHr.
  ///
  /// In en, this message translates to:
  /// **'Please ask your HR to reset your password.'**
  String get forgotPasswordAskHr;

  /// No description provided for @notificationsMarkAllRead.
  ///
  /// In en, this message translates to:
  /// **'Mark all as read'**
  String get notificationsMarkAllRead;

  /// No description provided for @notificationsUnreadCount.
  ///
  /// In en, this message translates to:
  /// **'{count} new'**
  String notificationsUnreadCount(int count);

  /// No description provided for @pushItemUnavailable.
  ///
  /// In en, this message translates to:
  /// **'This item is no longer there, or it is not yours to see.'**
  String get pushItemUnavailable;

  /// No description provided for @leaveBalanceShortIn.
  ///
  /// In en, this message translates to:
  /// **'Not enough leave days left in {year}: {remaining} left, {requested} asked for.'**
  String leaveBalanceShortIn(String year, String remaining, String requested);
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'lo'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'lo':
      return AppLocalizationsLo();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
