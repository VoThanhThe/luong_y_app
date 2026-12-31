import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/localization/l10n_extension.dart';
import '../../../../core/router/app_routes.dart';
import '../../../../shared/widgets/app_button.dart';
import '../../../../shared/widgets/app_modal.dart';
import '../../../../shared/widgets/app_text.dart';
import '../../../../shared/widgets/toast.dart';
import '../../domain/entities/appointment.dart';
import '../../domain/entities/booking.dart';
import '../cubit/appointment_detail_cubit.dart';
import '../widgets/appointment_card.dart';
import '../widgets/appointment_detail_scope.dart';
import '../widgets/appointment_formatters.dart';
import '../widgets/appointment_section.dart';
import '../widgets/cancel_appointment_sheet.dart';

class AppointmentDetailScreen extends StatelessWidget {
  const AppointmentDetailScreen({
    super.key,
    required this.id,
    this.startsCancelling = false,
  });

  final String id;

  /// Mở sẵn bảng huỷ, khi người dùng bấm "Hủy lịch" ở card.
  final bool startsCancelling;

  @override
  Widget build(BuildContext context) => AppointmentDetailScope(
    id: id,
    title: context.l10n.appointmentDetail,
    onChanged: (context, appointment) {
      if (appointment.outcome == CancelOutcome.byPatient) {
        Toast.show.success(context, context.l10n.cancelSuccess);
      }
    },
    builder: (context, state, appointment) => _Body(
      appointment: appointment,
      isBusy: state.isBusy,
      startsCancelling: startsCancelling,
    ),
  );
}

class _Body extends StatefulWidget {
  const _Body({
    required this.appointment,
    required this.isBusy,
    required this.startsCancelling,
  });

  final Appointment appointment;
  final bool isBusy;
  final bool startsCancelling;

  @override
  State<_Body> createState() => _BodyState();
}

class _BodyState extends State<_Body> {
  @override
  void initState() {
    super.initState();
    if (widget.startsCancelling && widget.appointment.canCancel) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) _cancel();
      });
    }
  }

  Future<void> _cancel() async {
    final cubit = context.read<AppointmentDetailCubit>();
    final reason = await AppModal.showNormallyModal<CancelReason>(
      context: context,
      child: CancelAppointmentSheet(appointment: widget.appointment),
    );
    if (reason != null) await cubit.cancel(reason);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final item = widget.appointment;
    final note = item.note(l10n);
    final cancelExplanation = item.cancelExplanation(l10n);
    return Column(
      children: [
        Expanded(
          child: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              AppointmentSection(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    AppointmentStatusBar(appointment: item),
                    const SizedBox(height: 12),
                    AppText(
                      '${formatTime(item.startAt)}, '
                      '${formatDay(context, item.startAt)}',
                      style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    if (note != null) ...[
                      const SizedBox(height: 6),
                      AppText(note, size: 14),
                    ],
                  ],
                ),
              ),
              const SizedBox(height: 12),
              if (cancelExplanation != null) ...[
                AppointmentSection(
                  title: l10n.cancelReasonLabel,
                  child: AppText(cancelExplanation, size: 14),
                ),
                const SizedBox(height: 12),
              ],
              if (item.resultSummary != null) ...[
                AppointmentSection(
                  title: l10n.appointmentResult,
                  child: AppText(item.resultSummary!, size: 14),
                ),
                const SizedBox(height: 12),
              ],
              AppointmentSection(
                title: l10n.appointmentInformation,
                child: AppointmentRows([
                  (l10n.appointmentCode, item.code),
                  (l10n.appointmentPatientLabel, item.patient.fullName),
                  (l10n.appointmentClinic, item.clinic.name),
                  (l10n.appointmentDepartment, item.department.name),
                  (
                    l10n.appointmentDoctor,
                    item.doctor?.name ?? l10n.appointmentAnyDoctor,
                  ),
                  (
                    l10n.appointmentInsurance,
                    item.hasInsurance ? l10n.insuranceYes : l10n.insuranceNo,
                  ),
                  (l10n.appointmentSymptoms, item.symptoms),
                  (
                    l10n.appointmentFee,
                    '${formatMoney(item.fee)} '
                        '(${item.isPaid ? l10n.appointmentPaid : l10n.appointmentUnpaid})',
                  ),
                ]),
              ),
              if (item.canReschedule(DateTime.now())) ...[
                const SizedBox(height: 12),
                AppButton.outlined(
                  label: l10n.appointmentReschedule,
                  onPressed: () =>
                      context.push(AppRoutes.appointmentReschedule(item.id)),
                ),
              ],
            ],
          ),
        ),
        AppointmentBottomBar(child: _actions(context, item)),
      ],
    );
  }

  Widget _actions(BuildContext context, Appointment item) {
    final l10n = context.l10n;
    final main = switch (item.status) {
      AppointmentStatus.awaitingPayment => AppButton(
        label: l10n.appointmentPay,
        onPressed: () => context.push(AppRoutes.appointmentPayment(item.id)),
      ),
      AppointmentStatus.confirmed => AppButton(
        label: l10n.appointmentTicket,
        onPressed: () => context.push(AppRoutes.appointmentTicket(item.id)),
      ),
      AppointmentStatus.pendingApproval => null,
      AppointmentStatus.completed || AppointmentStatus.cancelled => AppButton(
        label: l10n.appointmentRebook,
        onPressed: () =>
            context.push(AppRoutes.booking, extra: BookingDraft.from(item)),
      ),
    };
    return Row(
      children: [
        if (item.canCancel)
          Expanded(
            child: AppButton.outlined(
              label: l10n.appointmentCancel,
              color: AppColors.cancelledInkColor,
              isLoading: widget.isBusy,
              onPressed: _cancel,
            ),
          ),
        if (item.canCancel && main != null) const SizedBox(width: 10),
        if (main != null) Expanded(child: main),
      ],
    );
  }
}
