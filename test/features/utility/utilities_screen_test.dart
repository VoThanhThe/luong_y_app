import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:luong_y_app/core/localization/l10n_extension.dart';
import 'package:luong_y_app/features/utility/utilities_screen.dart';
import 'package:luong_y_app/shared/cubit/locale_cubit.dart';

import '../../helpers/test_helpers.dart';

void main() {
  testWidgets('chọn ngôn ngữ thì giao diện đổi ngay và được lưu lại', (
    tester,
  ) async {
    final preferences = await createPreferences();
    await tester.pumpWidget(
      BlocProvider(
        create: (_) => LocaleCubit(preferences),
        child: BlocBuilder<LocaleCubit, Locale>(
          builder: (_, locale) => MaterialApp(
            locale: locale,
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            home: const UtilitiesScreen(),
          ),
        ),
      ),
    );
    expect(find.text('Đăng xuất'), findsOneWidget);

    for (final (row, option, confirm, code, logOut) in [
      ('Ngôn ngữ', 'Tiếng Anh', 'XÁC NHẬN', 'en', 'Log out'),
      ('Language', 'Chinese', 'CONFIRM', 'zh', '退出登录'),
      ('语言', '越南语', '确认', 'vi', 'Đăng xuất'),
    ]) {
      await tester.tap(find.text(row));
      await tester.pumpAndSettle();
      await tester.tap(find.text(option));
      await tester.pump();
      await tester.tap(find.text(confirm));
      await tester.pumpAndSettle();

      expect(find.text(logOut), findsOneWidget);
      expect(preferences.languageCode, code);
    }
  });
}
