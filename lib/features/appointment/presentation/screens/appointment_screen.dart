import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/di/injector.dart';
import '../../../../core/localization/l10n_extension.dart';
import '../../../../core/router/app_routes.dart';
import '../../../../shared/widgets/app_loading.dart';
import '../../../../shared/widgets/app_refresh_indicator.dart';
import '../../../../shared/widgets/app_scaffold.dart';
import '../../domain/entities/appointment.dart';
import '../../domain/entities/booking.dart';
import '../cubit/appointment_list_cubit.dart';
import '../widgets/appointment_card.dart';
import '../widgets/appointment_section.dart';

class AppointmentScreen extends StatelessWidget {
  const AppointmentScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return BlocProvider(
      create: (_) => AppointmentListCubit(sl())..load(),
      child: DefaultTabController(
        length: AppointmentTab.values.length,
        child: AppScaffold(
          title: l10n.appointments,
          action: IconButton(
            tooltip: l10n.appointmentBookNew,
            icon: const Icon(Icons.add_circle, color: Colors.white, size: 36),
            onPressed: () => context.push(AppRoutes.booking),
          ),
          body: BlocBuilder<AppointmentListCubit, AppointmentListState>(
            builder: (context, state) => Column(
              children: [
                _StatusTabs(state: state),
                Expanded(child: _content(context, state)),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _content(BuildContext context, AppointmentListState state) =>
      switch (state.status) {
        LoadStatus.loading => const Center(child: AppLoading()),
        LoadStatus.failure => Center(
          child: AppointmentMessage(
            icon: Icons.cloud_off,
            message: context.l10n.appointmentLoadFailed,
            actionLabel: context.l10n.retry,
            onAction: context.read<AppointmentListCubit>().load,
          ),
        ),
        LoadStatus.ready => TabBarView(
          children: [
            for (final tab in AppointmentTab.values)
              _AppointmentList(items: state.of(tab)),
          ],
        ),
      };

  static String tabLabel(AppLocalizations l10n, AppointmentTab tab) =>
      switch (tab) {
        AppointmentTab.pending => l10n.appointmentTabPending,
        AppointmentTab.confirmed => l10n.appointmentTabConfirmed,
        AppointmentTab.completed => l10n.appointmentTabCompleted,
        AppointmentTab.cancelled => l10n.appointmentTabCancelled,
      };
}

/// Bốn tab chia đều trong khung trắng bo góc, tab đang chọn có nền màu.
class _StatusTabs extends StatelessWidget {
  const _StatusTabs({required this.state});

  final AppointmentListState state;

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.circular(10);
    final textStyle = Theme.of(
      context,
    ).textTheme.titleSmall!.copyWith(fontSize: 13, letterSpacing: 0);
    return Container(
      margin: const EdgeInsets.fromLTRB(12, 12, 12, 0),
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: AppColors.whiteColor,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(
            color: AppColors.blackColor.withValues(alpha: 0.05),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      // Hiệu ứng chạm của TabBar cần một Material nằm trên nền trắng.
      child: Material(
        type: MaterialType.transparency,
        child: TabBar(
          dividerHeight: 0,
          indicatorSize: TabBarIndicatorSize.tab,
          indicator: BoxDecoration(
            borderRadius: radius,
            gradient: LinearGradient(
              colors: [AppColors.primaryColor, AppColors.primaryDarkColor],
            ),
          ),
          splashBorderRadius: radius,
          labelPadding: const EdgeInsets.symmetric(horizontal: 2),
          labelColor: AppColors.whiteColor,
          labelStyle: textStyle.copyWith(fontWeight: FontWeight.bold),
          unselectedLabelColor: AppColors.grayDarkColor,
          unselectedLabelStyle: textStyle.copyWith(fontWeight: FontWeight.w500),
          tabs: [
            for (final tab in AppointmentTab.values)
              Tab(
                height: 44,
                child: _TabLabel(
                  label: AppointmentScreen.tabLabel(context.l10n, tab),
                  count: tab.isUpcoming ? state.of(tab).length : 0,
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _TabLabel extends StatelessWidget {
  const _TabLabel({required this.label, required this.count});

  final String label;
  final int count;

  @override
  Widget build(BuildContext context) {
    // TabBar đổi màu chữ khi chọn; vòng số lượng đi theo màu đó.
    final color = DefaultTextStyle.of(context).style.color!;
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Flexible(
          child: Text(label, maxLines: 1, overflow: TextOverflow.ellipsis),
        ),
        if (count > 0) ...[
          const SizedBox(width: 3),
          Container(
            constraints: const BoxConstraints(minWidth: 18, minHeight: 18),
            padding: const EdgeInsets.symmetric(horizontal: 4),
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.22),
              borderRadius: BorderRadius.circular(9),
            ),
            child: Center(
              widthFactor: 1,
              heightFactor: 1,
              child: Text('$count', style: const TextStyle(fontSize: 11)),
            ),
          ),
        ],
      ],
    );
  }
}

class _AppointmentList extends StatelessWidget {
  const _AppointmentList({required this.items});

  final List<Appointment> items;

  @override
  Widget build(BuildContext context) => AppRefreshIndicator(
    onRefresh: context.read<AppointmentListCubit>().load,
    child: ListView.separated(
      physics: const AlwaysScrollableScrollPhysics(),
      padding: EdgeInsets.fromLTRB(
        16,
        16,
        16,
        16 + MediaQuery.paddingOf(context).bottom,
      ),
      itemCount: items.isEmpty ? 1 : items.length,
      separatorBuilder: (_, _) => const SizedBox(height: 12),
      itemBuilder: (context, index) {
        if (items.isEmpty) {
          return AppointmentMessage(
            icon: Icons.event_note,
            message: context.l10n.appointmentEmpty,
            actionLabel: context.l10n.appointmentBookNew,
            onAction: () => context.push(AppRoutes.booking),
          );
        }
        final item = items[index];
        return AppointmentCard(
          key: ValueKey(item.id),
          appointment: item,
          onTap: () => context.push(AppRoutes.appointmentDetail(item.id)),
          actions: _actions(context, item),
        );
      },
    ),
  );

  List<AppointmentCardAction> _actions(BuildContext context, Appointment item) {
    final l10n = context.l10n;
    // Huỷ cần xem điều kiện hoàn tiền nên mở màn chi tiết để xác nhận.
    final cancel = AppointmentCardAction(
      label: l10n.appointmentCancel,
      isDestructive: true,
      onPressed: () =>
          context.push(AppRoutes.appointmentDetail(item.id), extra: true),
    );
    final rebook = AppointmentCardAction(
      label: l10n.appointmentRebook,
      onPressed: () =>
          context.push(AppRoutes.booking, extra: BookingDraft.from(item)),
    );
    return switch (item.status) {
      AppointmentStatus.awaitingPayment => [
        cancel,
        AppointmentCardAction(
          label: l10n.appointmentPay,
          onPressed: () => context.push(AppRoutes.appointmentPayment(item.id)),
        ),
      ],
      AppointmentStatus.pendingApproval => [cancel],
      AppointmentStatus.confirmed => [
        cancel,
        if (item.canReschedule(DateTime.now()))
          AppointmentCardAction(
            label: l10n.appointmentReschedule,
            onPressed: () =>
                context.push(AppRoutes.appointmentReschedule(item.id)),
          ),
        AppointmentCardAction(
          label: l10n.appointmentTicket,
          onPressed: () => context.push(AppRoutes.appointmentTicket(item.id)),
        ),
      ],
      AppointmentStatus.completed => [
        rebook,
        if (item.resultSummary != null)
          AppointmentCardAction(
            label: l10n.appointmentViewResult,
            onPressed: () => context.push(AppRoutes.appointmentDetail(item.id)),
          ),
      ],
      AppointmentStatus.cancelled => [rebook],
    };
  }
}
