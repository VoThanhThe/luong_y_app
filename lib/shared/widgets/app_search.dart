import 'package:flutter/material.dart';

import '../../core/constants/app_colors.dart';
import '../../core/localization/l10n_extension.dart';

/// Ô tìm kiếm dùng chung: biểu tượng kính lúp, nút xoá khi đã nhập chữ.
///
/// Thường đặt ở `subHeader` của `AppScaffold`. Lọc không phân biệt dấu thì
/// dùng `matchesSearch`.
class AppSearch extends StatefulWidget {
  const AppSearch({
    super.key,
    required this.hintText,
    this.onChanged,
    this.controller,
    this.autofocus = false,
  });

  final String hintText;

  /// Gọi khi gõ và cả khi bấm nút xoá (chuỗi rỗng).
  final ValueChanged<String>? onChanged;

  /// Bỏ trống thì widget tự tạo và tự huỷ.
  final TextEditingController? controller;
  final bool autofocus;

  @override
  State<AppSearch> createState() => _AppSearchState();
}

class _AppSearchState extends State<AppSearch> {
  TextEditingController? _ownController;

  TextEditingController get _controller =>
      widget.controller ?? (_ownController ??= TextEditingController());

  @override
  void dispose() {
    _ownController?.dispose();
    super.dispose();
  }

  void _clear() {
    _controller.clear();
    widget.onChanged?.call('');
  }

  @override
  Widget build(BuildContext context) {
    final border = OutlineInputBorder(
      borderRadius: BorderRadius.circular(24),
      borderSide: BorderSide.none,
    );
    return ValueListenableBuilder(
      valueListenable: _controller,
      builder: (context, value, _) => TextField(
        controller: _controller,
        autofocus: widget.autofocus,
        onChanged: widget.onChanged,
        textInputAction: TextInputAction.search,
        style: const TextStyle(fontSize: 15),
        decoration: InputDecoration(
          isDense: true,
          filled: true,
          fillColor: AppColors.whiteColor,
          hintText: widget.hintText,
          hintStyle: TextStyle(fontSize: 14, color: AppColors.grayDarkColor),
          hintMaxLines: 1,
          prefixIcon: Icon(Icons.search, color: AppColors.primaryDarkColor),
          suffixIcon: value.text.isEmpty
              ? null
              : IconButton(
                  icon: Icon(Icons.cancel, color: AppColors.grayColor),
                  tooltip: context.l10n.searchClear,
                  onPressed: _clear,
                ),
          contentPadding: const EdgeInsets.symmetric(vertical: 12),
          border: border,
          enabledBorder: border,
          focusedBorder: border,
        ),
      ),
    );
  }
}
