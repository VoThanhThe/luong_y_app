import 'package:flutter_test/flutter_test.dart';

import '../../helpers/test_helpers.dart';

void main() {
  test('mặc định: chưa chọn ngôn ngữ, chưa xem onboarding', () async {
    final preferences = await createPreferences();

    expect(preferences.languageCode, isNull);
    expect(preferences.isOnboardingCompleted, isFalse);
  });

  test('đọc lại được giá trị đã lưu', () async {
    final preferences = await createPreferences();

    await preferences.saveLanguageCode('en');
    await preferences.saveOnboardingCompleted();

    expect(preferences.languageCode, 'en');
    expect(preferences.isOnboardingCompleted, isTrue);
  });

  test(
    'giữ nguyên key cũ để người dùng cập nhật app không mất cài đặt',
    () async {
      final preferences = await createPreferences({
        'language': 'zh',
        'is_onboarding_completed': true,
      });

      expect(preferences.languageCode, 'zh');
      expect(preferences.isOnboardingCompleted, isTrue);
    },
  );
}
