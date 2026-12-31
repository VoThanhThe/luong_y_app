import 'package:flutter/material.dart';

import '../../../core/constants/app_colors.dart';
import '../../../shared/widgets/app_text.dart';

class AppBottomBarItem {
  const AppBottomBarItem({
    required this.icon,
    required this.activeIcon,
    required this.label,
  });

  final IconData icon;
  final IconData activeIcon;
  final String label;
}

/// Thanh điều hướng dạng viên nổi, nền màu trượt theo tab đang chọn.
///
/// Dùng với `Scaffold(extendBody: true)`: nội dung chạy phía sau thanh, nên
/// phần cuộn phải chừa đáy bằng `MediaQuery.paddingOf(context).bottom`.
class AppBottomBar extends StatelessWidget {
  const AppBottomBar({
    super.key,
    required this.items,
    required this.currentIndex,
    required this.onTap,
  });

  final List<AppBottomBarItem> items;
  final int currentIndex;
  final ValueChanged<int> onTap;

  static const _height = 64.0;
  static const _radius = BorderRadius.all(Radius.circular(_height / 2));
  static const _curve = Curves.easeOutCubic;

  @override
  Widget build(BuildContext context) {
    final duration = MediaQuery.disableAnimationsOf(context)
        ? Duration.zero
        : const Duration(milliseconds: 320);
    return SafeArea(
      top: false,
      minimum: const EdgeInsets.fromLTRB(16, 0, 16, 12),
      child: Container(
        height: _height,
        decoration: BoxDecoration(
          color: AppColors.whiteColor,
          borderRadius: _radius,
          boxShadow: [
            BoxShadow(
              color: AppColors.blackColor.withValues(alpha: 0.14),
              blurRadius: 20,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        padding: const EdgeInsets.all(6),
        child: Stack(
          children: [
            AnimatedAlign(
              duration: duration,
              curve: _curve,
              alignment: Alignment(
                items.length < 2
                    ? 0
                    : currentIndex * 2 / (items.length - 1) - 1,
                0,
              ),
              child: FractionallySizedBox(
                widthFactor: 1 / items.length,
                heightFactor: 1,
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    borderRadius: _radius,
                    gradient: LinearGradient(
                      colors: [
                        AppColors.primaryColor,
                        AppColors.primaryDarkColor,
                      ],
                    ),
                  ),
                ),
              ),
            ),
            Material(
              type: MaterialType.transparency,
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  for (final (index, item) in items.indexed)
                    Expanded(
                      child: _Item(
                        item: item,
                        isSelected: index == currentIndex,
                        duration: duration,
                        onTap: () => onTap(index),
                      ),
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Item extends StatelessWidget {
  const _Item({
    required this.item,
    required this.isSelected,
    required this.duration,
    required this.onTap,
  });

  final AppBottomBarItem item;
  final bool isSelected;
  final Duration duration;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => Semantics(
    button: true,
    selected: isSelected,
    child: InkWell(
      onTap: onTap,
      borderRadius: AppBottomBar._radius,
      child: TweenAnimationBuilder(
        tween: Tween<double>(end: isSelected ? 1 : 0),
        duration: duration,
        curve: AppBottomBar._curve,
        builder: (context, value, _) {
          final color = Color.lerp(
            AppColors.grayDarkColor,
            AppColors.whiteColor,
            value,
          );
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 6),
            // Nhãn dài hoặc cỡ chữ hệ thống lớn thì thu lại cho vừa ô.
            child: FittedBox(
              fit: BoxFit.scaleDown,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Transform.scale(
                    scale: 1 + 0.08 * value,
                    child: Icon(
                      isSelected ? item.activeIcon : item.icon,
                      size: 24,
                      color: color,
                    ),
                  ),
                  const SizedBox(height: 2),
                  AppText(
                    item.label,
                    maxLines: 1,
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: isSelected
                          ? FontWeight.bold
                          : FontWeight.w500,
                      color: color,
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    ),
  );
}
