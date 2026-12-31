import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../core/localization/l10n_extension.dart';
import 'widgets/app_bottom_bar.dart';

class MainNavigation extends StatelessWidget {
  const MainNavigation({super.key, required this.navigationShell});

  /// Giữ trạng thái từng tab; thứ tự tab khai báo ở app_router.dart.
  final StatefulNavigationShell navigationShell;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Scaffold(
      extendBody: true,
      body: navigationShell,
      bottomNavigationBar: AppBottomBar(
        currentIndex: navigationShell.currentIndex,
        onTap: navigationShell.goBranch,
        items: [
          AppBottomBarItem(
            icon: Icons.home_outlined,
            activeIcon: Icons.home,
            label: l10n.home,
          ),
          AppBottomBarItem(
            icon: Icons.folder_shared_outlined,
            activeIcon: Icons.folder_shared,
            label: l10n.profile,
          ),
          AppBottomBarItem(
            icon: Icons.calendar_month_outlined,
            activeIcon: Icons.calendar_month,
            label: l10n.appointments,
          ),
          AppBottomBarItem(
            icon: Icons.settings_outlined,
            activeIcon: Icons.settings,
            label: l10n.settings,
          ),
        ],
      ),
    );
  }
}
