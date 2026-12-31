import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/di/injector.dart';
import '../../../../core/localization/l10n_extension.dart';
import '../../../../shared/widgets/app_loading.dart';
import '../../../../shared/widgets/app_scaffold.dart';
import '../../../../shared/widgets/toast.dart';
import '../../domain/entities/appointment.dart';
import '../cubit/appointment_detail_cubit.dart';
import 'appointment_formatters.dart';
import 'appointment_section.dart';

/// Khung chung cho các màn của một lịch hẹn: tải dữ liệu, chờ, lỗi, báo toast.
class AppointmentDetailScope extends StatelessWidget {
  const AppointmentDetailScope({
    super.key,
    required this.id,
    required this.title,
    required this.builder,
    this.onChanged,
  });

  final String id;
  final String title;
  final Widget Function(
    BuildContext context,
    AppointmentDetailState state,
    Appointment appointment,
  )
  builder;

  /// Lịch vừa đổi so với lần trước; dùng để điều hướng và báo kết quả.
  final void Function(BuildContext context, Appointment appointment)? onChanged;

  @override
  Widget build(BuildContext context) => BlocProvider(
    create: (_) => AppointmentDetailCubit(sl(), id)..load(),
    child: MultiBlocListener(
      listeners: [
        BlocListener<AppointmentDetailCubit, AppointmentDetailState>(
          listenWhen: (previous, current) =>
              current.error != null &&
              previous.error != current.error &&
              current.appointment != null,
          listener: (context, state) => Toast.show.error(
            context,
            appointmentErrorText(context.l10n, state.error!),
          ),
        ),
        BlocListener<AppointmentDetailCubit, AppointmentDetailState>(
          listenWhen: (previous, current) =>
              previous.appointment != null &&
              previous.appointment != current.appointment,
          listener: (context, state) =>
              onChanged?.call(context, state.appointment!),
        ),
      ],
      child: AppScaffold(
        title: title,
        isShowBackButton: true,
        body: BlocBuilder<AppointmentDetailCubit, AppointmentDetailState>(
          builder: (context, state) {
            final appointment = state.appointment;
            if (appointment != null) {
              return builder(context, state, appointment);
            }
            if (state.error == null) return const Center(child: AppLoading());
            return Center(
              child: AppointmentMessage(
                icon: Icons.error_outline,
                message: appointmentErrorText(context.l10n, state.error!),
                actionLabel: context.l10n.retry,
                onAction: context.read<AppointmentDetailCubit>().load,
              ),
            );
          },
        ),
      ),
    ),
  );
}
