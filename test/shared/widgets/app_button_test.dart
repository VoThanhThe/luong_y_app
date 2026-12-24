import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:luong_y_app/shared/widgets/app_button.dart';
import 'package:luong_y_app/shared/widgets/app_loading.dart';

import '../../helpers/test_helpers.dart';

typedef _Builder = AppButton Function(VoidCallback? onPressed, bool isLoading);

void main() {
  final variants = <String, _Builder>{
    'filled': (onPressed, isLoading) =>
        AppButton(label: 'Gửi', onPressed: onPressed, isLoading: isLoading),
    'outlined': (onPressed, isLoading) => AppButton.outlined(
      label: 'Gửi',
      onPressed: onPressed,
      isLoading: isLoading,
    ),
    'text': (onPressed, isLoading) => AppButton.text(
      label: 'Gửi',
      onPressed: onPressed,
      isLoading: isLoading,
    ),
  };

  for (final MapEntry(key: name, value: build) in variants.entries) {
    testWidgets('$name: bấm được, đang tải thì hiện vòng xoay và chặn bấm', (
      tester,
    ) async {
      var taps = 0;
      Widget host(bool isLoading) =>
          localizedApp(Center(child: build(() => taps++, isLoading)));

      await tester.pumpWidget(host(false));
      await tester.tap(find.text('Gửi'));
      expect(taps, 1);

      await tester.pumpWidget(host(true));
      expect(find.text('Gửi'), findsNothing);
      expect(find.byType(AppLoading), findsOneWidget);
      await tester.tap(find.byType(AppButton), warnIfMissed: false);
      expect(taps, 1);
    });

    testWidgets('$name: onPressed null thì vẫn hiện chữ, không lỗi', (
      tester,
    ) async {
      await tester.pumpWidget(localizedApp(Center(child: build(null, false))));
      await tester.tap(find.text('Gửi'), warnIfMissed: false);
      expect(find.text('Gửi'), findsOneWidget);
    });
  }
}
