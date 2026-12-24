import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:luong_y_app/shared/widgets/double_back_to_exit.dart';

import '../../helpers/test_helpers.dart';

void main() {
  testWidgets('lần bấm thứ hai quá thời gian chờ thì chỉ nhắc lại', (
    tester,
  ) async {
    var exits = 0;
    final messenger = tester.binding.defaultBinaryMessenger;
    messenger.setMockMethodCallHandler(SystemChannels.platform, (call) async {
      if (call.method == 'SystemNavigator.pop') exits++;
      return null;
    });
    addTearDown(
      () => messenger.setMockMethodCallHandler(SystemChannels.platform, null),
    );
    await tester.pumpWidget(
      localizedApp(
        const DoubleBackToExit(
          message: 'Bấm lần nữa',
          duration: Duration(milliseconds: 20),
          child: SizedBox(),
        ),
      ),
    );

    await tester.binding.handlePopRoute();
    // Widget dùng đồng hồ thật nên phải chờ thật.
    await tester.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 60)),
    );
    await tester.binding.handlePopRoute();
    await tester.pump();

    expect(find.text('Bấm lần nữa'), findsOneWidget);
    expect(exits, 0);
    await tester.pumpAndSettle();
  });

  testWidgets('iOS không bị chặn thao tác quay lại', (tester) async {
    await tester.pumpWidget(
      localizedApp(const DoubleBackToExit(child: SizedBox())),
    );
    expect(find.byType(PopScope<Object?>), findsNothing);
  }, variant: TargetPlatformVariant.only(TargetPlatform.iOS));
}
