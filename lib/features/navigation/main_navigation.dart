import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../core/localization/l10n_extension.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_gradients.dart';
import '../../core/constants/app_icons.dart';
import '../../shared/widgets/f_core_image.dart';

class MainNavigation extends StatelessWidget {
  const MainNavigation({super.key, required this.navigationShell});

  /// Giữ trạng thái từng tab; thứ tự tab khai báo ở app_router.dart.
  final StatefulNavigationShell navigationShell;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Scaffold(
      body: navigationShell,
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: navigationShell.currentIndex,
        onTap: navigationShell.goBranch,
        backgroundColor: AppColors.whiteColor,

        type: BottomNavigationBarType.fixed,
        selectedItemColor: AppColors.primaryColor,
        unselectedItemColor: AppColors.grayColor,
        selectedFontSize: 12,
        unselectedFontSize: 12,
        items: [
          BottomNavigationBarItem(
            icon: Icon(Icons.folder_shared),
            label: l10n.profile,
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.notifications),
            label: l10n.notifications,
          ),
          BottomNavigationBarItem(
            icon: Container(
              padding: const EdgeInsets.all(8),
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: AppGradients.primaryGradient,
                  begin: Alignment.bottomRight,
                  end: Alignment.topLeft,
                ),
                shape: BoxShape.circle,
              ),
              child: FCoreImage(AppIcons.icLogo, width: 28, height: 28),
            ),
            label: l10n.home,
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.today),
            label: l10n.appointments,
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.pending),
            label: l10n.utilities,
          ),
        ],
      ),
    );
  }
}
