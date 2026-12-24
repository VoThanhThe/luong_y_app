import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../../core/constants/app_colors.dart';
import 'app_loading.dart';
import 'app_text.dart';

enum _AppButtonType { filled, outlined, text }

/// Nút bấm dùng chung toàn app.
///
/// - [AppButton] — nút chính, nền màu.
/// - [AppButton.outlined] — nút phụ, chỉ có viền.
/// - [AppButton.text] — nút chữ, không nền (Quên mật khẩu, Xem thêm...).
///
/// `onPressed: null` thì nút mờ đi. [isLoading] hiện vòng xoay và chặn bấm.
class AppButton extends StatelessWidget {
  const AppButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.isLoading = false,
    this.uppercase = false,
    this.color,
    this.textColor,
    this.fontSize = 16,
    this.fontWeight = FontWeight.bold,
    this.width,
    this.height = 48,
    this.radius = 10,
  }) : _type = _AppButtonType.filled;

  const AppButton.outlined({
    super.key,
    required this.label,
    required this.onPressed,
    this.isLoading = false,
    this.uppercase = false,
    this.color,
    this.textColor,
    this.fontSize = 16,
    this.fontWeight = FontWeight.bold,
    this.width,
    this.height = 48,
    this.radius = 10,
  }) : _type = _AppButtonType.outlined;

  /// [height] là chiều cao vùng chạm tối thiểu; đặt 0 để ôm sát chữ.
  const AppButton.text({
    super.key,
    required this.label,
    required this.onPressed,
    this.isLoading = false,
    this.uppercase = false,
    this.color,
    this.fontSize = 14,
    this.fontWeight = FontWeight.w500,
    this.height = 44,
  }) : _type = _AppButtonType.text,
       textColor = null,
       width = null,
       radius = 0;

  final String label;
  final VoidCallback? onPressed;
  final bool isLoading;
  final bool uppercase;

  /// Màu nền của nút chính; màu viền và chữ của nút viền; màu chữ của nút chữ.
  final Color? color;
  final Color? textColor;
  final double fontSize;
  final FontWeight fontWeight;
  final double? width;
  final double height;
  final double radius;
  final _AppButtonType _type;

  @override
  Widget build(BuildContext context) {
    final mainColor = color ?? AppColors.primaryColor;
    final enabled = onPressed != null || isLoading;
    final onTap = isLoading ? null : onPressed;
    final shape = RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(radius),
    );
    const padding = EdgeInsets.symmetric(horizontal: 16);

    switch (_type) {
      case _AppButtonType.filled:
        return SizedBox(
          width: width,
          height: height,
          child: ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: mainColor,
              // Đang tải vẫn giữ màu, chỉ mờ đi khi thật sự không bấm được.
              disabledBackgroundColor: enabled
                  ? mainColor
                  : AppColors.grayColor,
              shape: shape,
              padding: padding,
            ),
            onPressed: onTap,
            child: _content(textColor ?? AppColors.whiteColor),
          ),
        );
      case _AppButtonType.outlined:
        final lineColor = enabled ? mainColor : AppColors.grayColor;
        return SizedBox(
          width: width,
          height: height,
          child: OutlinedButton(
            style: OutlinedButton.styleFrom(
              side: BorderSide(color: lineColor),
              shape: shape,
              padding: padding,
            ),
            onPressed: onTap,
            child: _content(enabled ? textColor ?? mainColor : lineColor),
          ),
        );
      case _AppButtonType.text:
        return CupertinoButton(
          padding: EdgeInsets.zero,
          minimumSize: Size.square(height),
          onPressed: onTap,
          child: _content(enabled ? mainColor : AppColors.grayColor),
        );
    }
  }

  Widget _content(Color foreground) => isLoading
      ? AppLoading(size: 20, color: foreground)
      : AppText(
          label,
          uppercase: uppercase,
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: fontSize,
            fontWeight: fontWeight,
            color: foreground,
          ),
        );
}
