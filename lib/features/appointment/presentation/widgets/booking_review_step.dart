import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/localization/l10n_extension.dart';
import '../../../../shared/widgets/app_button.dart';
import '../../../../shared/widgets/app_text.dart';
import '../cubit/booking_cubit.dart';
import 'appointment_formatters.dart';
import 'appointment_section.dart';

/// Bước 3: xem lại, đồng ý rồi mới tạo lịch.
class BookingReviewStep extends StatelessWidget {
  const BookingReviewStep({super.key, required this.state});

  final BookingState state;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final cubit = context.read<BookingCubit>();
    final draft = state.draft;
    final patient = draft.patient!;
    final startAt = draft.startAt!;
    final hasInsurance = draft.hasInsurance ?? false;
    return Column(
      children: [
        Expanded(
          child: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              AppointmentSection(
                title: l10n.appointmentPatientLabel,
                onEdit: () => cubit.goTo(BookingStep.information),
                child: AppointmentRows([
                  (l10n.bookingFullName, patient.fullName),
                  (l10n.phoneNumber, patient.phone),
                  (l10n.gender, genderLabel(l10n, patient.gender)),
                  (l10n.bookingBirthDate, formatDate(patient.birthDate)),
                  (l10n.appointmentClinic, draft.clinic!.name),
                  (
                    l10n.appointmentInsurance,
                    hasInsurance ? l10n.insuranceYes : l10n.insuranceNo,
                  ),
                  (l10n.appointmentSymptoms, draft.symptoms),
                ]),
              ),
              const SizedBox(height: 12),
              AppointmentSection(
                title: l10n.bookingStepSchedule,
                onEdit: () => cubit.goTo(BookingStep.schedule),
                child: AppointmentRows([
                  (
                    l10n.appointmentTime,
                    '${formatTime(startAt)}, ${formatDay(context, startAt)}',
                  ),
                  (l10n.appointmentDepartment, draft.department!.name),
                  (
                    l10n.appointmentDoctor,
                    draft.doctor?.name ?? l10n.appointmentAnyDoctor,
                  ),
                ]),
              ),
              const SizedBox(height: 12),
              AppointmentSection(
                title: l10n.bookingCost,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    AppointmentRows([
                      (l10n.appointmentFee, formatMoney(state.catalog!.fee)),
                    ]),
                    if (hasInsurance)
                      AppText(l10n.bookingInsuranceNote, size: 13),
                  ],
                ),
              ),
              CheckboxListTile(
                value: state.hasConsent,
                onChanged: (value) => cubit.setConsent(value ?? false),
                controlAffinity: ListTileControlAffinity.leading,
                contentPadding: EdgeInsets.zero,
                activeColor: AppColors.primaryColor,
                title: AppText(l10n.bookingConsent, size: 14),
              ),
            ],
          ),
        ),
        AppointmentBottomBar(
          child: AppButton(
            label: l10n.bookingConfirmAndPay,
            width: double.infinity,
            isLoading: state.isBusy,
            onPressed: state.hasConsent ? cubit.submit : null,
          ),
        ),
      ],
    );
  }
}
