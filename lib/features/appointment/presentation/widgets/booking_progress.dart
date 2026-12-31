import 'package:flutter/material.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/localization/l10n_extension.dart';
import '../../../../shared/widgets/app_text.dart';

/// Thanh 5 bước đặt lịch; [current] tính từ 0.
class BookingProgress extends StatelessWidget {
  const BookingProgress({super.key, required this.current});

  final int current;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final labels = [
      l10n.bookingStepInformation,
      l10n.bookingStepSchedule,
      l10n.bookingStepReview,
      l10n.bookingStepPayment,
      l10n.bookingStepTicket,
    ];
    return Container(
      color: AppColors.whiteColor,
      padding: const EdgeInsets.fromLTRB(12, 12, 12, 10),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          for (final (index, label) in labels.indexed)
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 2),
                child: Column(
                  children: [
                    Container(
                      height: 5,
                      decoration: BoxDecoration(
                        color: index <= current
                            ? AppColors.primaryColor
                            : AppColors.grayLightColor,
                        borderRadius: BorderRadius.circular(3),
                      ),
                    ),
                    const SizedBox(height: 4),
                    AppText(
                      label,
                      textAlign: TextAlign.center,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: index == current ? FontWeight.bold : null,
                        color: index <= current
                            ? AppColors.primaryDarkColor
                            : AppColors.grayDarkColor,
                      ),
                    ),
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }
}
