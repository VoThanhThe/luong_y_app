import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../core/constants/app_colors.dart';
import '../../core/constants/app_icons.dart';

/// Vòng tải của app: logo ở giữa, vòng xoay bên ngoài. Dưới 28px thì chỉ còn
/// vòng xoay đơn giản. Có [progress] thì vòng chạy theo tiến độ 0..1.
class AppLoading extends StatefulWidget {
  const AppLoading({
    super.key,
    this.size = 44,
    this.progress,
    this.withBackground = false,
    this.color,
    this.backgroundColor,
    this.assetPath = AppIcons.icLogo,
    this.label,
    this.enablePulse = true,
  });

  final double size;
  final double? progress;
  final bool withBackground;
  final Color? color;
  final Color? backgroundColor;

  /// Ảnh đơn sắc nền trong suốt; được tô lại theo [color].
  final String assetPath;
  final String? label;
  final bool enablePulse;

  static const double _minSizeForIcon = 28;

  @override
  State<AppLoading> createState() => _AppLoadingState();
}

class _AppLoadingState extends State<AppLoading> with TickerProviderStateMixin {
  late final AnimationController _rotationController;
  late final AnimationController _pulseController;
  late final AnimationController _dotController;

  bool _reduceMotion = false;

  bool get _isIndeterminate => widget.progress == null;

  bool get _isLarge => widget.size >= AppLoading._minSizeForIcon;

  bool get _hasLabel => widget.label != null && widget.label!.isNotEmpty;

  bool get _shouldAnimateRing => !_reduceMotion && _isIndeterminate && _isLarge;

  bool get _shouldAnimatePulse =>
      !_reduceMotion && widget.enablePulse && _isIndeterminate && _isLarge;

  bool get _shouldAnimateDots => !_reduceMotion && _hasLabel && _isLarge;

  @override
  void initState() {
    super.initState();

    // Khởi tạo controller nhưng không chạy animation ngay.
    _rotationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1800),
    );

    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    );

    _dotController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1100),
    );
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    _reduceMotion = MediaQuery.of(context).disableAnimations;

    _syncAnimations();
  }

  @override
  void didUpdateWidget(covariant AppLoading oldWidget) {
    super.didUpdateWidget(oldWidget);

    _syncAnimations();
  }

  /// Chỉ chạy những animation thực sự cần thiết.
  void _syncAnimations() {
    _syncController(_rotationController, _shouldAnimateRing);

    _syncController(_pulseController, _shouldAnimatePulse, reverse: true);

    _syncController(_dotController, _shouldAnimateDots);
  }

  void _syncController(
    AnimationController controller,
    bool shouldRun, {
    bool reverse = false,
  }) {
    if (shouldRun && !controller.isAnimating) {
      controller.repeat(reverse: reverse);
    } else if (!shouldRun && controller.isAnimating) {
      controller.stop();
      controller.value = 0;
    }
  }

  @override
  void dispose() {
    _rotationController.dispose();
    _pulseController.dispose();
    _dotController.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final primary = widget.color ?? AppColors.primaryColor;
    final isDark = theme.brightness == Brightness.dark;

    final double? progress = widget.progress?.clamp(0.0, 1.0).toDouble();

    // Loading nhỏ: sử dụng indicator đơn giản.
    if (!_isLarge) {
      return _buildSmallIndicator(primary, progress);
    }

    final stroke = (widget.size * 0.075).clamp(2.5, 4.5);

    final logoSize = widget.size * 0.43;

    final surface =
        widget.backgroundColor ??
        (isDark ? theme.colorScheme.surfaceContainerHighest : Colors.white);

    final indicator = RepaintBoundary(
      child: Container(
        width: widget.size,
        height: widget.size,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: widget.withBackground ? surface : null,
          border: widget.withBackground
              ? Border.all(color: primary.withValues(alpha: 0.12))
              : null,
          boxShadow: widget.withBackground
              ? [
                  BoxShadow(
                    color: primary.withValues(alpha: isDark ? 0.16 : 0.10),
                    blurRadius: widget.size * 0.38,
                    spreadRadius: 2,
                  ),
                  BoxShadow(
                    color: Colors.black.withValues(alpha: isDark ? 0.25 : 0.07),
                    blurRadius: 16,
                    offset: const Offset(0, 5),
                  ),
                ]
              : null,
        ),
        child: Stack(
          alignment: Alignment.center,
          children: [
            // Vòng nền. SizedBox.expand để vòng ôm đúng [size], không giữ
            // kích thước mặc định của CircularProgressIndicator.
            Padding(
              padding: EdgeInsets.all(stroke * 0.5),
              child: SizedBox.expand(
                child: CircularProgressIndicator(
                  value: 1,
                  strokeWidth: stroke,
                  strokeCap: StrokeCap.round,
                  color: primary.withValues(alpha: 0.10),
                ),
              ),
            ),

            // Vòng gradient xoay
            if (progress == null)
              AnimatedBuilder(
                animation: _rotationController,
                child: Padding(
                  padding: EdgeInsets.all(stroke * 0.5),
                  child: CustomPaint(
                    painter: _GradientRingPainter(
                      color: primary,
                      strokeWidth: stroke,
                    ),
                    child: const SizedBox.expand(),
                  ),
                ),
                builder: (context, child) {
                  return Transform.rotate(
                    angle: _rotationController.value * math.pi * 2,
                    child: child,
                  );
                },
              )
            else
              Padding(
                padding: EdgeInsets.all(stroke * 0.5),
                child: SizedBox.expand(
                  child: CircularProgressIndicator(
                    value: progress,
                    strokeWidth: stroke,
                    strokeCap: StrokeCap.round,
                    color: primary,
                    backgroundColor: primary.withValues(alpha: 0.10),
                  ),
                ),
              ),

            // Logo Pulse
            AnimatedBuilder(
              animation: _pulseController,
              child: Image.asset(
                widget.assetPath,
                width: logoSize,
                height: logoSize,
                fit: BoxFit.contain,
                color: primary,
                errorBuilder: (_, _, _) {
                  return Icon(
                    Icons.blur_circular_rounded,
                    size: logoSize,
                    color: primary,
                  );
                },
              ),
              builder: (context, child) {
                final value = _shouldAnimatePulse
                    ? _pulseController.value
                    : 0.5;

                final scale = _shouldAnimatePulse ? 0.94 + (value * 0.08) : 1.0;

                final opacity = _shouldAnimatePulse
                    ? 0.88 + (value * 0.12)
                    : 1.0;

                return Transform.scale(
                  scale: scale,
                  child: Opacity(opacity: opacity, child: child),
                );
              },
            ),

            // Progress Percentage
            if (progress != null && widget.size >= 70)
              Positioned(
                bottom: widget.size * 0.10,
                child: Text(
                  '${(progress * 100).round()}%',
                  style: TextStyle(
                    fontSize: widget.size * 0.12,
                    fontWeight: FontWeight.w700,
                    color: primary,
                  ),
                ),
              ),
          ],
        ),
      ),
    );

    // Không có label thì không cần tạo Row animation.
    if (!_hasLabel) {
      return indicator;
    }

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        indicator,
        const SizedBox(height: 12),

        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              widget.label!,
              style: theme.textTheme.bodySmall?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
                fontWeight: FontWeight.w600,
                letterSpacing: 0.2,
              ),
            ),
            const SizedBox(width: 3),

            // Animated Dots
            AnimatedBuilder(
              animation: _dotController,
              builder: (context, child) {
                final count = _shouldAnimateDots
                    ? ((_dotController.value * 3).floor() % 4)
                    : 0;

                return SizedBox(
                  width: 16,
                  child: Text(
                    '.' * count,
                    style: TextStyle(
                      color: theme.colorScheme.onSurfaceVariant,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                );
              },
            ),
          ],
        ),
      ],
    );
  }

  /// Indicator dành cho loading kích thước nhỏ.
  Widget _buildSmallIndicator(Color primary, double? progress) {
    return SizedBox(
      width: widget.size,
      height: widget.size,
      child: CircularProgressIndicator(
        value: progress,
        strokeWidth: (widget.size * 0.11).clamp(1.75, 2.5),
        strokeCap: StrokeCap.round,
        color: primary,
        backgroundColor: primary.withValues(alpha: 0.12),
      ),
    );
  }
}

/// Custom painter cho Gradient Ring.
class _GradientRingPainter extends CustomPainter {
  const _GradientRingPainter({required this.color, required this.strokeWidth});

  final Color color;
  final double strokeWidth;

  @override
  void paint(Canvas canvas, Size size) {
    final rect = Offset.zero & size;

    final paint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round
      ..shader = SweepGradient(
        colors: [
          color.withValues(alpha: 0.08),
          color.withValues(alpha: 0.35),
          color,
          color.withValues(alpha: 0.08),
        ],
        stops: const [0.0, 0.35, 0.75, 1.0],
      ).createShader(rect);

    final inset = strokeWidth / 2;

    canvas.drawArc(
      Rect.fromLTWH(
        inset,
        inset,
        size.width - strokeWidth,
        size.height - strokeWidth,
      ),
      -math.pi / 2,
      math.pi * 2,
      false,
      paint,
    );
  }

  @override
  bool shouldRepaint(covariant _GradientRingPainter oldDelegate) {
    return oldDelegate.color != color || oldDelegate.strokeWidth != strokeWidth;
  }
}
