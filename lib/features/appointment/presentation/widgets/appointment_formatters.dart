import 'package:flutter/widgets.dart';
import 'package:intl/intl.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/localization/l10n_extension.dart';
import '../../domain/entities/appointment.dart';
import '../../domain/repositories/appointment_repository.dart';

String _languageOf(BuildContext context) =>
    Localizations.localeOf(context).languageCode;

String formatTime(DateTime value) => DateFormat('HH:mm').format(value);

String formatDate(DateTime value) => DateFormat('dd/MM/yyyy').format(value);

String formatShortDay(BuildContext context, DateTime value) =>
    DateFormat('EEE', _languageOf(context)).format(value);

/// Thứ viết gọn cho ô lịch: tiếng Việt là "T2", "CN".
String formatWeekday(BuildContext context, DateTime value) {
  final language = _languageOf(context);
  return DateFormat(language == 'vi' ? 'EEEEE' : 'EEE', language).format(value);
}

String formatDay(BuildContext context, DateTime value) =>
    '${formatShortDay(context, value)}, ${formatDate(value)}';

String formatMoney(int amount) =>
    '${NumberFormat.decimalPattern('vi').format(amount)} đ';

extension AppointmentText on Appointment {
  String statusLabel(AppLocalizations l10n) => switch (status) {
    AppointmentStatus.awaitingPayment ||
    AppointmentStatus.pendingApproval => l10n.appointmentTabPending,
    AppointmentStatus.confirmed => l10n.appointmentTabConfirmed,
    AppointmentStatus.completed => l10n.appointmentTabCompleted,
    AppointmentStatus.cancelled => l10n.appointmentTabCancelled,
  };

  /// Chữ phụ bên phải khung trạng thái.
  String statusDetail(AppLocalizations l10n, DateTime now) => switch (status) {
    AppointmentStatus.awaitingPayment => l10n.appointmentUnpaid,
    AppointmentStatus.pendingApproval => l10n.appointmentPaid,
    AppointmentStatus.confirmed => _daysLeft(l10n, now),
    AppointmentStatus.completed =>
      resultSummary == null
          ? l10n.appointmentWaitingResult
          : l10n.appointmentHasResult,
    AppointmentStatus.cancelled => switch (outcome) {
      CancelOutcome.byClinic => l10n.cancelledByClinic,
      CancelOutcome.paymentExpired => l10n.cancelledByExpiry,
      CancelOutcome.noShow => l10n.cancelledByNoShow,
      CancelOutcome.byPatient || null => l10n.cancelledByPatient,
    },
  };

  /// Câu nhắc việc cần làm; `null` khi không có gì để nhắc.
  String? note(AppLocalizations l10n) => switch (status) {
    AppointmentStatus.awaitingPayment => l10n.appointmentNoteAwaitingPayment,
    AppointmentStatus.pendingApproval => l10n.appointmentNotePending,
    AppointmentStatus.confirmed => l10n.appointmentNoteConfirmed,
    AppointmentStatus.completed => null,
    AppointmentStatus.cancelled when !isPaid => null,
    AppointmentStatus.cancelled =>
      isRefundable ? l10n.appointmentRefunded : l10n.appointmentNotRefunded,
  };

  /// Vì sao lịch bị huỷ, dù bên nào huỷ; `null` khi lịch chưa huỷ.
  String? cancelExplanation(AppLocalizations l10n) {
    if (status != AppointmentStatus.cancelled) return null;
    final note = clinicCancelNote?.trim() ?? '';
    final reason = cancelReason;
    return switch (outcome) {
      CancelOutcome.byClinic when note.isNotEmpty => note,
      CancelOutcome.paymentExpired => l10n.cancelExplainExpiry,
      CancelOutcome.noShow => l10n.cancelExplainNoShow,
      CancelOutcome.byPatient when reason != null => cancelReasonLabel(
        l10n,
        reason,
      ),
      _ => l10n.cancelExplainUnknown,
    };
  }

  String _daysLeft(AppLocalizations l10n, DateTime now) {
    final days = DateTime.utc(
      startAt.year,
      startAt.month,
      startAt.day,
    ).difference(DateTime.utc(now.year, now.month, now.day)).inDays;
    if (days <= 0) return l10n.appointmentToday;
    if (days == 1) return l10n.appointmentTomorrow;
    return l10n.appointmentDaysLeft('$days');
  }

  ({Color tint, Color ink}) get statusColors => switch (status) {
    AppointmentStatus.awaitingPayment || AppointmentStatus.pendingApproval => (
      tint: AppColors.pendingTintColor,
      ink: AppColors.pendingInkColor,
    ),
    AppointmentStatus.confirmed => (
      tint: AppColors.confirmedTintColor,
      ink: AppColors.confirmedInkColor,
    ),
    AppointmentStatus.completed => (
      tint: AppColors.completedTintColor,
      ink: AppColors.completedInkColor,
    ),
    AppointmentStatus.cancelled => (
      tint: AppColors.cancelledTintColor,
      ink: AppColors.cancelledInkColor,
    ),
  };
}

String genderLabel(AppLocalizations l10n, Gender gender) =>
    gender == Gender.male ? l10n.genderMale : l10n.genderFemale;

String cancelReasonLabel(AppLocalizations l10n, CancelReason reason) =>
    switch (reason) {
      CancelReason.busy => l10n.cancelReasonBusy,
      CancelReason.wantOtherSchedule => l10n.cancelReasonSchedule,
      CancelReason.recovered => l10n.cancelReasonRecovered,
      CancelReason.other => l10n.cancelReasonOther,
    };

String appointmentErrorText(AppLocalizations l10n, AppointmentErrorType type) =>
    switch (type) {
      AppointmentErrorType.notFound => l10n.appointmentNotFound,
      AppointmentErrorType.slotTaken => l10n.bookingSlotTaken,
      AppointmentErrorType.paymentNotReceived => l10n.paymentNotReceived,
      AppointmentErrorType.notAllowed => l10n.appointmentNotAllowed,
      AppointmentErrorType.unknown => l10n.connectionFailed,
    };
