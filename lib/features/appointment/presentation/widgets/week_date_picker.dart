import 'package:flutter/material.dart';
import 'package:table_calendar/table_calendar.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/localization/l10n_extension.dart';
import '../../../../shared/widgets/app_text.dart';
import 'appointment_formatters.dart';

/// Chọn ngày theo từng tuần, từ thứ hai đến chủ nhật.
class WeekDatePicker extends StatefulWidget {
  const WeekDatePicker({
    super.key,
    required this.firstDay,
    required this.lastDay,
    required this.selected,
    required this.onSelected,
    this.counts = const {},
  });

  final DateTime firstDay;
  final DateTime lastDay;
  final DateTime selected;
  final ValueChanged<DateTime> onSelected;

  /// Số lịch đã đặt theo ngày, hiện trong vòng tròn dưới số ngày.
  final Map<DateTime, int> counts;

  @override
  State<WeekDatePicker> createState() => _WeekDatePickerState();
}

class _WeekDatePickerState extends State<WeekDatePicker> {
  late DateTime _focused = _clamp(widget.selected);

  /// `table_calendar` trả ngày UTC; app dùng ngày theo giờ máy.
  static DateTime _local(DateTime day) =>
      DateTime(day.year, day.month, day.day);

  static DateTime _addDays(DateTime day, int days) =>
      DateTime(day.year, day.month, day.day + days);

  static DateTime _monday(DateTime day) => _addDays(day, 1 - day.weekday);

  DateTime _clamp(DateTime day) => day.isBefore(widget.firstDay)
      ? widget.firstDay
      : day.isAfter(widget.lastDay)
      ? widget.lastDay
      : day;

  void _moveWeek(int weeks) =>
      setState(() => _focused = _clamp(_addDays(_focused, weeks * 7)));

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final monday = _monday(_focused);
    final sunday = _addDays(monday, 6);
    return Container(
      padding: const EdgeInsets.fromLTRB(10, 10, 10, 12),
      decoration: BoxDecoration(
        color: AppColors.whiteColor,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: AppColors.blackColor.withValues(alpha: 0.05),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            children: [
              const SizedBox(width: 6),
              Expanded(
                child: AppText(
                  '${formatDate(monday).substring(0, 5)} – ${formatDate(sunday)}',
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              _WeekButton(
                icon: Icons.chevron_left,
                tooltip: l10n.weekPrevious,
                onPressed: monday.isAfter(widget.firstDay)
                    ? () => _moveWeek(-1)
                    : null,
              ),
              const SizedBox(width: 8),
              _WeekButton(
                icon: Icons.chevron_right,
                tooltip: l10n.weekNext,
                onPressed: sunday.isBefore(widget.lastDay)
                    ? () => _moveWeek(1)
                    : null,
              ),
            ],
          ),
          const SizedBox(height: 10),
          TableCalendar<void>(
            locale: Localizations.localeOf(context).languageCode,
            firstDay: widget.firstDay,
            lastDay: widget.lastDay,
            focusedDay: _focused,
            calendarFormat: CalendarFormat.week,
            startingDayOfWeek: StartingDayOfWeek.monday,
            headerVisible: false,
            // Tên thứ nằm chung ô với số ngày để nền chọn phủ cả hai.
            daysOfWeekVisible: false,
            rowHeight: 80,
            // Không chặn thao tác cuộn dọc của màn hình.
            availableGestures: AvailableGestures.horizontalSwipe,
            selectedDayPredicate: (day) => isSameDay(day, widget.selected),
            onDaySelected: (day, _) => widget.onSelected(_local(day)),
            onPageChanged: (day) =>
                setState(() => _focused = _clamp(_local(day))),
            calendarBuilders: CalendarBuilders(
              prioritizedBuilder: (_, day, _) {
                final value = _local(day);
                return WeekDayCell(
                  day: value,
                  count: widget.counts[value] ?? 0,
                  isSelected: isSameDay(value, widget.selected),
                  isEnabled:
                      !value.isBefore(widget.firstDay) &&
                      !value.isAfter(widget.lastDay),
                );
              },
              // Thư viện tự đọc thứ và ngày, đồng thời bỏ nhãn trong ô, nên
              // trạng thái chọn và số lịch phải đặt ở lớp này.
              markerBuilder: (context, day, _) {
                final count = widget.counts[_local(day)] ?? 0;
                return Positioned.fill(
                  child: Semantics(
                    button: true,
                    selected: isSameDay(day, widget.selected),
                    label: count > 0 ? l10n.bookingDayCount('$count') : null,
                    child: const SizedBox.expand(),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _WeekButton extends StatelessWidget {
  const _WeekButton({
    required this.icon,
    required this.tooltip,
    required this.onPressed,
  });

  final IconData icon;
  final String tooltip;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) => IconButton(
    icon: Icon(icon),
    tooltip: tooltip,
    onPressed: onPressed,
    style: IconButton.styleFrom(
      minimumSize: const Size.square(44),
      backgroundColor: AppColors.grayLightColor,
      foregroundColor: AppColors.blackColor,
      disabledBackgroundColor: AppColors.grayLightColor,
      disabledForegroundColor: AppColors.grayColor,
    ),
  );
}

/// Một ngày: thứ, số ngày và số lịch đã đặt.
class WeekDayCell extends StatelessWidget {
  const WeekDayCell({
    super.key,
    required this.day,
    required this.count,
    required this.isSelected,
    required this.isEnabled,
  });

  final DateTime day;
  final int count;
  final bool isSelected;
  final bool isEnabled;

  @override
  Widget build(BuildContext context) {
    final color = isSelected
        ? AppColors.whiteColor
        : isEnabled
        ? AppColors.blackColor
        : AppColors.grayColor;
    return AnimatedContainer(
      width: double.infinity,
      height: double.infinity,
      duration: const Duration(milliseconds: 200),
      margin: const EdgeInsets.symmetric(horizontal: 2),
      padding: const EdgeInsets.symmetric(horizontal: 2, vertical: 6),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        gradient: isSelected
            ? LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [AppColors.primaryColor, AppColors.primaryDarkColor],
              )
            : null,
      ),
      // Cỡ chữ hệ thống lớn thì thu lại cho vừa ô.
      child: FittedBox(
        fit: BoxFit.scaleDown,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            AppText(
              formatWeekday(context, day),
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w500,
                color: color,
              ),
            ),
            AppText(
              '${day.day}',
              style: TextStyle(
                fontSize: 18,
                height: 1.3,
                fontWeight: FontWeight.bold,
                color: color,
              ),
            ),
            const SizedBox(height: 2),
            // Luôn giữ chỗ để các ngày thẳng hàng.
            Container(
              width: 20,
              height: 20,
              alignment: Alignment.center,
              decoration: count == 0
                  ? null
                  : BoxDecoration(
                      shape: BoxShape.circle,
                      color: isSelected
                          ? AppColors.whiteColor.withValues(alpha: 0.25)
                          : AppColors.confirmedTintColor,
                    ),
              child: count == 0
                  ? null
                  : AppText(
                      '$count',
                      style: TextStyle(
                        fontSize: 11,
                        height: 1,
                        fontWeight: FontWeight.bold,
                        color: isSelected
                            ? AppColors.whiteColor
                            : AppColors.confirmedInkColor,
                      ),
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
