import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:luong_y_app/shared/widgets/app_search.dart';

import '../../helpers/test_helpers.dart';

void main() {
  testWidgets('gõ thì báo, bấm xoá thì trả chuỗi rỗng và ẩn nút', (
    tester,
  ) async {
    final values = <String>[];
    await tester.pumpWidget(
      localizedApp(AppSearch(hintText: 'Tìm', onChanged: values.add)),
    );
    expect(find.text('Tìm'), findsOneWidget);
    expect(find.byIcon(Icons.cancel), findsNothing);
    await tester.enterText(find.byType(TextField), 'abc');
    await tester.pump();
    await tester.tap(find.byIcon(Icons.cancel));
    await tester.pump();
    expect(values, ['abc', '']);
    expect(find.byIcon(Icons.cancel), findsNothing);
  });

  testWidgets('dùng được controller bên ngoài', (tester) async {
    final controller = TextEditingController(text: 'sẵn');
    addTearDown(controller.dispose);
    await tester.pumpWidget(
      localizedApp(AppSearch(hintText: 'Tìm', controller: controller)),
    );
    expect(find.text('sẵn'), findsOneWidget);
    await tester.pumpWidget(const SizedBox());
    controller.text = 'vẫn dùng được';
  });
}
