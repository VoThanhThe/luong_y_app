import 'package:flutter/widgets.dart';

import 'l10n/app_localizations.dart';

export 'l10n/app_localizations.dart';

extension L10nX on BuildContext {
  /// Chuỗi đã dịch theo ngôn ngữ hiện tại của app.
  AppLocalizations get l10n => AppLocalizations.of(this);
}
