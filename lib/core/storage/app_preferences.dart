import 'package:shared_preferences/shared_preferences.dart';

/// Dữ liệu không nhạy cảm lưu ở máy. Token và user nằm ở secure storage.
class AppPreferences {
  const AppPreferences(this._prefs);

  final SharedPreferences _prefs;

  static const _languageKey = 'language';
  static const _onboardingKey = 'is_onboarding_completed';

  String? get languageCode => _prefs.getString(_languageKey);

  Future<void> saveLanguageCode(String code) =>
      _prefs.setString(_languageKey, code);

  bool get isOnboardingCompleted => _prefs.getBool(_onboardingKey) ?? false;

  Future<void> saveOnboardingCompleted() =>
      _prefs.setBool(_onboardingKey, true);
}
