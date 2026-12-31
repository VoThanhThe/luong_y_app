import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/localization/l10n_extension.dart';
import '../../../../shared/widgets/app_button.dart';
import '../../../../shared/widgets/app_text.dart';
import '../../../../shared/widgets/toast.dart';
import '../../domain/entities/appointment.dart';
import '../cubit/appointment_detail_cubit.dart';
import '../widgets/appointment_detail_scope.dart';
import '../widgets/appointment_formatters.dart';
import '../widgets/appointment_section.dart';
import '../widgets/slot_picker.dart';

class RescheduleScreen extends StatelessWidget {
  const RescheduleScreen({super.key, required this.id});

  final String id;

  @override
  Widget build(BuildContext context) => AppointmentDetailScope(
    id: id,
    title: context.l10n.appointmentReschedule,
    onChanged: (context, _) {
      Toast.show.success(context, context.l10n.rescheduleSuccess);
      context.pop();
    },
    builder: (context, state, appointment) =>
        _Body(appointment: appointment, isBusy: state.isBusy),
  );
}

class _Body extends StatefulWidget {
  const _Body({required this.appointment, required this.isBusy});

  final Appointment appointment;
  final bool isBusy;

  @override
  State<_Body> createState() => _BodyState();
}

class _BodyState extends State<_Body> {
  DateTime? _startAt;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final item = widget.appointment;
    final startAt = _startAt;
    return Column(
      children: [
        Expanded(
          child: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              AppointmentSection(
                title: l10n.rescheduleCurrent,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    AppText(
                      '${formatTime(item.startAt)}, '
                      '${formatDay(context, item.startAt)}',
                    ),
                    const SizedBox(height: 6),
                    AppText(l10n.rescheduleHint, size: 13),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              SlotPicker(
                clinic: item.clinic,
                department: item.department,
                doctor: item.doctor,
                selected: startAt,
                onChanged: (value) => setState(() => _startAt = value),
              ),
            ],
          ),
        ),
        AppointmentBottomBar(
          child: AppButton(
            label: l10n.rescheduleConfirm,
            width: double.infinity,
            isLoading: widget.isBusy,
            onPressed: startAt == null
                ? null
                : () => context.read<AppointmentDetailCubit>().reschedule(
                    startAt,
                  ),
          ),
        ),
      ],
    );
  }
}
