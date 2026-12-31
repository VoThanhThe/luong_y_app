import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/di/injector.dart';
import '../../../../core/localization/l10n_extension.dart';
import '../../../../shared/widgets/app_button.dart';
import '../../../../shared/widgets/app_loading.dart';
import '../../../../shared/widgets/app_text.dart';
import '../../domain/entities/appointment.dart';
import '../../domain/entities/booking.dart';
import '../cubit/booked_days_cubit.dart';
import '../cubit/slot_cubit.dart';
import 'appointment_formatters.dart';
import 'choice_tile.dart';
import 'week_date_picker.dart';

/// Chọn ngày và giờ khám. Đổi nơi khám hoặc bác sĩ thì truyền [key] khác để
/// tải lại từ đầu.
class SlotPicker extends StatefulWidget {
  const SlotPicker({
    super.key,
    required this.clinic,
    required this.department,
    required this.doctor,
    required this.selected,
    required this.onChanged,
  });

  final CatalogItem clinic;
  final CatalogItem department;
  final Doctor? doctor;
  final DateTime? selected;

  /// Nhận `null` khi chuyển ngày, vì giờ cũ không còn đúng.
  final ValueChanged<DateTime?> onChanged;

  @override
  State<SlotPicker> createState() => _SlotPickerState();
}

class _SlotPickerState extends State<SlotPicker> {
  static const _dayCount = 14;

  // Giữ cố định khi màn đang mở, kể cả lúc qua nửa đêm.
  final _firstDay = _dateOnly(DateTime.now(), addDays: 1);
  late final _lastDay = _dateOnly(_firstDay, addDays: _dayCount - 1);

  static DateTime _dateOnly(DateTime value, {int addDays = 0}) =>
      DateTime(value.year, value.month, value.day + addDays);

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (_) {
            final selected = widget.selected;
            final day = selected == null ? _firstDay : _dateOnly(selected);
            return SlotCubit(
              sl(),
              clinic: widget.clinic,
              department: widget.department,
              doctor: widget.doctor,
              day: day,
            )..load(day);
          },
        ),
        BlocProvider(create: (_) => BookedDaysCubit(sl())..load()),
      ],
      child: BlocBuilder<SlotCubit, SlotState>(
        builder: (context, state) => Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            FieldLabel(l10n.bookingDate, isRequired: true),
            const SizedBox(height: 8),
            BlocBuilder<BookedDaysCubit, Map<DateTime, int>>(
              builder: (context, counts) => Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  WeekDatePicker(
                    firstDay: _firstDay,
                    lastDay: _lastDay,
                    selected: state.day,
                    counts: counts,
                    onSelected: (day) {
                      if (day == state.day) return;
                      widget.onChanged(null);
                      context.read<SlotCubit>().load(day);
                    },
                  ),
                  if (counts.keys.any(
                    (day) => !day.isBefore(_firstDay) && !day.isAfter(_lastDay),
                  )) ...[
                    const SizedBox(height: 8),
                    AppText(l10n.bookingDayCountHint, size: 13),
                  ],
                ],
              ),
            ),
            const SizedBox(height: 20),
            FieldLabel(l10n.bookingHour, isRequired: true),
            const SizedBox(height: 8),
            _slots(context, state),
          ],
        ),
      ),
    );
  }

  Widget _slots(BuildContext context, SlotState state) {
    final l10n = context.l10n;
    if (state.isLoading) {
      return const SizedBox(height: 120, child: Center(child: AppLoading()));
    }
    if (state.hasError) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AppText(l10n.connectionFailed),
          AppButton.text(
            label: l10n.retry,
            onPressed: () => context.read<SlotCubit>().load(state.day),
          ),
        ],
      );
    }
    if (state.slots.isEmpty) return AppText(l10n.bookingNoSlots);

    Widget group(String title, bool Function(TimeSlot) test) => Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AppText(title, size: 14),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            for (final slot in state.slots.where(test))
              ChoiceButton(
                label: formatTime(slot.startAt),
                isSelected: slot.startAt == widget.selected,
                onTap: slot.isAvailable
                    ? () => widget.onChanged(slot.startAt)
                    : null,
              ),
          ],
        ),
        const SizedBox(height: 12),
      ],
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        group(l10n.bookingMorning, (slot) => slot.startAt.hour < 12),
        group(l10n.bookingAfternoon, (slot) => slot.startAt.hour >= 12),
        AppText(l10n.bookingFullSlotHint, size: 13),
      ],
    );
  }
}
