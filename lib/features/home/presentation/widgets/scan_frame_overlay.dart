import 'dart:math';

import 'package:flutter/material.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../shared/widgets/app_text.dart';

/// Lớp phủ tối, chừa khung quét có bốn góc và vạch quét chạy lên xuống.
class ScanFrameOverlay extends StatefulWidget {
  const ScanFrameOverlay({super.key, required this.hint});

  /// Câu hướng dẫn nằm dưới khung quét.
  final String hint;

  @override
  State<ScanFrameOverlay> createState() => _ScanFrameOverlayState();
}

class _ScanFrameOverlayState extends State<ScanFrameOverlay>
    with SingleTickerProviderStateMixin {
  late final _scanLine = AnimationController(
    vsync: this,
    duration: const Duration(seconds: 2),
  )..repeat(reverse: true);

  late final _scanLinePosition = CurvedAnimation(
    parent: _scanLine,
    curve: Curves.easeInOut,
  );

  @override
  void dispose() {
    _scanLinePosition.dispose();
    _scanLine.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final size = constraints.biggest;
        final side = min(280.0, min(size.width * 0.7, size.height * 0.38));
        // Đặt cao hơn giữa màn hình một chút để chừa chỗ cho bảng điều khiển.
        final frame = Rect.fromCenter(
          center: Offset(size.width / 2, size.height * 0.42),
          width: side,
          height: side,
        );
        return Stack(
          children: [
            Positioned.fill(
              child: RepaintBoundary(
                child: CustomPaint(
                  painter: _ScanFramePainter(
                    frame: frame,
                    progress: _scanLinePosition,
                    accentColor: AppColors.primaryLightColor,
                    maskColor: AppColors.blackColor.withValues(alpha: 0.55),
                  ),
                ),
              ),
            ),
            Positioned(
              top: frame.bottom + 20,
              left: 32,
              right: 32,
              child: AppText(
                widget.hint,
                textAlign: TextAlign.center,
                style: TextStyle(color: AppColors.whiteColor, fontSize: 14),
              ),
            ),
          ],
        );
      },
    );
  }
}

class _ScanFramePainter extends CustomPainter {
  _ScanFramePainter({
    required this.frame,
    required this.progress,
    required this.accentColor,
    required this.maskColor,
  }) : super(repaint: progress);

  static const _radius = 24.0;
  static const _cornerLength = 24.0;

  final Rect frame;
  final Animation<double> progress;
  final Color accentColor;
  final Color maskColor;

  @override
  void paint(Canvas canvas, Size size) {
    final hole = RRect.fromRectAndRadius(frame, const Radius.circular(_radius));
    canvas.drawDRRect(
      RRect.fromRectAndRadius(Offset.zero & size, Radius.zero),
      hole,
      Paint()..color = maskColor,
    );

    _paintCorners(canvas);
    _paintScanLine(canvas);
  }

  void _paintCorners(Canvas canvas) {
    final paint = Paint()
      ..color = accentColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = 5
      ..strokeCap = StrokeCap.round;

    // Vẽ góc trên bên trái rồi lật sang ba góc còn lại.
    final half = frame.width / 2;
    final corner = Path()
      ..moveTo(-half, -half + _radius + _cornerLength)
      ..lineTo(-half, -half + _radius)
      ..arcToPoint(
        Offset(-half + _radius, -half),
        radius: const Radius.circular(_radius),
      )
      ..lineTo(-half + _radius + _cornerLength, -half);

    for (final (x, y) in const [
      (1.0, 1.0),
      (-1.0, 1.0),
      (1.0, -1.0),
      (-1.0, -1.0),
    ]) {
      canvas
        ..save()
        ..translate(frame.center.dx, frame.center.dy)
        ..scale(x, y)
        ..drawPath(corner, paint)
        ..restore();
    }
  }

  void _paintScanLine(Canvas canvas) {
    const inset = 16.0;
    final y = frame.top + inset + (frame.height - inset * 2) * progress.value;
    final line = Rect.fromLTRB(
      frame.left + inset,
      y - 1.5,
      frame.right - inset,
      y + 1.5,
    );
    canvas.drawRect(
      line,
      Paint()
        ..shader = LinearGradient(
          colors: [
            accentColor.withValues(alpha: 0),
            accentColor,
            accentColor.withValues(alpha: 0),
          ],
        ).createShader(line),
    );
  }

  @override
  bool shouldRepaint(_ScanFramePainter oldDelegate) =>
      frame != oldDelegate.frame ||
      accentColor != oldDelegate.accentColor ||
      maskColor != oldDelegate.maskColor;
}
