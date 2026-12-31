import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:luong_y_app/features/appointment/presentation/widgets/ticket_printer.dart';

import '../../helpers/test_helpers.dart';

void main() {
  late int printed;

  /// Đổi trạng thái khi in xong, giống màn phiếu khám.
  Widget app({required bool disableAnimations}) => localizedApp(
    MediaQuery(
      data: MediaQueryData(disableAnimations: disableAnimations),
      child: StatefulBuilder(
        builder: (_, setState) => Column(
          children: [
            TicketPrinter(
              onPrinted: () => setState(() => printed++),
              child: const SizedBox(height: 100),
            ),
            if (printed > 0) const Text('tải'),
          ],
        ),
      ),
    ),
  );

  setUp(() => printed = 0);

  testWidgets('chỉ báo một lần, sau khi in hết', (tester) async {
    await tester.pumpWidget(app(disableAnimations: false));
    await tester.pump(const Duration(milliseconds: 1700));
    expect(printed, 0);
    await tester.pumpAndSettle();
    expect(printed, 1);
    expect(find.text('tải'), findsOneWidget);
  });

  testWidgets('in xong thì máy in mờ hẳn, phiếu không xê dịch', (tester) async {
    await tester.pumpWidget(app(disableAnimations: false));
    double opacity() => tester
        .widget<FadeTransition>(
          find.descendant(
            of: find.byType(AnimatedOpacity),
            matching: find.byType(FadeTransition),
          ),
        )
        .opacity
        .value;
    await tester.pump(const Duration(milliseconds: 1790));
    expect(opacity(), 1);
    final top = tester.getTopLeft(find.byType(SizeTransition));

    // Phiếu phải đứng yên ở mọi khung hình trong lúc máy in ẩn đi.
    for (var i = 0; i < 12; i++) {
      await tester.pump(const Duration(milliseconds: 50));
      expect(tester.getTopLeft(find.byType(SizeTransition)), top);
    }
    expect(opacity(), 0);
  });

  testWidgets('giảm chuyển động thì phiếu hiện và báo xong ngay', (
    tester,
  ) async {
    await tester.pumpWidget(app(disableAnimations: true));
    await tester.pump();
    expect(tester.getSize(find.byType(SizeTransition)).height, 106);
    expect(printed, 1);
    expect(find.text('tải'), findsOneWidget);
  });
}
