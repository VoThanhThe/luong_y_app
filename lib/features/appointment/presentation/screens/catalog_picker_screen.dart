import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/localization/l10n_extension.dart';
import '../../../../core/utils/search_text.dart';
import '../../../../shared/widgets/app_scaffold.dart';
import '../../../../shared/widgets/app_search.dart';
import '../../../../shared/widgets/app_text.dart';
import '../../domain/entities/appointment.dart';

enum CatalogPickerKind { clinic, department }

/// Danh sách để chọn, truyền qua `extra` của route.
class CatalogPickerArgs {
  const CatalogPickerArgs({required this.items, this.selected});

  final List<CatalogItem> items;
  final CatalogItem? selected;
}

/// Tìm và chọn bệnh viện/phòng khám (gom theo khu vực) hoặc chuyên khoa.
/// Đóng lại kèm mục đã chọn.
class CatalogPickerScreen extends StatefulWidget {
  const CatalogPickerScreen({
    super.key,
    required this.kind,
    required this.args,
  });

  final CatalogPickerKind kind;
  final CatalogPickerArgs args;

  @override
  State<CatalogPickerScreen> createState() => _CatalogPickerScreenState();
}

class _CatalogPickerScreenState extends State<CatalogPickerScreen> {
  String _query = '';

  /// Giữ thứ tự của danh sách gốc; mục không có khu vực nằm ở khoá `null`.
  Map<String?, List<CatalogItem>> get _groups {
    final groups = <String?, List<CatalogItem>>{};
    for (final item in widget.args.items) {
      final clinic = item is Clinic ? item : null;
      final text = '${item.name} ${clinic?.address} ${clinic?.region}';
      if (!matchesSearch(clinic == null ? item.name : text, _query)) continue;
      groups.putIfAbsent(clinic?.region, () => []).add(item);
    }
    return groups;
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final (title, hint) = switch (widget.kind) {
      CatalogPickerKind.clinic => (
        l10n.appointmentClinic,
        l10n.clinicSearchHint,
      ),
      CatalogPickerKind.department => (
        l10n.appointmentDepartment,
        l10n.departmentSearchHint,
      ),
    };
    final groups = _groups;
    return AppScaffold(
      title: title,
      isShowBackButton: true,
      subHeader: AppSearch(
        hintText: hint,
        onChanged: (value) => setState(() => _query = value.trim()),
      ),
      body: groups.isEmpty
          ? Center(
              child: Padding(
                padding: const EdgeInsets.all(32),
                child: AppText(
                  l10n.searchNoResult,
                  textAlign: TextAlign.center,
                ),
              ),
            )
          : ListView(
              keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
              padding: EdgeInsets.fromLTRB(
                16,
                16,
                16,
                16 + MediaQuery.paddingOf(context).bottom,
              ),
              children: [
                for (final MapEntry(key: region, value: items)
                    in groups.entries) ...[
                  if (region != null) _RegionTitle(region, items.length),
                  _ItemGroup(items: items, selected: widget.args.selected),
                  const SizedBox(height: 16),
                ],
              ],
            ),
    );
  }
}

class _RegionTitle extends StatelessWidget {
  const _RegionTitle(this.region, this.count);

  final String region;
  final int count;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(bottom: 8),
    child: Row(
      children: [
        Icon(Icons.location_on, size: 20, color: AppColors.primaryDarkColor),
        const SizedBox(width: 6),
        Expanded(
          child: AppText(
            '$region ($count)',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: AppColors.primaryDarkColor,
            ),
          ),
        ),
      ],
    ),
  );
}

class _ItemGroup extends StatelessWidget {
  const _ItemGroup({required this.items, required this.selected});

  final List<CatalogItem> items;
  final CatalogItem? selected;

  @override
  Widget build(BuildContext context) => Material(
    color: AppColors.whiteColor,
    borderRadius: BorderRadius.circular(14),
    clipBehavior: Clip.antiAlias,
    child: Column(
      children: [
        for (final (index, item) in items.indexed) ...[
          if (index > 0)
            Divider(
              height: 1,
              indent: 16,
              endIndent: 16,
              color: AppColors.grayLightColor,
            ),
          _ItemTile(item: item, isSelected: item == selected),
        ],
      ],
    ),
  );
}

class _ItemTile extends StatelessWidget {
  const _ItemTile({required this.item, required this.isSelected});

  final CatalogItem item;
  final bool isSelected;

  @override
  Widget build(BuildContext context) {
    final item = this.item;
    return ListTile(
      selected: isSelected,
      selectedTileColor: AppColors.confirmedTintColor,
      title: AppText(
        item.name,
        style: TextStyle(
          fontSize: 15,
          fontWeight: FontWeight.w600,
          color: AppColors.blackColor,
        ),
      ),
      subtitle: item is Clinic
          ? AppText(
              item.address,
              style: TextStyle(fontSize: 13, color: AppColors.grayDarkColor),
            )
          : null,
      trailing: Icon(
        isSelected ? Icons.check_circle : Icons.chevron_right,
        color: isSelected ? AppColors.primaryDarkColor : AppColors.grayColor,
      ),
      onTap: () => context.pop(item),
    );
  }
}
