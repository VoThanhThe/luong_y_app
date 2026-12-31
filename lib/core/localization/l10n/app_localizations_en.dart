// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appName => 'Lương Y';

  @override
  String get appInformation => 'App information';

  @override
  String get appPrefix => 'App ';

  @override
  String get appTagline => 'Healthcare app\nfor your family';

  @override
  String appVersion(String version) {
    return 'Version: $version';
  }

  @override
  String buildNumber(String build) {
    return 'Build: $build';
  }

  @override
  String get home => 'Home';

  @override
  String get profile => 'Profile';

  @override
  String get notifications => 'Notifications';

  @override
  String get appointments => 'Appointments';

  @override
  String get utilities => 'Utilities';

  @override
  String get confirm => 'CONFIRM';

  @override
  String get continueAction => 'CONTINUE';

  @override
  String get done => 'DONE';

  @override
  String get resend => 'Resend';

  @override
  String get seeMore => 'See more';

  @override
  String get send => 'Send';

  @override
  String get skip => 'Skip';

  @override
  String get pressBackAgainToExit => 'Press back again to exit';

  @override
  String get verify => 'VERIFY';

  @override
  String get onboardingTitle => 'Healthcare\nat your fingertips.';

  @override
  String get onboardingSubtitle => 'Connect to care anytime, anywhere.';

  @override
  String get getStarted => 'Get started';

  @override
  String get signIn => 'SIGN IN';

  @override
  String get signUp => 'Sign up';

  @override
  String get logOut => 'Log out';

  @override
  String get welcomeBack => 'Welcome back!';

  @override
  String get signInSubtitle => 'Sign in to manage your appointments and health';

  @override
  String get signInFailed => 'Sign in failed. Please check your details.';

  @override
  String get invalidServerResponse => 'The server returned invalid data.';

  @override
  String get connectionFailed => 'Unable to connect. Please try again.';

  @override
  String get createAccount => 'Create a new account';

  @override
  String get registerSuccess => 'Account created successfully!';

  @override
  String get registerSubtitle =>
      'Creating an account gives you access to all Hoan My hospital features\nYour personal information is kept confidential';

  @override
  String get phoneNumber => 'Phone number';

  @override
  String get phoneNumberHint => 'Enter your phone number';

  @override
  String get phoneNumberRequired => 'Please enter your phone number';

  @override
  String get phoneNumberInvalid => 'Invalid phone number';

  @override
  String get password => 'Password';

  @override
  String get passwordHint => 'Enter your password';

  @override
  String get passwordRequired => 'Please enter your password';

  @override
  String get passwordCreateHint => 'Create a secure password';

  @override
  String get passwordTooWeak =>
      'Password does not meet the security requirements';

  @override
  String get confirmPassword => 'Confirm password';

  @override
  String get confirmPasswordHint => 'Re-enter your password';

  @override
  String get confirmPasswordRequired => 'Please confirm your password';

  @override
  String get confirmPasswordIncorrect =>
      'The confirmation password is incorrect';

  @override
  String get confirmPasswordMismatch => 'Passwords do not match';

  @override
  String get currentPassword => 'Current password';

  @override
  String get currentPasswordHint => 'Enter your current password';

  @override
  String get currentPasswordRequired => 'Please enter your current password';

  @override
  String get newPassword => 'New password';

  @override
  String get newPasswordHint => 'Enter a new password';

  @override
  String get newPasswordRequired => 'Please enter a new password';

  @override
  String get newPasswordTooWeak =>
      'The new password does not meet the security requirements';

  @override
  String get newPasswordSameAsCurrent =>
      'The new password must differ from the current one';

  @override
  String get confirmNewPassword => 'Confirm new password';

  @override
  String get confirmNewPasswordHint => 'Re-enter the new password';

  @override
  String get confirmNewPasswordRequired => 'Please confirm the new password';

  @override
  String get confirmNewPasswordMismatch =>
      'The confirmation does not match the new password';

  @override
  String get passwordRequirements => 'Password requirements:';

  @override
  String get newPasswordRequirements => 'New password requirements:';

  @override
  String get passwordRuleLength => '6 to 19 characters long';

  @override
  String get passwordRuleUppercase => 'At least 1 uppercase letter (A-Z)';

  @override
  String get passwordRuleLowercase => 'At least 1 lowercase letter (a-z)';

  @override
  String get passwordRuleSpecial => 'At least 1 special character (!@#\$...)';

  @override
  String get changePassword => 'Change password';

  @override
  String get changePasswordSubtitle =>
      'Enter your current password and create a stronger new password for your account.';

  @override
  String get changePasswordSuccess => 'Password changed successfully!';

  @override
  String get updatePassword => 'UPDATE PASSWORD';

  @override
  String get forgotPassword => 'Forgot password';

  @override
  String get forgotPasswordSubtitle =>
      'Enter the phone number registered to your account to receive a password recovery code.';

  @override
  String get resetPassword => 'Reset password';

  @override
  String get resetPasswordSubtitle =>
      'Create a new password for your account. Make sure it meets the security requirements.';

  @override
  String get termsPrefix =>
      'By tapping Sign up, I confirm that I have read and agree to the ';

  @override
  String get termsAndConditions => 'Terms and Conditions';

  @override
  String get termsConjunction => ' and ';

  @override
  String get privacyPolicy => 'Privacy Policy';

  @override
  String get verifyOtp => 'Verify OTP';

  @override
  String get otpCode => 'OTP code';

  @override
  String get otpHint => 'Enter the 6-digit code';

  @override
  String get otpRequired => 'Please enter the OTP code';

  @override
  String get otpLengthInvalid => 'The OTP code must have 6 digits';

  @override
  String get otpIncorrect => 'Incorrect OTP code. Please try again!';

  @override
  String get otpNotReceived => 'Didn\'t receive the code? ';

  @override
  String get otpNewMessage => 'New message from the hotline';

  @override
  String otpYourCode(String code) {
    return 'Your OTP code is: $code';
  }

  @override
  String otpSentToPhone(String phoneNumber) {
    return 'The verification code (OTP) was sent by SMS to\n$phoneNumber';
  }

  @override
  String get quickFill => 'Quick fill';

  @override
  String get goodMorning => 'Good morning';

  @override
  String get bookAppointment => 'BOOK AN APPOINTMENT';

  @override
  String get examinationResults => 'Examination\nresults';

  @override
  String get healthCheckResults => 'Checkup\nresults';

  @override
  String get servicePriceLookup => 'Service\nprices';

  @override
  String get bookingGuide => 'Booking\nguide';

  @override
  String get contact => 'Contact';

  @override
  String get scheduleHealthCheckup => 'Schedule a health\ncheckup';

  @override
  String get network => 'Network';

  @override
  String get newsMedia => 'News & Media';

  @override
  String get community => 'Community';

  @override
  String get connectWithUs => 'Connect with us';

  @override
  String get hoanMySaigonHospital => 'Hoan My Saigon Hospital';

  @override
  String get information => 'Information';

  @override
  String get accountInformation => 'Account information';

  @override
  String get healthMetrics => 'Health metrics';

  @override
  String get medicalRecords => 'Medical records';

  @override
  String get periodicHealthCheck => 'Periodic health check';

  @override
  String get labResults => 'Lab & paraclinical results';

  @override
  String get dischargePapers => 'Discharge papers';

  @override
  String get recordSharing => 'Record sharing';

  @override
  String get uploadedDocuments => 'Uploaded documents';

  @override
  String get examinationQueue => 'Examination queue';

  @override
  String get recentBookings => 'Recent bookings';

  @override
  String get noBookingHistory => 'No booking history yet';

  @override
  String get relativeProfiles => 'Family profiles';

  @override
  String get addProfile => 'Add profile';

  @override
  String get noNotificationsYet => 'No notifications yet';

  @override
  String get language => 'Language';

  @override
  String get chooseLanguage => 'Choose language';

  @override
  String get vietnamese => 'Vietnamese';

  @override
  String get english => 'English';

  @override
  String get chinese => 'Chinese';

  @override
  String get loginSecurity => 'Login & security';

  @override
  String get faq => 'Frequently asked questions';

  @override
  String get onlineSupport => 'Online support';

  @override
  String get securityInformation => 'Security information';

  @override
  String get privacyRights => 'Privacy policy';

  @override
  String get termsOfUse => 'Terms of use';

  @override
  String get serviceFeedback => 'Service feedback';

  @override
  String get feedbackIntro => 'Share your experience with us';

  @override
  String get feedbackChooseHospital =>
      'Choose a hospital so we can hear your feedback';

  @override
  String get feedbackQuestion =>
      'Are you satisfied with the service at Hoan My Saigon Hospital?';

  @override
  String get feedbackHelpsUs => 'Your feedback helps us improve our service';

  @override
  String get satisfied => 'Satisfied';

  @override
  String get notSatisfied => 'Not satisfied';

  @override
  String get feedbackLiked =>
      'What did you like about Hoan My Saigon Hospital?';

  @override
  String get feedbackDisliked =>
      'What were you not satisfied with at Hoan My Saigon Hospital?';

  @override
  String get feedbackShareMore => 'Could you tell us more?';

  @override
  String get feedbackSent => 'Feedback sent successfully';

  @override
  String get faqSearchHint => 'Search FAQs';

  @override
  String get faqBookingTitle => 'Registration & booking';

  @override
  String get faqBookingHow =>
      '1. How do I register for an examination in the Lương Y app?';

  @override
  String get faqBookingChange => '2. Can I change or cancel my appointment?';

  @override
  String get faqBookingConfirmation =>
      '3. When will my appointment be confirmed?';

  @override
  String get faqPaymentTitle => 'Payment & insurance';

  @override
  String get faqPaymentOnline =>
      '1. Does Lương Y support online payment in the app?';

  @override
  String get faqPaymentInsurance =>
      '2. Does the hospital accept health insurance?';

  @override
  String get faqSupportTitle => 'Using the app & technical support';

  @override
  String get faqSupportForgotPassword =>
      '1. What if I forget my login password?';

  @override
  String get faqSupportContact => '2. Who do I contact for technical support?';

  @override
  String get faqRecordsTitle => 'Linking & viewing medical records';

  @override
  String get faqRecordsPatientCode => '1. Where can I find my patient code?';

  @override
  String get faqRecordsLink =>
      '2. How do I link my medical records to the Lương Y app?';

  @override
  String get faqRecordsLinkFailed =>
      '3. I entered my patient code but linking failed?';

  @override
  String get faqAccountTitle => 'Account';

  @override
  String get faqAccountForgotPassword =>
      '1. What should I do if I forget my password?';

  @override
  String get faqAccountRelatives =>
      '2. Can I use one Lương Y account to view my relatives\' records?';

  @override
  String get faqAccountFee => '3. Is the Lương Y app free of charge?';

  @override
  String get scanTitle => 'Scan code';

  @override
  String get scanHint => 'Place a QR code or barcode inside the frame';

  @override
  String get scanSuccess => 'Scanned successfully';

  @override
  String get scanNoCodeInImage => 'No code found in this photo';

  @override
  String get scanImageCanceled => 'Photo selection canceled';

  @override
  String get scanImageFailed => 'Could not read the photo. Please try again!';

  @override
  String get scanGallery => 'Gallery';

  @override
  String get scanFlash => 'Flash';

  @override
  String get scanSwitchCamera => 'Switch camera';

  @override
  String get scanCameraDenied =>
      'Camera access is needed to scan codes. Please enable it in Settings.';

  @override
  String get scanCameraError => 'Could not open the camera. Please try again!';

  @override
  String get openSettings => 'Open Settings';

  @override
  String get retry => 'Try again';

  @override
  String get zoomIn => 'Zoom in';

  @override
  String get zoomOut => 'Zoom out';

  @override
  String get changeLanguageSuccess => 'Language switched';

  @override
  String get appointmentTabPending => 'Pending';

  @override
  String get appointmentTabConfirmed => 'Upcoming';

  @override
  String get appointmentTabCompleted => 'Completed';

  @override
  String get appointmentTabCancelled => 'Cancelled';

  @override
  String get appointmentUnpaid => 'Unpaid';

  @override
  String get appointmentPaid => 'Paid';

  @override
  String get appointmentToday => 'Today';

  @override
  String get appointmentTomorrow => 'Tomorrow';

  @override
  String appointmentDaysLeft(String days) {
    return 'In $days days';
  }

  @override
  String get appointmentHasResult => 'Results ready';

  @override
  String get appointmentWaitingResult => 'Results pending';

  @override
  String get cancelledByPatient => 'Cancelled by you';

  @override
  String get cancelledByClinic => 'Declined by clinic';

  @override
  String get cancelledByExpiry => 'Payment expired';

  @override
  String get cancelledByNoShow => 'No show';

  @override
  String get appointmentNoteAwaitingPayment =>
      'Pay to confirm this appointment.';

  @override
  String get appointmentNotePending =>
      'The clinic is assigning a doctor for you.';

  @override
  String get appointmentNoteConfirmed =>
      'Arrive 15 minutes early and show your ticket at the desk.';

  @override
  String appointmentPatient(String name) {
    return 'Patient: $name';
  }

  @override
  String get appointmentEmpty => 'No appointments yet';

  @override
  String get appointmentLoadFailed =>
      'Could not load appointments. Please try again.';

  @override
  String get appointmentBookNew => 'Book an appointment';

  @override
  String get appointmentCancel => 'Cancel';

  @override
  String get appointmentPay => 'Pay';

  @override
  String get appointmentReschedule => 'Reschedule';

  @override
  String get appointmentTicket => 'Ticket';

  @override
  String get appointmentRebook => 'Book again';

  @override
  String get appointmentViewResult => 'View results';

  @override
  String get appointmentDetail => 'Appointment details';

  @override
  String get appointmentInformation => 'Visit information';

  @override
  String get appointmentCode => 'Ticket code';

  @override
  String get appointmentPatientLabel => 'Patient';

  @override
  String get appointmentDepartment => 'Specialty';

  @override
  String get appointmentDoctor => 'Doctor';

  @override
  String get appointmentAnyDoctor => 'Assigned by the clinic';

  @override
  String get appointmentClinic => 'Hospital/Clinic';

  @override
  String get appointmentTime => 'Time';

  @override
  String get appointmentSymptoms => 'Symptoms';

  @override
  String get appointmentFee => 'Consultation fee';

  @override
  String get appointmentResult => 'Results';

  @override
  String get appointmentRefunded => 'Your fee will be refunded.';

  @override
  String get appointmentNotRefunded =>
      'Please contact the clinic about your fee.';

  @override
  String get gender => 'Gender';

  @override
  String get genderMale => 'Male';

  @override
  String get genderFemale => 'Female';

  @override
  String get bookingStepInformation => 'Details';

  @override
  String get bookingStepSchedule => 'Schedule';

  @override
  String get bookingStepReview => 'Review';

  @override
  String get bookingStepPayment => 'Payment';

  @override
  String get bookingStepTicket => 'Ticket';

  @override
  String get bookingFor => 'Who is this for?';

  @override
  String get bookingForMe => 'Me';

  @override
  String get bookingForOther => 'Someone else';

  @override
  String get bookingFullName => 'Full name';

  @override
  String get bookingFullNameHint => 'Enter the patient\'s full name';

  @override
  String get bookingFullNameRequired => 'Please enter the full name';

  @override
  String get bookingBirthDate => 'Date of birth';

  @override
  String get bookingBirthDateHint => 'Pick a date';

  @override
  String get bookingBirthDateRequired => 'Pick a date of birth';

  @override
  String get bookingSymptomsHint => 'E.g. neck pain for about a week';

  @override
  String get bookingSymptomsRequired => 'Please describe the symptoms';

  @override
  String get bookingSymptomsTooLong => '500 characters at most';

  @override
  String get bookingChoose => 'Choose';

  @override
  String get bookingClinicRequired => 'Please choose a hospital or clinic';

  @override
  String get bookingNextSchedule => 'Continue to schedule';

  @override
  String get bookingNextReview => 'Continue to review';

  @override
  String get bookingConfirmAndPay => 'Confirm and pay';

  @override
  String get bookingDate => 'Date';

  @override
  String get bookingHour => 'Time';

  @override
  String get bookingMorning => 'Morning';

  @override
  String get bookingAfternoon => 'Afternoon';

  @override
  String get bookingFullSlotHint => 'Crossed-out times are fully booked.';

  @override
  String get bookingNoSlots => 'No times on this day. Please pick another day.';

  @override
  String get bookingSelectedTime => 'Selected time';

  @override
  String get bookingEdit => 'Edit';

  @override
  String get bookingCost => 'Cost';

  @override
  String get bookingInsuranceNote =>
      'Bring your insurance or ID card. Insurance coverage is settled at the desk.';

  @override
  String get bookingConsent =>
      'I agree that the clinic may use this health information for my care.';

  @override
  String get bookingSlotTaken =>
      'This time was just taken. Please pick another.';

  @override
  String paymentHoldLeft(String time) {
    return 'Held for $time';
  }

  @override
  String get paymentScan => 'Scan VietQR to pay';

  @override
  String get paymentSampleQr => 'Sample QR, not for payment';

  @override
  String get paymentSaveQr => 'Save QR code';

  @override
  String get paymentQrSaved => 'QR code saved to your photos';

  @override
  String get paymentQrSaveFailed =>
      'Could not save the QR code. Check photo access.';

  @override
  String get paymentBank => 'Bank';

  @override
  String get paymentAccount => 'Account number';

  @override
  String get paymentContent => 'Reference';

  @override
  String get paymentCopy => 'Copy';

  @override
  String get paymentCopied => 'Copied';

  @override
  String get paymentHint =>
      'Keep the reference unchanged so the payment is matched automatically.';

  @override
  String get paymentCheck => 'Check payment';

  @override
  String get paymentNotReceived =>
      'Payment not received yet. Please try again in a few minutes.';

  @override
  String get paymentExpired => 'The hold has expired. Please book again.';

  @override
  String get ticketTitle => 'MEDICAL VISIT TICKET';

  @override
  String get ticketSample => 'Sample only, not valid';

  @override
  String get ticketPaidStamp => 'PAID';

  @override
  String get ticketShare => 'Save or share PDF';

  @override
  String get ticketShareFailed =>
      'Could not open the ticket. Please try again.';

  @override
  String get ticketConfirmed => 'Your appointment is confirmed';

  @override
  String get ticketPending => 'Paid, waiting for a doctor';

  @override
  String get ticketPendingHint =>
      'Your ticket will be available once the clinic confirms.';

  @override
  String get ticketBackToList => 'Back to appointments';

  @override
  String get cancelTitle => 'Cancel this appointment?';

  @override
  String get cancelReasonLabel => 'Reason';

  @override
  String get cancelReasonBusy => 'Something came up';

  @override
  String get cancelReasonSchedule => 'Want another date or doctor';

  @override
  String get cancelReasonRecovered => 'Feeling better';

  @override
  String get cancelReasonOther => 'Other';

  @override
  String get cancelWillRefund =>
      'You are cancelling at least 24 hours ahead, so you get a full refund.';

  @override
  String get cancelNoRefund =>
      'Less than 24 hours remain, so there is no automatic refund. Please contact the clinic.';

  @override
  String get cancelKeep => 'Keep';

  @override
  String get cancelSuccess => 'Appointment cancelled';

  @override
  String get rescheduleHint =>
      'You can reschedule once, at least 24 hours ahead.';

  @override
  String get rescheduleCurrent => 'Current time';

  @override
  String get rescheduleConfirm => 'Confirm new time';

  @override
  String get rescheduleSuccess => 'Appointment rescheduled';

  @override
  String get appointmentNotFound => 'Appointment not found';

  @override
  String get appointmentNotAllowed =>
      'That action is no longer available for this appointment.';

  @override
  String get appointmentInsurance => 'Health insurance';

  @override
  String get insuranceYes => 'Yes';

  @override
  String get insuranceNo => 'No';

  @override
  String get bookingInsuranceRequired => 'Please choose yes or no';

  @override
  String get weekPrevious => 'Previous week';

  @override
  String get weekNext => 'Next week';

  @override
  String bookingDayCount(String count) {
    return 'Already booked: $count';
  }

  @override
  String get bookingDayCountHint =>
      'Circled numbers show how many appointments you have that day.';

  @override
  String get ticketScanHint => 'Show this code at the reception desk';

  @override
  String get cancelExplainExpiry =>
      'Payment was not received while the slot was on hold.';

  @override
  String get cancelExplainNoShow => 'You did not attend the appointment.';

  @override
  String get cancelExplainUnknown =>
      'No reason was given. Please contact the clinic.';

  @override
  String get clinicSearchHint => 'Search by name or area';

  @override
  String get departmentSearchHint => 'Search specialties';

  @override
  String get searchNoResult => 'No matching results';

  @override
  String get searchClear => 'Clear search';

  @override
  String get symptomCheck => 'Check symptoms';

  @override
  String get symptomCheckHint =>
      'Not sure which specialty? Pick your symptoms for a suggestion.';

  @override
  String get symptomSearchHint => 'Search symptoms';

  @override
  String symptomSelectedCount(String count) {
    return '$count selected';
  }

  @override
  String get symptomClearAll => 'Clear all';

  @override
  String get symptomConfirm => 'See matching specialties';

  @override
  String get symptomUrgent =>
      'You picked a possible danger sign. If it is severe or came on suddenly, call 115 or go to an emergency room now. Do not wait for an appointment.';

  @override
  String get symptomResultTitle => 'Suggested specialties';

  @override
  String get symptomBestMatch => 'Best match';

  @override
  String get symptomNoMatch =>
      'No specialty could be suggested. Please contact the clinic.';

  @override
  String get symptomDisclaimer =>
      'This only helps you choose a specialty. It does not replace a doctor’s diagnosis.';

  @override
  String get symptomUseDepartment => 'Choose this specialty';

  @override
  String get doctorAnyHint =>
      'Your ticket is ready once the clinic assigns a doctor.';

  @override
  String get doctorChosenHint => 'Your ticket is ready right after payment.';

  @override
  String get doctorConfirm => 'Confirm doctor';
}
