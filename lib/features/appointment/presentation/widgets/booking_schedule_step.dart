import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/localization/l10n_extension.dart';
import '../../../../core/router/app_routes.dart';
import '../../../../shared/widgets/app_button.dart';
import '../../../../shared/widgets/app_text.dart';
import '../../domain/entities/appointment.dart';
import '../../domain/entities/booking.dart';
import '../cubit/booking_cubit.dart';
import '../screens/catalog_picker_screen.dart';
import '../screens/doctor_picker_screen.dart';
import '../screens/symptom_check_screen.dart';
import 'appointment_formatters.dart';
import 'appointment_section.dart';
import 'choice_tile.dart';
import 'slot_picker.dart';

/// Bước 2: chuyên khoa, bác sĩ, ngày và giờ.
class BookingScheduleStep extends StatelessWidget {
  const BookingScheduleStep({
    super.key,
    required this.catalog,
    required this.draft,
  });

  final BookingCatalog catalog;
  final BookingDraft draft;

  Future<void> _pickDepartment(BuildContext context) async {
    final cubit = context.read<BookingCubit>();
    final picked = await context.push<CatalogItem>(
      AppRoutes.bookingDepartment,
      extra: CatalogPickerArgs(
        items: catalog.departments,
        selected: draft.department,
      ),
    );
    _selectDepartment(cubit, picked);
  }

  Future<void> _checkSymptoms(BuildContext context) async {
    final cubit = context.read<BookingCubit>();
    final picked = await context.push<CatalogItem>(
      AppRoutes.bookingSymptoms,
      extra: SymptomCheckArgs(
        symptoms: [
          for (final symptom in catalog.symptoms)
            if (symptom.onlyFor == null ||
                symptom.onlyFor == draft.patient?.gender)
              symptom,
        ],
        departments: catalog.departments,
      ),
    );
    _selectDepartment(cubit, picked);
  }

  void _selectDepartment(BookingCubit cubit, CatalogItem? picked) {
    // Chọn lại mục cũ thì giữ nguyên bác sĩ và giờ.
    if (picked == null || picked == draft.department || cubit.isClosed) return;
    cubit.selectDepartment(picked);
  }

  Future<void> _pickDoctor(BuildContext context, List<Doctor> doctors) async {
    final cubit = context.read<BookingCubit>();
    final picked = await context.push<DoctorChoice>(
      AppRoutes.bookingDoctor,
      extra: DoctorPickerArgs(
        doctors: doctors,
        selected: doctors.contains(draft.doctor) ? draft.doctor : null,
      ),
    );
    // Giữ nguyên bác sĩ thì không xoá giờ đã chọn.
    if (picked == null || picked.doctor == draft.doctor || cubit.isClosed) {
      return;
    }
    cubit.selectDoctor(picked.doctor);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final cubit = context.read<BookingCubit>();
    final department = draft.department;
    final startAt = draft.startAt;
    final doctors = catalog.doctorsOf(department);
    return Column(
      children: [
        Expanded(
          child: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              FieldLabel(l10n.appointmentDepartment, isRequired: true),
              const SizedBox(height: 4),
              SelectField(
                value: department?.name,
                hintText: l10n.bookingChoose,
                icon: Icons.chevron_right,
                onTap: () => _pickDepartment(context),
              ),
              if (catalog.symptoms.isNotEmpty) ...[
                const SizedBox(height: 10),
                _SymptomCheckCard(onTap: () => _checkSymptoms(context)),
              ],
              if (department != null) ...[
                const SizedBox(height: 20),
                FieldLabel(l10n.appointmentDoctor),
                const SizedBox(height: 4),
                SelectField(
                  value: doctors.contains(draft.doctor)
                      ? draft.doctor!.name
                      : l10n.appointmentAnyDoctor,
                  hintText: l10n.bookingChoose,
                  icon: Icons.chevron_right,
                  onTap: () => _pickDoctor(context, doctors),
                ),
                const SizedBox(height: 20),
                SlotPicker(
                  key: ValueKey((
                    draft.clinic?.id,
                    department.id,
                    draft.doctor?.id,
                  )),
                  clinic: draft.clinic!,
                  department: department,
                  doctor: draft.doctor,
                  selected: startAt,
                  onChanged: cubit.selectTime,
                ),
              ],
            ],
          ),
        ),
        AppointmentBottomBar(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (startAt != null) ...[
                Row(
                  children: [
                    AppText(l10n.bookingSelectedTime, size: 14),
                    const SizedBox(width: 12),
                    Expanded(
                      child: AppText(
                        '${formatTime(startAt)}, ${formatDay(context, startAt)}',
                        textAlign: TextAlign.end,
                        style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
              ],
              AppButton(
                label: l10n.bookingNextReview,
                width: double.infinity,
                onPressed: startAt == null
                    ? null
                    : () => cubit.goTo(BookingStep.review),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

/// Lối vào kiểm tra triệu chứng khi chưa biết khám khoa nào.
class _SymptomCheckCard extends StatelessWidget {
  const _SymptomCheckCard({required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final ink = AppColors.confirmedInkColor;
    return Material(
      color: AppColors.confirmedTintColor,
      borderRadius: BorderRadius.circular(10),
      clipBehavior: Clip.antiAlias,
      child: ListTile(
        leading: Icon(Icons.fact_check_outlined, color: ink),
        title: AppText(
          l10n.symptomCheck,
          style: TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.bold,
            color: ink,
          ),
        ),
        subtitle: AppText(
          l10n.symptomCheckHint,
          style: TextStyle(fontSize: 13, color: ink),
        ),
        trailing: Icon(Icons.chevron_right, color: ink),
        onTap: onTap,
      ),
    );
  }
}
