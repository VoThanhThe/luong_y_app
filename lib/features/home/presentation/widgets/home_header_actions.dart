import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/localization/l10n_extension.dart';
import '../../../../core/router/app_routes.dart';

/// Nút quét mã và thông báo ở góc phải Trang chủ.
class HomeHeaderActions extends StatelessWidget {
  const HomeHeaderActions({super.key});

  @override
  Widget build(BuildContext context) => Row(
    mainAxisSize: MainAxisSize.min,
    children: [
      IconButton(
        icon: Icon(
          Icons.qr_code_scanner,
          color: AppColors.whiteColor,
          size: 28,
        ),
        tooltip: context.l10n.scanTitle,
        onPressed: () => context.push(AppRoutes.barcodeScan),
      ),
      IconButton(
        icon: Icon(
          Icons.notifications_outlined,
          color: AppColors.whiteColor,
          size: 28,
        ),
        tooltip: context.l10n.notifications,
        onPressed: () => context.push(AppRoutes.notifications),
      ),
    ],
  );
}
