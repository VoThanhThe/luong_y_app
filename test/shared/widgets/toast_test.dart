import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:luong_y_app/shared/widgets/toast.dart';

import '../../helpers/test_helpers.dart';

void main() {
  Future<BuildContext> pumpHost(WidgetTester tester) async {
    await tester.pumpWidget(localizedApp(const SizedBox(key: Key('host'))));
    return tester.element(find.byKey(const Key('host')));
  }

  const entrance = Duration(milliseconds: 400);

  testWidgets('hiện title và message rồi tự tắt sau 3 giây', (tester) async {
    final context = await pumpHost(tester);
    Toast.show.error(context, 'Nội dung', title: 'Tiêu đề');
    await tester.pump();
    await tester.pump(entrance);
    expect(find.text('Tiêu đề'), findsOneWidget);
    expect(find.text('Nội dung'), findsOneWidget);

    await tester.pump(const Duration(seconds: 3));
    await tester.pump();
    expect(find.text('Nội dung'), findsNothing);
  });

  testWidgets('toast mới thay toast cũ và vẫn đủ thời lượng', (tester) async {
    final context = await pumpHost(tester);
    Toast.show.info(context, 'Cũ');
    await tester.pump();
    await tester.pump(const Duration(seconds: 2));
    Toast.show.warning(context, 'Mới');
    await tester.pump();
    expect(find.text('Cũ'), findsNothing);

    await tester.pump(const Duration(seconds: 2));
    expect(find.text('Mới'), findsOneWidget);
    await tester.pump(const Duration(seconds: 1));
    await tester.pump();
    expect(find.text('Mới'), findsNothing);
  });

  testWidgets('chạm để tắt ngay', (tester) async {
    final context = await pumpHost(tester);
    Toast.show.success(context, 'Xong');
    await tester.pump();
    await tester.pump(entrance);
    await tester.tap(find.text('Xong'));
    await tester.pump();
    expect(find.text('Xong'), findsNothing);
  });

  testWidgets('nút hành động tắt toast rồi gọi onAction', (tester) async {
    final context = await pumpHost(tester);
    var actions = 0;
    Toast.show.info(
      context,
      'Mã mới',
      actionLabel: 'Điền',
      onAction: () => actions++,
    );
    await tester.pump();
    await tester.pump(entrance);
    await tester.tap(find.text('Điền'));
    await tester.pump();
    expect(actions, 1);
    expect(find.text('Mã mới'), findsNothing);
  });

  testWidgets('app xuống nền thì toast tắt', (tester) async {
    final context = await pumpHost(tester);
    Toast.show.success(context, 'Xong');
    await tester.pump();

    for (final state in [
      AppLifecycleState.inactive,
      AppLifecycleState.hidden,
      AppLifecycleState.paused,
      AppLifecycleState.hidden,
      AppLifecycleState.inactive,
      AppLifecycleState.resumed,
    ]) {
      tester.binding.handleAppLifecycleStateChanged(state);
    }
    await tester.pump();
    expect(find.text('Xong'), findsNothing);
  });

  testWidgets('toast thoát nằm ở nửa dưới, toast thường ở nửa trên', (
    tester,
  ) async {
    final context = await pumpHost(tester);
    final middle = tester.getCenter(find.byType(MaterialApp)).dy;

    Toast.show.success(context, 'Trên');
    await tester.pump();
    await tester.pump(entrance);
    expect(tester.getCenter(find.text('Trên')).dy, lessThan(middle));

    Toast.show.exit(context, 'Dưới');
    await tester.pump();
    await tester.pump(entrance);
    expect(tester.getCenter(find.text('Dưới')).dy, greaterThan(middle));

    await tester.pump(const Duration(seconds: 2));
  });
}
