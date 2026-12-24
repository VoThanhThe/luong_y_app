import 'dart:async';
import 'dart:io';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

/// Flutter tự gọi file này trước mọi test. Font mặc định của môi trường test
/// có chữ rất rộng, làm bố cục tràn giả, nên nạp font thật của app.
Future<void> testExecutable(FutureOr<void> Function() testMain) async {
  TestWidgetsFlutterBinding.ensureInitialized();
  final bytes = File('assets/fonts/NotoSans.ttf').readAsBytesSync();
  // 'Itim' được gọi trong code nhưng app không kèm font này.
  for (final family in ['NotoSans', 'Itim']) {
    final loader = FontLoader(family)
      ..addFont(Future.value(ByteData.sublistView(bytes)));
    await loader.load();
  }
  await testMain();
}
