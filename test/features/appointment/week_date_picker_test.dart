import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:luong_y_app/features/appointment/presentation/widgets/week_date_picker.dart';

import '../../helpers/test_helpers.dart';

void main() {
  // 24/12/2026 là thứ năm; khoảng chọn kéo qua ba tuần và qua năm mới.
  Future<List<DateTime>> pump(
    WidgetTester tester, {
    Locale locale = const Locale('vi'),
    DateTime? selected,
  }) async {
    final picked = <DateTime>[];
    await tester.pumpWidget(
      localizedApp(
        locale: locale,
        WeekDatePicker(
          firstDay: DateTime(2026, 12, 23),
          lastDay: DateTime(2027, 1, 5),
          selected: selected ?? DateTime(2026, 12, 24),
          counts: {DateTime(2026, 12, 24): 2},
          onSelected: picked.add,
        ),
      ),
    );
    await tester.pumpAndSettle();
    return picked;
  }

  VoidCallback? onPressed(WidgetTester tester, IconData icon) => tester
      .widget<IconButton>(find.widgetWithIcon(IconButton, icon))
      .onPressed;

  testWidgets('hiện tuần, thứ viết gọn và số lịch đã đặt', (tester) async {
    await pump(tester);
    expect(find.text('21/12 – 27/12/2026'), findsOneWidget);
    for (final label in ['T2', 'T3', 'T4', 'T5', 'T6', 'T7', 'CN', '2']) {
      expect(find.text(label), findsOneWidget);
    }
    expect(
      find.bySemanticsLabel(RegExp('24 tháng 12.*Đã đặt 2 lịch', dotAll: true)),
      findsOneWidget,
    );
  });

  testWidgets('chọn ngày trả về giờ máy; ngày ngoài khoảng không chọn được', (
    tester,
  ) async {
    final picked = await pump(tester);
    await tester.tap(find.text('22'));
    expect(picked, isEmpty);
    await tester.tap(find.text('25'));
    expect(picked, [DateTime(2026, 12, 25)]);
    expect(picked.single.isUtc, isFalse);
  });

  testWidgets('nút và vuốt đổi tuần, dừng ở hai đầu', (tester) async {
    final picked = await pump(tester);
    expect(onPressed(tester, Icons.chevron_left), isNull);
    await tester.tap(find.byIcon(Icons.chevron_right));
    await tester.pumpAndSettle();
    expect(find.text('28/12 – 03/01/2027'), findsOneWidget);
    await tester.tap(find.text('30'));
    expect(picked, [DateTime(2026, 12, 30)]);

    await tester.fling(find.text('30'), const Offset(-300, 0), 1000);
    await tester.pumpAndSettle();
    expect(find.text('04/01 – 10/01/2027'), findsOneWidget);
    expect(onPressed(tester, Icons.chevron_right), isNull);
    await tester.tap(find.byIcon(Icons.chevron_left));
    await tester.pumpAndSettle();
    expect(find.text('28/12 – 03/01/2027'), findsOneWidget);
  });

  testWidgets('ngày đang chọn đã qua thì vẫn mở được', (tester) async {
    await pump(tester, selected: DateTime(2026, 12, 1));
    expect(find.text('21/12 – 27/12/2026'), findsOneWidget);
  });

  for (final language in ['en', 'zh']) {
    testWidgets('hiện được bằng $language', (tester) async {
      await pump(tester, locale: Locale(language));
      expect(find.byType(WeekDayCell), findsNWidgets(7));
    });
  }
}
