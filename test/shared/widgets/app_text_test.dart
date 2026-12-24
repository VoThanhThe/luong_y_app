import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:luong_y_app/shared/widgets/app_text.dart';

import '../../helpers/test_helpers.dart';

void main() {
  testWidgets('hiển thị nguyên chuỗi được truyền vào', (tester) async {
    await tester.pumpWidget(localizedApp(const AppText('Xin chào')));
    expect(find.text('Xin chào'), findsOneWidget);
  });

  testWidgets('uppercase viết hoa cả dấu tiếng Việt', (tester) async {
    await tester.pumpWidget(
      localizedApp(const AppText('Đăng ký', uppercase: true)),
    );
    expect(find.text('ĐĂNG KÝ'), findsOneWidget);
  });

  testWidgets('size được ưu tiên hơn fontSize trong style', (tester) async {
    await tester.pumpWidget(
      localizedApp(
        const AppText('A', size: 30, style: TextStyle(fontSize: 12)),
      ),
    );
    expect(tester.widget<Text>(find.text('A')).style?.fontSize, 30);
  });

  for (final (size, expected) in [
    (const Size(400, 800), 16.0),
    (const Size(800, 1200), 20.0),
  ]) {
    testWidgets('cỡ chữ mặc định ở màn ${size.width} là $expected', (
      tester,
    ) async {
      tester.view.physicalSize = size;
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);

      await tester.pumpWidget(localizedApp(const AppText('A')));

      expect(tester.widget<Text>(find.text('A')).style?.fontSize, expected);
    });
  }
}
