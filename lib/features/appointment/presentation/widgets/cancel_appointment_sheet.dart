import 'package:flutter/material.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/localization/l10n_extension.dart';
import '../../../../shared/widgets/app_button.dart';
import '../../../../shared/widgets/app_text.dart';
import '../../domain/entities/appointment.dart';
import 'appointment_formatters.dart';
import 'choice_tile.dart';

/// Bảng xác nhận huỷ; đóng lại kèm lý do nếu người dùng đồng ý huỷ.
class CancelAppointmentSheet extends StatefulWidget {
  const CancelAppointmentSheet({super.key, required this.appointment});

  final Appointment appointment;

  @override
  State<CancelAppointmentSheet> createState() => _CancelAppointmentSheetState();
}

class _CancelAppointmentSheetState extends State<CancelAppointmentSheet> {
  CancelReason? _reason;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final item = widget.appointment;
    final reason = _reason;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AppText(
          l10n.cancelTitle,
          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 4),
        AppText(
          '${formatTime(item.startAt)}, ${formatDay(context, item.startAt)}',
          size: 14,
        ),
        const SizedBox(height: 14),
        FieldLabel(l10n.cancelReasonLabel, isRequired: true),
        for (final value in CancelReason.values)
          ChoiceTile(
            label: cancelReasonLabel(l10n, value),
            isSelected: value == reason,
            onTap: () => setState(() => _reason = value),
          ),
        if (item.isPaid) ...[
          const SizedBox(height: 8),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: AppColors.cancelledTintColor,
              borderRadius: BorderRadius.circular(8),
            ),
            child: AppText(
              item.refundsOnCancel(DateTime.now())
                  ? l10n.cancelWillRefund
                  : l10n.cancelNoRefund,
              style: TextStyle(
                fontSize: 14,
                color: AppColors.cancelledInkColor,
              ),
            ),
          ),
        ],
        const SizedBox(height: 16),
        Row(
          children: [
            Expanded(
              child: AppButton.outlined(
                label: l10n.cancelKeep,
                onPressed: () => Navigator.pop(context),
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: AppButton(
                label: l10n.appointmentCancel,
                color: AppColors.cancelledInkColor,
                onPressed: reason == null
                    ? null
                    : () => Navigator.pop(context, reason),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
