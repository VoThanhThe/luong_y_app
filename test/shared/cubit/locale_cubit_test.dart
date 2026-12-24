import 'dart:ui';

import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:luong_y_app/core/storage/app_preferences.dart';
import 'package:luong_y_app/shared/cubit/locale_cubit.dart';

import '../../helpers/test_helpers.dart';

void main() {
  late AppPreferences preferences;

  setUp(() async => preferences = await createPreferences());

  test('mặc định là tiếng Việt', () {
    expect(LocaleCubit(preferences).state, const Locale('vi'));
  });

  test('khôi phục ngôn ngữ đã lưu', () async {
    preferences = await createPreferences({'language': 'zh'});
    expect(LocaleCubit(preferences).state, const Locale('zh'));
  });

  test('mã ngôn ngữ đã lưu không hỗ trợ thì về tiếng Việt', () async {
    preferences = await createPreferences({'language': 'fr'});
    expect(LocaleCubit(preferences).state, const Locale('vi'));
  });

  blocTest<LocaleCubit, Locale>(
    'đổi ngôn ngữ thì phát state mới và lưu lại',
    build: () => LocaleCubit(preferences),
    act: (cubit) => cubit.change('en'),
    expect: () => [const Locale('en')],
    verify: (_) => expect(preferences.languageCode, 'en'),
  );

  blocTest<LocaleCubit, Locale>(
    'chọn lại ngôn ngữ hiện tại thì không phát state',
    build: () => LocaleCubit(preferences),
    act: (cubit) => cubit.change('vi'),
    expect: () => <Locale>[],
  );
}
