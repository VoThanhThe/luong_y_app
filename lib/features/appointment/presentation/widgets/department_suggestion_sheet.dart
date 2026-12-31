import 'package:flutter/material.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/localization/l10n_extension.dart';
import '../../../../shared/widgets/app_button.dart';
import '../../../../shared/widgets/app_text.dart';
import '../../domain/entities/symptom.dart';

/// Chuyên khoa gợi ý theo triệu chứng; đóng lại kèm chuyên khoa được chọn.
class DepartmentSuggestionSheet extends StatefulWidget {
  const DepartmentSuggestionSheet({super.key, required this.suggestions});

  /// Không rỗng, phù hợp nhất đứng đầu.
  final List<DepartmentSuggestion> suggestions;

  @override
  State<DepartmentSuggestionSheet> createState() =>
      _DepartmentSuggestionSheetState();
}

class _DepartmentSuggestionSheetState extends State<DepartmentSuggestionSheet> {
  late var _picked = widget.suggestions.first;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AppText(
          l10n.symptomResultTitle,
          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 12),
        ConstrainedBox(
          constraints: BoxConstraints(
            maxHeight: MediaQuery.sizeOf(context).height * 0.5,
          ),
          child: SingleChildScrollView(
            child: Column(
              children: [
                for (final (index, item) in widget.suggestions.indexed)
                  _SuggestionTile(
                    suggestion: item,
                    isBest: index == 0,
                    isSelected: item == _picked,
                    onTap: () => setState(() => _picked = item),
                  ),
              ],
            ),
          ),
        ),
        AppText(
          l10n.symptomDisclaimer,
          style: TextStyle(fontSize: 13, color: AppColors.grayDarkColor),
        ),
        const SizedBox(height: 16),
        AppButton(
          label: l10n.symptomUseDepartment,
          width: double.infinity,
          onPressed: () => Navigator.pop(context, _picked.department),
        ),
      ],
    );
  }
}

class _SuggestionTile extends StatelessWidget {
  const _SuggestionTile({
    required this.suggestion,
    required this.isBest,
    required this.isSelected,
    required this.onTap,
  });

  final DepartmentSuggestion suggestion;
  final bool isBest;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(bottom: 10),
    child: Semantics(
      inMutuallyExclusiveGroup: true,
      checked: isSelected,
      child: Material(
        color: isSelected ? AppColors.confirmedTintColor : AppColors.whiteColor,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
          side: BorderSide(
            color: isSelected
                ? AppColors.primaryDarkColor
                : AppColors.grayColor,
          ),
        ),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: Row(
              children: [
                Icon(
                  isSelected
                      ? Icons.radio_button_checked
                      : Icons.radio_button_off,
                  color: isSelected
                      ? AppColors.primaryDarkColor
                      : AppColors.grayDarkColor,
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      if (isBest)
                        AppText(
                          context.l10n.symptomBestMatch,
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                            color: AppColors.completedInkColor,
                          ),
                        ),
                      AppText(
                        suggestion.department.name,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      AppText(
                        suggestion.matches.map((item) => item.name).join(', '),
                        size: 13,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    ),
  );
}
