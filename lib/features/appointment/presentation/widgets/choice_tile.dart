import 'package:flutter/material.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../shared/widgets/app_text.dart';

/// Ô check kèm chữ; nhóm nhiều ô thì nơi dùng chỉ cho chọn một.
class ChoiceTile extends StatelessWidget {
  const ChoiceTile({
    super.key,
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => Semantics(
    checked: isSelected,
    inMutuallyExclusiveGroup: true,
    child: InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(6),
      child: ConstrainedBox(
        constraints: const BoxConstraints(minHeight: 48),
        child: Row(
          children: [
            Icon(
              isSelected ? Icons.check_box : Icons.check_box_outline_blank,
              color: isSelected
                  ? AppColors.primaryColor
                  : AppColors.grayDarkColor,
            ),
            const SizedBox(width: 10),
            Expanded(child: AppText(label, size: 16)),
          ],
        ),
      ),
    ),
  );
}

/// Nút chọn dạng viên, nền màu khi đang chọn. [onTap] `null` là không chọn được.
class ChoiceButton extends StatelessWidget {
  const ChoiceButton({
    super.key,
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  final String label;
  final bool isSelected;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final isDisabled = onTap == null;
    final color = isSelected
        ? AppColors.whiteColor
        : isDisabled
        ? AppColors.grayDarkColor
        : AppColors.blackColor;
    return Semantics(
      button: true,
      selected: isSelected,
      enabled: !isDisabled,
      child: Material(
        color: isSelected
            ? AppColors.primaryDarkColor
            : isDisabled
            ? AppColors.grayLightColor
            : AppColors.whiteColor,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
          side: BorderSide(
            color: isSelected
                ? AppColors.primaryDarkColor
                : AppColors.grayColor,
          ),
        ),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: Container(
            constraints: const BoxConstraints(minHeight: 44, minWidth: 44),
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            child: Center(
              widthFactor: 1,
              heightFactor: 1,
              child: AppText(
                label,
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                  color: color,
                  decoration: isDisabled ? TextDecoration.lineThrough : null,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Nhãn của một mục trong form, thêm dấu * khi bắt buộc.
class FieldLabel extends StatelessWidget {
  const FieldLabel(this.label, {super.key, this.isRequired = false});

  final String label;
  final bool isRequired;

  @override
  Widget build(BuildContext context) => Text.rich(
    TextSpan(
      text: label,
      children: [
        if (isRequired)
          TextSpan(
            text: ' *',
            style: TextStyle(color: AppColors.redColor),
          ),
      ],
    ),
    style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
  );
}

InputDecoration fieldDecoration({String? hintText, String? errorText}) {
  OutlineInputBorder border(Color color, [double width = 1]) =>
      OutlineInputBorder(
        borderRadius: BorderRadius.circular(6),
        borderSide: BorderSide(color: color, width: width),
      );
  return InputDecoration(
    contentPadding: const EdgeInsets.all(12),
    hintText: hintText,
    errorText: errorText,
    errorMaxLines: 2,
    enabledBorder: border(AppColors.grayDarkColor),
    focusedBorder: border(AppColors.primaryColor, 1.5),
    errorBorder: border(AppColors.redColor),
    focusedErrorBorder: border(AppColors.redColor, 1.5),
  );
}

/// Ô trông như ô nhập nhưng bấm vào để chọn ở nơi khác (lịch, màn danh sách).
class SelectField extends StatelessWidget {
  const SelectField({
    super.key,
    required this.value,
    required this.hintText,
    required this.icon,
    required this.onTap,
    this.errorText,
  });

  /// `null` khi chưa chọn.
  final String? value;
  final String hintText;
  final IconData icon;
  final VoidCallback onTap;
  final String? errorText;

  @override
  Widget build(BuildContext context) => InkWell(
    onTap: onTap,
    borderRadius: BorderRadius.circular(6),
    child: InputDecorator(
      isEmpty: value == null,
      decoration: fieldDecoration(
        hintText: hintText,
        errorText: errorText,
      ).copyWith(suffixIcon: Icon(icon)),
      child: value == null ? null : AppText(value!, size: 16),
    ),
  );
}
