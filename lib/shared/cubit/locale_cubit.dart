import 'dart:ui';

import 'package:flutter_bloc/flutter_bloc.dart';

import '../../core/storage/app_preferences.dart';

/// Ngôn ngữ hiện tại của app, được nhớ lại cho lần mở sau.
class LocaleCubit extends Cubit<Locale> {
  LocaleCubit(this._preferences) : super(_resolve(_preferences.languageCode));

  final AppPreferences _preferences;

  static const defaultLanguageCode = 'vi';
  static const supportedLanguageCodes = ['vi', 'en', 'zh'];

  static Locale _resolve(String? code) => Locale(
    supportedLanguageCodes.contains(code) ? code! : defaultLanguageCode,
  );

  Future<void> change(String languageCode) async {
    final locale = _resolve(languageCode);
    if (locale == state) return;
    await _preferences.saveLanguageCode(locale.languageCode);
    if (isClosed) return;
    emit(locale);
  }
}
