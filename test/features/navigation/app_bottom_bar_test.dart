import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:luong_y_app/features/navigation/widgets/app_bottom_bar.dart';

import '../../helpers/test_helpers.dart';

void main() {
  testWidgets('máy hẹp, chữ lớn: ô đều nhau, bấm báo đúng vị trí', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(320, 640);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    var current = 0;
    await tester.pumpWidget(
      localizedApp(
        MediaQuery(
          data: const MediaQueryData(
            size: Size(320, 640),
            textScaler: TextScaler.linear(2),
          ),
          child: StatefulBuilder(
            builder: (_, setState) => AppBottomBar(
              currentIndex: current,
              onTap: (index) => setState(() => current = index),
              items: [
                for (final label in ['Home', 'Profile', 'Appointments', 'Set'])
                  AppBottomBarItem(
                    icon: Icons.home_outlined,
                    activeIcon: Icons.home,
                    label: label,
                  ),
              ],
            ),
          ),
        ),
      ),
    );
    final cells = find.byType(InkWell);
    final widths = {
      for (final cell in cells.evaluate()) cell.size!.width.round(),
    };
    expect(widths, hasLength(1));

    // Nền màu trượt tới đúng ô vừa bấm.
    for (final index in [3, 1, 0, 2]) {
      await tester.tap(cells.at(index));
      await tester.pumpAndSettle();
      expect(current, index);
      final pill = tester.getRect(
        find.descendant(
          of: find.byType(FractionallySizedBox),
          matching: find.byType(DecoratedBox),
        ),
      );
      expect(
        pill.center.dx,
        closeTo(tester.getCenter(cells.at(index)).dx, 0.5),
      );
    }
    expect(tester.takeException(), isNull);
  });
}
