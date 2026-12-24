import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:luong_y_app/features/profile/providers/profile_provider.dart';

void main() {
  testWidgets('hiện app bar khi cuộn quá ngưỡng, ẩn khi về đầu', (
    tester,
  ) async {
    final provider = ProfileProvider();
    addTearDown(provider.dispose);
    var notifications = 0;
    provider.addListener(() => notifications++);
    final controller = ScrollController();
    addTearDown(controller.dispose);

    await tester.pumpWidget(
      MaterialApp(
        home: NotificationListener<ScrollNotification>(
          onNotification: (info) {
            provider.handleScroll(info);
            return false;
          },
          child: SingleChildScrollView(
            controller: controller,
            child: const SizedBox(height: 3000),
          ),
        ),
      ),
    );

    controller.jumpTo(provider.scrollThreshold);
    expect(provider.showCustomAppBar, isFalse);

    controller.jumpTo(200);
    controller.jumpTo(300);
    expect(provider.showCustomAppBar, isTrue);
    expect(notifications, 1);

    controller.jumpTo(0);
    expect(provider.showCustomAppBar, isFalse);
    expect(notifications, 2);
  });
}
