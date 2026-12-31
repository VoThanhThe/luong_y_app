import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../../core/constants/app_colors.dart';

/// Khe máy in nhả [child] ra từng nấc, chạy một lần khi mở màn. In xong khe mờ
/// dần nhưng vẫn giữ chỗ để phiếu đứng yên.
///
/// Máy bật chế độ giảm chuyển động thì hiện luôn cả tờ.
class TicketPrinter extends StatefulWidget {
  const TicketPrinter({super.key, required this.child, this.onPrinted});

  final Widget child;

  /// Gọi một lần khi cả tờ đã ra khỏi khe.
  final VoidCallback? onPrinted;

  @override
  State<TicketPrinter> createState() => _TicketPrinterState();
}

class _TicketPrinterState extends State<TicketPrinter>
    with SingleTickerProviderStateMixin {
  static const _steps = 10;
  static const _hideDuration = Duration(milliseconds: 350);

  late final AnimationController _controller =
      AnimationController(
          vsync: this,
          duration: const Duration(milliseconds: 1800),
        )
        ..addListener(_vibrateOnStep)
        ..addStatusListener(_notifyWhenPrinted);
  late final Animation<double> _paper = _controller.drive(
    CurveTween(curve: const _PrinterCurve(_steps)),
  );
  int _lastStep = 0;
  bool _isPrinted = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (MediaQuery.disableAnimationsOf(context)) {
      _controller.value = 1;
    } else if (_controller.isDismissed) {
      _controller.forward();
    }
  }

  void _notifyWhenPrinted(AnimationStatus status) {
    if (status != AnimationStatus.completed) return;
    // Khi giảm chuyển động, hiệu ứng xong ngay trong lúc dựng giao diện nên
    // phải đợi hết khung hình mới báo ra ngoài.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      setState(() => _isPrinted = true);
      widget.onPrinted?.call();
    });
    WidgetsBinding.instance.ensureVisualUpdate();
  }

  void _vibrateOnStep() {
    final step = (_controller.value * _steps).floor();
    if (step == _lastStep || !_controller.isAnimating) return;
    _lastStep = step;
    HapticFeedback.selectionClick();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Column(
    children: [
      AnimatedSlide(
        offset: Offset(0, _isPrinted ? -0.6 : 0),
        duration: _hideDuration,
        curve: Curves.easeIn,
        child: AnimatedOpacity(
          opacity: _isPrinted ? 0 : 1,
          duration: _hideDuration,
          child: Container(
            height: 20,
            alignment: Alignment.center,
            padding: const EdgeInsets.symmetric(horizontal: 10),
            decoration: BoxDecoration(
              color: AppColors.primaryDarkColor,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Container(
              height: 4,
              decoration: BoxDecoration(
                color: AppColors.blackColor,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          ),
        ),
      ),
      // Mép dưới của phiếu ra trước, phần chưa in bị khe che lại.
      SizeTransition(
        sizeFactor: _paper,
        alignment: Alignment.bottomCenter,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(14, 0, 14, 6),
          child: widget.child,
        ),
      ),
    ],
  );
}

/// Giật từng nấc như máy in nhiệt.
class _PrinterCurve extends Curve {
  const _PrinterCurve(this.steps);

  final int steps;

  @override
  double transformInternal(double t) {
    final scaled = t * steps;
    final step = scaled.floor();
    final moved = ((scaled - step) / 0.6).clamp(0.0, 1.0);
    return (step + Curves.easeOut.transform(moved)) / steps;
  }
}
