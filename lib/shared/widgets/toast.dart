import 'dart:async';
import 'dart:ui' show ImageFilter;

import 'package:flutter/material.dart';

import '../../core/constants/app_colors.dart';
import '../../core/constants/app_dimensions.dart';
import 'app_button.dart';

/// Thời gian mặc định một toast nằm trên màn hình, tính từ lúc nó **thật sự
/// hiện ra** (xem [_ToastBannerState.initState]), không phải từ lúc gọi
/// `Toast.show.*`.
const Duration _toastDuration = Duration(seconds: 3);

/// Toast xác nhận thoát sống ngắn hơn: khách phải chạm lại lần nữa **trong**
/// khoảng này, để lâu thì cú chạm sau không còn mang nghĩa xác nhận.
const Duration _exitToastDuration = Duration(seconds: 2);

enum ToastType { success, error, warning, info, exit }

/// Toast overlay — `Toast.show.success(context, '...', title: '...')` /
/// `.error` / `.warning` / `.info` / `.exit`.
///
/// `title` là tuỳ chọn. Có title thì title là dòng chính, `message` thành dòng
/// phụ; không có thì `message` là dòng chính.
///
/// `.info` là kiểu trung tính để hiện thông tin tuỳ ý (không phải kết quả
/// thành công / lỗi), dùng accent info và icon chữ "i".
///
/// `.exit` là viên gọn ở đáy màn hình — dùng riêng cho xác nhận thoát
/// ("Chạm lại lần nữa để thoát").
///
/// Chạm vào toast (hoặc vuốt về phía mép màn hình) để tắt ngay.
abstract final class Toast {
  Toast._();

  static final show = _ToastShow._();

  static _ToastHandle? _current;

  static void _dismiss() {
    final handle = _current;
    _current = null;
    handle?.remove();
  }

  static void _present(
    BuildContext context, {
    required String message,
    required ToastType type,
    String? title,
    Duration duration = _toastDuration,
    String? actionLabel,
    VoidCallback? onAction,
  }) {
    _dismiss();

    final overlay = Overlay.maybeOf(context, rootOverlay: true);
    if (overlay == null) return;

    final handle = _ToastHandle();
    handle.entry = OverlayEntry(
      builder: (ctx) => _ToastBanner(
        title: title,
        message: message,
        type: type,
        // Đi tiếp xuống widget chứ không dừng ở đây: đồng hồ nằm trong
        // [_ToastBanner], nên thời lượng riêng của `.exit` phải tới được nó.
        duration: duration,
        actionLabel: actionLabel,
        onAction: onAction,
        // Chỉ toast đang hiện mới được quyền dọn trạng thái tĩnh; toast cũ vừa
        // bị đè thì gọi vào đây cũng không xoá nhầm cái mới.
        onDismiss: () {
          if (identical(handle, _current)) _dismiss();
        },
      ),
    );

    _current = handle;
    overlay.insert(handle.entry);

    // Không hẹn giờ ở đây: đồng hồ nằm trong [_ToastBanner] và chỉ chạy từ lúc
    // widget được dựng. Lý do xem [_ToastHandle].
  }
}

/// Giữ một toast đang hiện và bảo đảm nó được gỡ **đúng một lần**.
///
/// Không canh bằng `OverlayEntry.mounted`: cờ đó chỉ bật sau khi overlay dựng
/// xong widget (sau một frame), còn `insert()` thì đưa entry vào ngay. App chìm
/// xuống background thì Flutter ngừng vẽ frame nhưng `Timer` vẫn chạy, nên
/// toast chèn lúc đó có `mounted == false`; tới hạn mà bỏ qua `remove()` thì
/// entry nằm lại trong overlay và không còn ai gỡ được nữa.
///
/// Cờ [_removed] mới chặn đúng rủi ro thật: assert "An OverlayEntry should be
/// removed only once". Overlay đã unmount thì `remove()` tự thoát, không ném.
class _ToastHandle {
  late final OverlayEntry entry;

  bool _removed = false;

  void remove() {
    if (_removed) return;
    _removed = true;
    entry.remove();
    // Trả `ValueNotifier` bên trong entry.
    entry.dispose();
  }
}

class _ToastShow {
  _ToastShow._();

  void success(BuildContext context, String message, {String? title}) =>
      Toast._present(
        context,
        message: message,
        title: title,
        type: ToastType.success,
      );

  void error(BuildContext context, String message, {String? title}) =>
      Toast._present(
        context,
        message: message,
        title: title,
        type: ToastType.error,
      );

  void warning(BuildContext context, String message, {String? title}) =>
      Toast._present(
        context,
        message: message,
        title: title,
        type: ToastType.warning,
      );

  /// Thông báo trung tính — dùng cho nội dung tuỳ biến.
  /// Có [actionLabel] thì hiện thêm nút bên phải; bấm nút sẽ tắt toast rồi gọi
  /// [onAction].
  void info(
    BuildContext context,
    String message, {
    String? title,
    Duration duration = _toastDuration,
    String? actionLabel,
    VoidCallback? onAction,
  }) => Toast._present(
    context,
    message: message,
    title: title,
    type: ToastType.info,
    duration: duration,
    actionLabel: actionLabel,
    onAction: onAction,
  );

  /// Toast nằm dưới đáy màn hình — dùng cho thông báo thoát app.
  void exit(
    BuildContext context,
    String message, {
    String? title,
    Duration duration = _exitToastDuration,
  }) => Toast._present(
    context,
    message: message,
    title: title,
    type: ToastType.exit,
    duration: duration,
  );
}

class _ToastBanner extends StatefulWidget {
  const _ToastBanner({
    required this.title,
    required this.message,
    required this.type,
    required this.duration,
    required this.onDismiss,
    this.actionLabel,
    this.onAction,
  });

  final String? title;
  final String message;
  final ToastType type;

  /// Toast này sống bao lâu kể từ lúc dựng.
  final Duration duration;

  final VoidCallback onDismiss;
  final String? actionLabel;
  final VoidCallback? onAction;

  @override
  State<_ToastBanner> createState() => _ToastBannerState();
}

class _ToastBannerState extends State<_ToastBanner>
    with SingleTickerProviderStateMixin, WidgetsBindingObserver {
  late final AnimationController _controller;
  late final Animation<Offset> _slide;
  late final Animation<double> _fade;
  late final Animation<double> _scale;

  bool get _isExit => widget.type == ToastType.exit;

  /// Title rỗng hoặc toàn khoảng trắng coi như không có.
  String? get _title {
    final value = widget.title?.trim();
    return value == null || value.isEmpty ? null : value;
  }

  /// Mốc toast hiện lên, đo bằng **giờ thực**. Dùng để biết nó đã sống đủ
  /// [_ToastBanner.duration] hay chưa sau một quãng app bị treo — `Timer` bị
  /// hoãn theo tiến trình, còn đồng hồ hệ thống thì không.
  late final DateTime _shownAt;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    // Đồng hồ chạy từ đây, tức từ lúc toast **thật sự được dựng**. Toast chèn
    // lúc app không vẽ frame vì thế vẫn có đủ thời lượng kể từ khi nó hiện ra,
    // thay vì mất đồng hồ rồi nằm lì trên màn hình.
    _shownAt = DateTime.now();
    WidgetsBinding.instance.addObserver(this);
    _arm(widget.duration);

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 320),
    );
    _slide = Tween<Offset>(
      begin: Offset(0, _isExit ? 0.5 : -1.5),
      end: Offset.zero,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOutCubic));
    _scale = Tween<double>(
      begin: 0.94,
      end: 1,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOutBack));
    _fade = CurvedAnimation(parent: _controller, curve: Curves.easeOut);
    _controller.forward();
  }

  void _arm(Duration delay) {
    _timer?.cancel();
    _timer = Timer(delay, _dismiss);
  }

  /// Gỡ toast ngay, không chờ hoạt ảnh.
  ///
  /// Cố ý **không** chạy hoạt ảnh tắt dần: ticker đứng im khi app không vẽ
  /// frame, nên bắt toast chờ animation xong mới gỡ thì nó có thể bị treo.
  void _dismiss() {
    _timer?.cancel();
    _timer = null;
    widget.onDismiss();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    switch (state) {
      // Khuất mắt rồi thì tắt luôn — giữ lại chỉ để lúc mở máy lên thấy một
      // thông báo đã cũ. KHÔNG bắt `inactive`: trên Android hộp xin quyền
      // (camera, vị trí) chỉ đẩy app sang `inactive`, bắt luôn là giết oan.
      case AppLifecycleState.paused || AppLifecycleState.hidden:
        _dismiss();
      // Lớp chắn thứ hai, đo bằng giờ thực — phòng khi nền tảng nuốt mất sự
      // kiện trên hoặc hoãn `Timer` (Android 12+ đóng băng tiến trình).
      case AppLifecycleState.resumed:
        final left = widget.duration - DateTime.now().difference(_shownAt);
        if (left <= Duration.zero) {
          _dismiss();
        } else {
          _arm(left);
        }
      case AppLifecycleState.inactive || AppLifecycleState.detached:
        break;
    }
  }

  @override
  void dispose() {
    _timer?.cancel();
    WidgetsBinding.instance.removeObserver(this);
    _controller.dispose();
    super.dispose();
  }

  /// `surface` của banner là màu nền gốc; [_buildBanner] pha thành gradient
  /// bán trong suốt đặt trên lớp blur.
  _ToastStyle _style(ToastType type, Brightness brightness) {
    final isDark = brightness == Brightness.dark;

    _ToastStyle build(Color accent, [IconData? icon]) {
      return _ToastStyle(
        accent: isDark ? Color.lerp(accent, Colors.white, 0.35)! : accent,
        surface: isDark ? AppColors.darkSurfaceColor : Colors.white,
        textColor: isDark ? Colors.white : AppColors.darkSurfaceColor,
        icon: icon,
      );
    }

    return switch (type) {
      ToastType.success => build(AppColors.greenColor, Icons.check_rounded),
      ToastType.error => build(AppColors.redColor, Icons.close_rounded),
      ToastType.warning => build(
        AppColors.orangeColor,
        Icons.priority_high_rounded,
      ),
      ToastType.info => build(AppColors.blueColor, Icons.info_rounded),
      // Viên pill đáy màn hình: nền tương phản cao để nổi bật.
      ToastType.exit => _ToastStyle(
        accent: isDark ? Colors.white : const Color(0xFF1E222A),
        surface: isDark ? const Color(0xFFF1F5F9) : const Color(0xFF1E222A),
        textColor: isDark ? const Color(0xFF111827) : Colors.white,
      ),
    };
  }

  /// Khối chữ dùng chung cho cả banner và pill.
  Widget _buildText(BuildContext context, _ToastStyle style) {
    final theme = Theme.of(context);
    final color = style.textColor;
    final title = _title;
    final align = _isExit ? TextAlign.center : TextAlign.start;

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: _isExit
          ? CrossAxisAlignment.center
          : CrossAxisAlignment.start,
      children: [
        if (title != null) ...[
          Text(
            title,
            textAlign: align,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: theme.textTheme.titleSmall?.copyWith(
              color: color,
              fontWeight: FontWeight.w700,
              height: 1.3,
            ),
          ),
          const SizedBox(height: 2),
        ],
        Text(
          widget.message,
          textAlign: align,
          maxLines: _isExit ? 2 : 6,
          overflow: TextOverflow.ellipsis,
          style: theme.textTheme.bodyMedium?.copyWith(
            color: title == null ? color : color.withValues(alpha: 0.72),
            fontWeight: title == null ? FontWeight.w600 : FontWeight.w400,
            height: 1.35,
          ),
        ),
      ],
    );
  }

  Widget _buildExitPill(BuildContext context, _ToastStyle style) {
    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 320),
        child: DecoratedBox(
          decoration: BoxDecoration(
            color: style.surface,
            borderRadius: BorderRadius.circular(_title == null ? 999 : 20),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.24),
                blurRadius: 24,
                offset: const Offset(0, 10),
              ),
            ],
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
            child: _buildText(context, style),
          ),
        ),
      ),
    );
  }

  Widget _buildBanner(BuildContext context, _ToastStyle style) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final radius = BorderRadius.circular(16);

    return CustomPaint(
      painter: _OutsideShadowPainter(
        radius: radius,
        shadows: [
          // Bóng rộng ám màu accent + bóng sát tạo chiều sâu.
          BoxShadow(
            color: style.accent.withValues(alpha: isDark ? 0.14 : 0.20),
            blurRadius: 28,
            offset: const Offset(0, 12),
          ),
          BoxShadow(
            color: Colors.black.withValues(alpha: isDark ? 0.30 : 0.08),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: radius,
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 18, sigmaY: 18),
          child: DecoratedBox(
            decoration: BoxDecoration(
              borderRadius: radius,
              border: Border.all(color: style.accent.withValues(alpha: 0.24)),
              // Đậm màu accent ở phía icon, nhạt dần và trong hơn về bên phải.
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  Color.alphaBlend(
                    style.accent.withValues(alpha: isDark ? 0.30 : 0.20),
                    style.surface,
                  ).withValues(alpha: 0.86),
                  style.surface.withValues(alpha: 0.80),
                  Color.alphaBlend(
                    style.accent.withValues(alpha: isDark ? 0.12 : 0.08),
                    style.surface,
                  ).withValues(alpha: 0.72),
                ],
                stops: const [0, 0.55, 1],
              ),
            ),
            child: Padding(
              padding: const EdgeInsets.all(14),
              child: Row(
                children: [
                  if (style.icon != null) ...[
                    _buildIconBadge(style),
                    const SizedBox(width: 12),
                  ],
                  Expanded(child: _buildText(context, style)),
                  if (widget.actionLabel case final label?) ...[
                    const SizedBox(width: 8),
                    AppButton.text(
                      label: label,
                      fontWeight: FontWeight.bold,
                      onPressed: () {
                        _dismiss();
                        widget.onAction?.call();
                      },
                    ),
                  ],
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  /// Icon đặc màu trong vòng tròn, nền ngoài nhạt tạo quầng sáng.
  Widget _buildIconBadge(_ToastStyle style) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    const diameter = AppDimensions.iconLg * 0.7 + 8;

    // `info_rounded` đã là hình tròn đặc có chữ "i" nên không lồng thêm nền
    // tròn. Glyph chỉ chiếm 20/24 khung icon → phóng 1.2 cho bằng các icon kia.
    final mark = widget.type == ToastType.info
        ? SizedBox.square(
            dimension: diameter,
            child: Transform.scale(
              scale: 1.2,
              child: Icon(style.icon, color: style.accent, size: diameter),
            ),
          )
        : Container(
            width: diameter,
            height: diameter,
            decoration: BoxDecoration(
              color: style.accent,
              shape: BoxShape.circle,
            ),
            child: Icon(
              style.icon,
              color: isDark ? AppColors.darkSurfaceColor : Colors.white,
              size: AppDimensions.iconLg * 0.7,
            ),
          );

    return Container(
      padding: const EdgeInsets.all(5),
      decoration: BoxDecoration(
        color: style.accent.withValues(alpha: 0.14),
        shape: BoxShape.circle,
        border: Border.all(color: style.accent.withValues(alpha: 0.18)),
      ),
      child: mark,
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final style = _style(widget.type, theme.brightness);
    final padding = MediaQuery.paddingOf(context);

    Widget content = ScaleTransition(
      scale: _scale,
      child: Material(
        color: Colors.transparent,
        child: Semantics(
          liveRegion: true,
          child: GestureDetector(
            // Gọi [_dismiss] của state chứ không phải `widget.onDismiss`:
            // chạm tay phải **huỷ luôn đồng hồ**, không thì timer còn sống và
            // sẽ dọn nhầm toast kế tiếp.
            onTap: _dismiss,
            onVerticalDragEnd: (details) {
              final velocity = details.primaryVelocity ?? 0;
              if (_isExit ? velocity > 0 : velocity < 0) _dismiss();
            },
            child: _isExit
                ? _buildExitPill(context, style)
                : _buildBanner(context, style),
          ),
        ),
      ),
    );

    // Opacity < 1 bọc ngoài [BackdropFilter] làm blur mất tác dụng rồi "bật"
    // lên khi fade xong, nên chỉ pill (không blur) mới fade.
    if (_isExit) content = FadeTransition(opacity: _fade, child: content);

    return Positioned(
      top: _isExit ? null : padding.top + AppDimensions.spaceSm,
      // Nếu cần pill nổi hẳn phía trên BottomNavigationBar thì tăng thêm ở đây.
      bottom: _isExit ? padding.bottom + AppDimensions.spaceLg : null,
      left: AppDimensions.spaceMd,
      right: AppDimensions.spaceMd,
      child: SlideTransition(position: _slide, child: content),
    );
  }
}

/// Vẽ bóng đổ **chỉ ở phía ngoài** thẻ, để bóng không lọt vào dưới lớp kính.
///
/// Không dùng `BlurStyle.outer`: nó khoét theo hình của bóng (đã bị `offset`
/// kéo xuống) chứ không theo hình thẻ, nên để hở một dải ngay dưới toast.
class _OutsideShadowPainter extends CustomPainter {
  const _OutsideShadowPainter({required this.radius, required this.shadows});

  final BorderRadius radius;
  final List<BoxShadow> shadows;

  @override
  void paint(Canvas canvas, Size size) {
    final card = radius.toRRect(Offset.zero & size);
    final outside = Path()
      ..fillType = PathFillType.evenOdd
      ..addRect((Offset.zero & size).inflate(80))
      ..addRRect(card);

    canvas.save();
    canvas.clipPath(outside);
    for (final shadow in shadows) {
      canvas.drawRRect(card.shift(shadow.offset), shadow.toPaint());
    }
    canvas.restore();
  }

  @override
  bool shouldRepaint(_OutsideShadowPainter oldDelegate) =>
      radius != oldDelegate.radius ||
      shadows.first.color != oldDelegate.shadows.first.color;
}

class _ToastStyle {
  const _ToastStyle({
    required this.accent,
    required this.surface,
    required this.textColor,
    this.icon,
  });

  final Color accent;
  final Color surface;
  final Color textColor;

  /// Null = toast không có icon (kiểu [ToastType.exit]).
  final IconData? icon;
}
