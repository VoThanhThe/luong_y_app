import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/localization/l10n_extension.dart';
import '../../../../shared/widgets/app_button.dart';
import '../../../../shared/widgets/app_scaffold.dart';
import '../../../../shared/widgets/app_text.dart';
import '../../domain/entities/appointment.dart';
import '../widgets/appointment_section.dart';

/// Lựa chọn bác sĩ; [doctor] `null` là để phòng khám sắp xếp. Bọc lại để phân
/// biệt với việc quay lại mà không chọn.
class DoctorChoice extends Equatable {
  const DoctorChoice(this.doctor);

  final Doctor? doctor;

  @override
  List<Object?> get props => [doctor];
}

/// Truyền qua `extra` của route.
class DoctorPickerArgs {
  const DoctorPickerArgs({required this.doctors, this.selected});

  final List<Doctor> doctors;
  final Doctor? selected;
}

/// Chọn bác sĩ của một chuyên khoa. Đóng lại kèm [DoctorChoice] khi xác nhận.
class DoctorPickerScreen extends StatefulWidget {
  const DoctorPickerScreen({super.key, required this.args});

  final DoctorPickerArgs args;

  @override
  State<DoctorPickerScreen> createState() => _DoctorPickerScreenState();
}

class _DoctorPickerScreenState extends State<DoctorPickerScreen> {
  late var _choice = DoctorChoice(widget.args.selected);

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return AppScaffold(
      title: l10n.appointmentDoctor,
      isShowBackButton: true,
      body: Column(
        children: [
          Expanded(
            child: RadioGroup<DoctorChoice>(
              groupValue: _choice,
              onChanged: (value) => setState(() => _choice = value!),
              child: ListView(
                padding: const EdgeInsets.all(16),
                children: [
                  _DoctorTile(
                    choice: const DoctorChoice(null),
                    title: l10n.appointmentAnyDoctor,
                    hint: l10n.doctorAnyHint,
                    isSelected: _choice.doctor == null,
                  ),
                  for (final doctor in widget.args.doctors)
                    _DoctorTile(
                      choice: DoctorChoice(doctor),
                      title: doctor.name,
                      hint: l10n.doctorChosenHint,
                      isSelected: _choice.doctor == doctor,
                    ),
                ],
              ),
            ),
          ),
          AppointmentBottomBar(
            child: AppButton(
              label: l10n.doctorConfirm,
              width: double.infinity,
              onPressed: () => context.pop(_choice),
            ),
          ),
        ],
      ),
    );
  }
}

class _DoctorTile extends StatelessWidget {
  const _DoctorTile({
    required this.choice,
    required this.title,
    required this.hint,
    required this.isSelected,
  });

  final DoctorChoice choice;
  final String title;
  final String hint;
  final bool isSelected;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(bottom: 10),
    child: Material(
      color: isSelected ? AppColors.confirmedTintColor : AppColors.whiteColor,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: BorderSide(
          color: isSelected
              ? AppColors.primaryDarkColor
              : AppColors.transparentColor,
        ),
      ),
      clipBehavior: Clip.antiAlias,
      child: RadioListTile<DoctorChoice>(
        value: choice,
        activeColor: AppColors.primaryDarkColor,
        contentPadding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
        title: AppText(
          title,
          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
        ),
        subtitle: AppText(
          hint,
          style: TextStyle(fontSize: 13, color: AppColors.grayDarkColor),
        ),
      ),
    ),
  );
}
