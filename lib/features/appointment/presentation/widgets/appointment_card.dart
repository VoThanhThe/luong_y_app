import 'package:flutter/material.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/localization/l10n_extension.dart';
import '../../../../shared/widgets/app_text.dart';
import '../../domain/entities/appointment.dart';
import 'appointment_formatters.dart';

class AppointmentCardAction {
  const AppointmentCardAction({
    required this.label,
    required this.onPressed,
    this.isDestructive = false,
  });

  final String label;
  final VoidCallback onPressed;
  final bool isDestructive;
}

/// Card dùng chung cho mọi trạng thái; khác nhau ở màu, chữ và [actions].
class AppointmentCard extends StatelessWidget {
  const AppointmentCard({
    super.key,
    required this.appointment,
    required this.onTap,
    this.actions = const [],
  });

  final Appointment appointment;
  final VoidCallback onTap;
  final List<AppointmentCardAction> actions;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final note = appointment.note(l10n);
    final isCancelled = appointment.status == AppointmentStatus.cancelled;
    final muted = TextStyle(fontSize: 14, color: AppColors.grayDarkColor);

    return Material(
      color: AppColors.whiteColor,
      elevation: 1,
      shadowColor: AppColors.blackColor.withValues(alpha: 0.3),
      borderRadius: BorderRadius.circular(14),
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          InkWell(
            onTap: onTap,
            child: Padding(
              padding: const EdgeInsets.all(14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  AppointmentStatusBar(appointment: appointment),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      AppText(
                        formatTime(appointment.startAt),
                        style: TextStyle(
                          fontSize: 19,
                          fontWeight: FontWeight.bold,
                          decoration: isCancelled
                              ? TextDecoration.lineThrough
                              : null,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: AppText(
                          formatDay(context, appointment.startAt),
                          textAlign: TextAlign.end,
                          style: const TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  AppText(
                    appointment.department.name,
                    style: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  AppText(
                    appointment.doctor?.name ?? l10n.appointmentAnyDoctor,
                    style: muted,
                  ),
                  AppText(appointment.clinic.name, style: muted),
                  AppText(
                    l10n.appointmentPatient(appointment.patient.fullName),
                    style: muted,
                  ),
                  if (note != null) ...[
                    const SizedBox(height: 8),
                    AppText(note, style: const TextStyle(fontSize: 13)),
                  ],
                ],
              ),
            ),
          ),
          if (actions.isNotEmpty) ...[
            Divider(height: 1, color: AppColors.grayLightColor, thickness: 1),
            IntrinsicHeight(
              child: Row(
                children: [
                  for (final (index, action) in actions.indexed) ...[
                    if (index > 0)
                      VerticalDivider(
                        width: 1,
                        thickness: 1,
                        color: AppColors.grayLightColor,
                      ),
                    Expanded(child: _ActionButton(action)),
                  ],
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class _ActionButton extends StatelessWidget {
  const _ActionButton(this.action);

  final AppointmentCardAction action;

  @override
  Widget build(BuildContext context) => InkWell(
    onTap: action.onPressed,
    child: Container(
      constraints: const BoxConstraints(minHeight: 46),
      alignment: Alignment.center,
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 8),
      child: AppText(
        action.label,
        textAlign: TextAlign.center,
        style: TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.bold,
          color: action.isDestructive
              ? AppColors.cancelledInkColor
              : AppColors.primaryDarkColor,
        ),
      ),
    ),
  );
}

/// Khung màu ghi trạng thái, dùng ở card và màn chi tiết.
class AppointmentStatusBar extends StatelessWidget {
  const AppointmentStatusBar({super.key, required this.appointment});

  final Appointment appointment;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colors = appointment.statusColors;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
      decoration: BoxDecoration(
        color: colors.tint,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        children: [
          AppText(
            appointment.statusLabel(l10n),
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.bold,
              color: colors.ink,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: AppText(
              appointment.statusDetail(l10n, DateTime.now()),
              textAlign: TextAlign.end,
              style: TextStyle(fontSize: 13, color: colors.ink),
            ),
          ),
        ],
      ),
    );
  }
}
