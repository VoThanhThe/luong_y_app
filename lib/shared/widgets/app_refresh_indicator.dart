import 'package:custom_refresh_indicator/custom_refresh_indicator.dart';
import 'package:flutter/material.dart';

import 'app_loading.dart';

/// Thay cho [RefreshIndicator]: dùng [AppLoading] (logo + vòng xoay) làm spinner.
class AppRefreshIndicator extends StatelessWidget {
  const AppRefreshIndicator({
    super.key,
    required this.onRefresh,
    required this.child,
    this.size = 56,
  });

  final Future<void> Function() onRefresh;
  final Widget child;
  final double size;

  @override
  Widget build(BuildContext context) {
    return CustomMaterialIndicator(
      onRefresh: onRefresh,
      // AppLoading đã tự vẽ nền tròn + bóng, nên tắt nền mặc định của package.
      backgroundColor: Colors.transparent,
      elevation: 0,
      indicatorBuilder: (context, controller) => AppLoading(
        size: size,
        withBackground: true,
        // Đang kéo: vòng chạy theo độ kéo; đang tải: xoay liên tục.
        progress: controller.isLoading
            ? null
            : controller.value.clamp(0.0, 1.0),
      ),
      child: child,
    );
  }
}
