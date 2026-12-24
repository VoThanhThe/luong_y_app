import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../core/localization/l10n_extension.dart';
import 'toast.dart';

/// Android: bấm back lần đầu chỉ nhắc, bấm lần hai trong [duration] mới thoát.
/// Chỉ bọc màn gốc (không còn màn nào phía sau).
class DoubleBackToExit extends StatefulWidget {
  const DoubleBackToExit({
    super.key,
    required this.child,
    this.message,
    this.duration = const Duration(seconds: 2),
  });

  final Widget child;
  final String? message;
  final Duration duration;

  @override
  State<DoubleBackToExit> createState() => _DoubleBackToExitState();
}

class _DoubleBackToExitState extends State<DoubleBackToExit> {
  DateTime? _lastPressedAt;

  void _onPopInvoked(bool didPop, Object? result) {
    if (didPop) return;

    final now = DateTime.now();
    final isSecondPress =
        _lastPressedAt != null &&
        now.difference(_lastPressedAt!) <= widget.duration;

    if (isSecondPress) {
      SystemNavigator.pop();
      return;
    }

    _lastPressedAt = now;
    Toast.show.exit(
      context,
      widget.message ?? context.l10n.pressBackAgainToExit,
      duration: widget.duration,
    );
  }

  @override
  Widget build(BuildContext context) {
    if (defaultTargetPlatform != TargetPlatform.android) {
      return widget.child;
    }

    // Luôn false: nếu đọc Navigator.canPop() ở đây, giá trị sẽ bị cũ khi màn
    // này build lại trong lúc có màn con đang mở, rồi thoát app không nhắc.
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: _onPopInvoked,
      child: widget.child,
    );
  }
}
