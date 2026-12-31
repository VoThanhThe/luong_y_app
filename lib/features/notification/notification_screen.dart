import 'package:flutter/material.dart';

import '../../core/localization/l10n_extension.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_images.dart';
import '../../shared/widgets/app_scaffold.dart';
import '../../shared/widgets/f_core_image.dart';
import '../../shared/widgets/app_text.dart';

class NotificationScreen extends StatefulWidget {
  const NotificationScreen({super.key});

  @override
  State<NotificationScreen> createState() => _NotificationScreenState();
}

class _NotificationScreenState extends State<NotificationScreen> {
  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return AppScaffold(
      title: l10n.notifications,
      isShowBackButton: true,
      backgroundColor: AppColors.whiteColor,
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          FCoreImage(AppImages.imgNoData, width: 200, height: 200),
          const SizedBox(height: 8),
          Center(
            child: AppText(l10n.noNotificationsYet,
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w500,
                color: AppColors.grayColor,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
