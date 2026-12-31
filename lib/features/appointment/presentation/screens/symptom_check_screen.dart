import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/localization/l10n_extension.dart';
import '../../../../core/utils/search_text.dart';
import '../../../../shared/widgets/app_button.dart';
import '../../../../shared/widgets/app_modal.dart';
import '../../../../shared/widgets/app_scaffold.dart';
import '../../../../shared/widgets/app_search.dart';
import '../../../../shared/widgets/app_text.dart';
import '../../../../shared/widgets/toast.dart';
import '../../domain/entities/appointment.dart';
import '../../domain/entities/symptom.dart';
import '../widgets/appointment_section.dart';
import '../widgets/department_suggestion_sheet.dart';

/// Truyền qua `extra` của route vì là thông tin sức khoẻ.
class SymptomCheckArgs {
  const SymptomCheckArgs({required this.symptoms, required this.departments});

  final List<Symptom> symptoms;
  final List<CatalogItem> departments;
}

/// Chọn triệu chứng để được gợi ý chuyên khoa. Đóng lại kèm chuyên khoa đã
/// chọn; các triệu chứng không được lưu lại.
class SymptomCheckScreen extends StatefulWidget {
  const SymptomCheckScreen({super.key, required this.args});

  final SymptomCheckArgs args;

  @override
  State<SymptomCheckScreen> createState() => _SymptomCheckScreenState();
}

class _SymptomCheckScreenState extends State<SymptomCheckScreen> {
  final _selected = <Symptom>{};
  String _query = '';

  Map<String, List<Symptom>> get _groups {
    final groups = <String, List<Symptom>>{};
    for (final symptom in widget.args.symptoms) {
      if (!matchesSearch('${symptom.name} ${symptom.group}', _query)) continue;
      groups.putIfAbsent(symptom.group, () => []).add(symptom);
    }
    return groups;
  }

  Future<void> _confirm() async {
    FocusScope.of(context).unfocus();
    final suggestions = suggestDepartments(
      selected: _selected,
      departments: widget.args.departments,
    );
    if (suggestions.isEmpty) {
      Toast.show.warning(context, context.l10n.symptomNoMatch);
      return;
    }
    final department = await AppModal.showNormallyModal<CatalogItem>(
      context: context,
      child: DepartmentSuggestionSheet(suggestions: suggestions),
    );
    if (department != null && mounted) context.pop(department);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final groups = _groups;
    return AppScaffold(
      title: l10n.symptomCheck,
      isShowBackButton: true,
      subHeader: AppSearch(
        hintText: l10n.symptomSearchHint,
        onChanged: (value) => setState(() => _query = value.trim()),
      ),
      body: Column(
        children: [
          Expanded(
            child: groups.isEmpty
                ? Center(child: AppText(l10n.searchNoResult))
                : ListView(
                    keyboardDismissBehavior:
                        ScrollViewKeyboardDismissBehavior.onDrag,
                    padding: const EdgeInsets.all(16),
                    children: [
                      for (final MapEntry(key: group, value: symptoms)
                          in groups.entries) ...[
                        AppText(
                          group,
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Wrap(
                          spacing: 8,
                          children: [
                            for (final symptom in symptoms) _chip(symptom),
                          ],
                        ),
                        const SizedBox(height: 12),
                      ],
                    ],
                  ),
          ),
          AppointmentBottomBar(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (_selected.any((symptom) => symptom.isUrgent)) ...[
                  const _UrgentNotice(),
                  const SizedBox(height: 10),
                ],
                if (_selected.isNotEmpty)
                  Row(
                    children: [
                      Expanded(
                        child: AppText(
                          l10n.symptomSelectedCount('${_selected.length}'),
                          size: 14,
                        ),
                      ),
                      AppButton.text(
                        label: l10n.symptomClearAll,
                        color: AppColors.primaryDarkColor,
                        onPressed: () => setState(_selected.clear),
                      ),
                    ],
                  ),
                AppButton(
                  label: l10n.symptomConfirm,
                  width: double.infinity,
                  onPressed: _selected.isEmpty ? null : _confirm,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _chip(Symptom symptom) {
    final isSelected = _selected.contains(symptom);
    return FilterChip(
      label: AppText(
        symptom.name,
        style: TextStyle(
          fontSize: 14,
          fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
          color: isSelected ? AppColors.whiteColor : AppColors.blackColor,
        ),
      ),
      selected: isSelected,
      checkmarkColor: AppColors.whiteColor,
      backgroundColor: AppColors.whiteColor,
      selectedColor: AppColors.primaryDarkColor,
      side: BorderSide(
        color: isSelected ? AppColors.primaryDarkColor : AppColors.grayColor,
      ),
      shape: const StadiumBorder(),
      onSelected: (value) => setState(
        () => value ? _selected.add(symptom) : _selected.remove(symptom),
      ),
    );
  }
}

class _UrgentNotice extends StatelessWidget {
  const _UrgentNotice();

  @override
  Widget build(BuildContext context) {
    final ink = AppColors.cancelledInkColor;
    return Semantics(
      liveRegion: true,
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: AppColors.cancelledTintColor,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Row(
          children: [
            Icon(Icons.emergency, color: ink),
            const SizedBox(width: 10),
            Expanded(
              child: AppText(
                context.l10n.symptomUrgent,
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: ink,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
