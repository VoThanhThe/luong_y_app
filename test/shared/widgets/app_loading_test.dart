import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:luong_y_app/core/constants/app_colors.dart';
import 'package:luong_y_app/shared/widgets/app_loading.dart';
import 'package:luong_y_app/shared/widgets/app_refresh_indicator.dart';

import '../../helpers/test_helpers.dart';

void main() {
  testWidgets('cỡ lớn có logo tô màu chủ đạo, cỡ nhỏ chỉ có vòng xoay', (
    tester,
  ) async {
    await tester.pumpWidget(localizedApp(const Center(child: AppLoading())));
    expect(
      tester.widget<Image>(find.byType(Image)).color,
      AppColors.primaryColor,
    );
    expect(tester.getSize(find.byType(AppLoading)), const Size.square(44));

    await tester.pumpWidget(
      localizedApp(const Center(child: AppLoading(size: 20))),
    );
    expect(find.byType(Image), findsNothing);
    expect(find.byType(CircularProgressIndicator), findsOneWidget);
  });

  testWidgets('có tiến độ thì hiện phần trăm và không xoay', (tester) async {
    await tester.pumpWidget(
      localizedApp(const Center(child: AppLoading(size: 80, progress: 0.42))),
    );
    expect(find.text('42%'), findsOneWidget);
    await tester.pumpAndSettle(); // sẽ quá giờ nếu còn animation lặp
  });

  testWidgets('tắt hiệu ứng trong hệ thống thì đứng yên', (tester) async {
    await tester.pumpWidget(
      localizedApp(
        const MediaQuery(
          data: MediaQueryData(disableAnimations: true),
          child: Center(child: AppLoading(label: 'Đang tải')),
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('Đang tải'), findsOneWidget);
  });

  testWidgets('AppRefreshIndicator: kéo xuống gọi onRefresh, xong thì ẩn', (
    tester,
  ) async {
    final refresh = Completer<void>();
    var calls = 0;
    await tester.pumpWidget(
      localizedApp(
        AppRefreshIndicator(
          onRefresh: () {
            calls++;
            return refresh.future;
          },
          child: ListView(children: const [SizedBox(height: 2000)]),
        ),
      ),
    );

    await tester.fling(find.byType(ListView), const Offset(0, 400), 1000);
    for (var i = 0; i < 10; i++) {
      await tester.pump(const Duration(milliseconds: 100));
    }
    expect(calls, 1);
    expect(tester.widget<AppLoading>(find.byType(AppLoading)).progress, isNull);

    refresh.complete();
    await tester.pumpAndSettle();
    expect(find.byType(AppLoading), findsNothing);
  });
}
