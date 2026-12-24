import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

Map<String, dynamic> _readArb(String locale) =>
    jsonDecode(
          File('lib/core/localization/l10n/app_$locale.arb').readAsStringSync(),
        )
        as Map<String, dynamic>;

Set<String> _keys(Map<String, dynamic> arb) =>
    arb.keys.where((key) => !key.startsWith('@')).toSet();

Set<String> _placeholders(String message) =>
    RegExp(r'\{(\w+)\}').allMatches(message).map((m) => m[1]!).toSet();

void main() {
  final template = _readArb('vi');

  for (final locale in ['en', 'zh']) {
    group('app_$locale.arb', () {
      final arb = _readArb(locale);

      test('có đúng bộ key của bản tiếng Việt', () {
        expect(_keys(arb).difference(_keys(template)), isEmpty);
        expect(_keys(template).difference(_keys(arb)), isEmpty);
      });

      test('không có bản dịch rỗng và giữ đủ tham số', () {
        for (final key in _keys(template)) {
          final message = arb[key] as String;
          expect(message.trim(), isNotEmpty, reason: key);
          expect(
            _placeholders(message),
            _placeholders(template[key] as String),
            reason: key,
          );
        }
      });
    });
  }

  test('key đặt theo camelCase, không dùng kiểu app_text_001', () {
    for (final key in _keys(template)) {
      expect(key, matches(RegExp(r'^[a-z][a-zA-Z0-9]*$')));
    }
  });

  test('mọi key đều được dùng trong code', () {
    final source = Directory('lib')
        .listSync(recursive: true)
        .whereType<File>()
        .where((file) => file.path.endsWith('.dart'))
        .where((file) => !file.path.contains('app_localizations'))
        .map((file) => file.readAsStringSync())
        .join('\n');
    final unused = _keys(
      template,
    ).where((key) => !RegExp('l10n\\s*\\.$key\\b').hasMatch(source));
    expect(unused, isEmpty);
  });
}
