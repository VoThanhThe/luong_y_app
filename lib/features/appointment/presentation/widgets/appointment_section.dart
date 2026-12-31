import 'package:flutter/material.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/localization/l10n_extension.dart';
import '../../../../shared/widgets/app_button.dart';
import '../../../../shared/widgets/app_text.dart';

/// Khối nền trắng có tiêu đề, kèm nút "Sửa" khi có [onEdit].
class AppointmentSection extends StatelessWidget {
  const AppointmentSection({
    super.key,
    this.title,
    this.onEdit,
    required this.child,
  });

  final String? title;
  final VoidCallback? onEdit;
  final Widget child;

  @override
  Widget build(BuildContext context) => Container(
    width: double.infinity,
    padding: const EdgeInsets.all(16),
    decoration: BoxDecoration(
      color: AppColors.whiteColor,
      borderRadius: BorderRadius.circular(14),
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (title != null)
          Row(
            children: [
              Expanded(
                child: AppText(
                  title!,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              if (onEdit != null)
                AppButton.text(
                  label: context.l10n.bookingEdit,
                  onPressed: onEdit,
                  color: AppColors.primaryDarkColor,
                ),
            ],
          ),
        if (title != null) const SizedBox(height: 10),
        child,
      ],
    ),
  );
}

/// Bảng nhãn, giá trị.
class AppointmentRows extends StatelessWidget {
  const AppointmentRows(this.rows, {super.key});

  final List<(String, String)> rows;

  @override
  Widget build(BuildContext context) => Column(
    children: [
      for (final (label, value) in rows)
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 4),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                width: 124,
                child: AppText(
                  label,
                  style: TextStyle(
                    fontSize: 14,
                    color: AppColors.grayDarkColor,
                  ),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: AppText(
                  value,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
        ),
    ],
  );
}

/// Thanh nút cố định ở đáy màn.
class AppointmentBottomBar extends StatelessWidget {
  const AppointmentBottomBar({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) => Container(
    decoration: BoxDecoration(
      color: AppColors.whiteColor,
      border: Border(top: BorderSide(color: AppColors.grayLightColor)),
    ),
    child: SafeArea(
      top: false,
      child: Padding(padding: const EdgeInsets.all(16), child: child),
    ),
  );
}

/// Thông báo giữa màn, kèm một nút: dùng cho trạng thái trống và lỗi.
class AppointmentMessage extends StatelessWidget {
  const AppointmentMessage({
    super.key,
    required this.icon,
    required this.message,
    required this.actionLabel,
    required this.onAction,
  });

  final IconData icon;
  final String message;
  final String actionLabel;
  final VoidCallback onAction;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.all(32),
    child: Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 56, color: AppColors.primaryLightColor),
        const SizedBox(height: 12),
        AppText(message, textAlign: TextAlign.center),
        const SizedBox(height: 16),
        AppButton(label: actionLabel, onPressed: onAction),
      ],
    ),
  );
}
