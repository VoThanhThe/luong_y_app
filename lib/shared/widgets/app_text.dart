import 'dart:ui';

import 'package:flutter/material.dart';

/// Hiển thị chuỗi đã dịch, tự chọn cỡ chữ mặc định theo thiết bị.
class AppText extends StatelessWidget {
  const AppText(
    this.text, {
    super.key,
    this.size,
    this.uppercase = false,
    this.style,
    this.textAlign,
    this.maxLines,
    this.overflow,
  });

  final String text;

  final double? size;
  final bool uppercase;
  final TextStyle? style;
  final TextAlign? textAlign;
  final int? maxLines;
  final TextOverflow? overflow;

  @override
  Widget build(BuildContext context) {
    final mediaQuery = MediaQuery.of(context);
    final hasFoldHinge = mediaQuery.displayFeatures.any(
      (feature) =>
          feature.type == DisplayFeatureType.hinge ||
          feature.type == DisplayFeatureType.fold,
    );
    final defaultSize = hasFoldHinge
        ? 18.0
        : mediaQuery.size.shortestSide >= 600
        ? 20.0
        : 16.0;

    return Text(
      uppercase ? text.toUpperCase() : text,
      style: (style ?? const TextStyle()).copyWith(
        fontSize: size ?? style?.fontSize ?? defaultSize,
      ),
      textAlign: textAlign,
      maxLines: maxLines,
      overflow: overflow,
    );
  }
}
