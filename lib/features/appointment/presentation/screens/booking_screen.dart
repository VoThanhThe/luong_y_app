import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/di/injector.dart';
import '../../../../core/localization/l10n_extension.dart';
import '../../../../core/router/app_routes.dart';
import '../../../../shared/widgets/app_loading.dart';
import '../../../../shared/widgets/app_scaffold.dart';
import '../../../../shared/widgets/toast.dart';
import '../../domain/entities/booking.dart';
import '../cubit/booking_cubit.dart';
import '../widgets/appointment_formatters.dart';
import '../widgets/appointment_section.dart';
import '../widgets/booking_information_step.dart';
import '../widgets/booking_progress.dart';
import '../widgets/booking_review_step.dart';
import '../widgets/booking_schedule_step.dart';

/// Bước 1 đến 3 của việc đặt lịch. Tạo được lịch thì sang màn thanh toán.
class BookingScreen extends StatelessWidget {
  const BookingScreen({super.key, this.initialDraft});

  /// Có giá trị khi đặt lại từ một lịch cũ.
  final BookingDraft? initialDraft;

  @override
  Widget build(BuildContext context) => BlocProvider(
    create: (_) => BookingCubit(sl(), initialDraft: initialDraft)..load(),
    child: BlocConsumer<BookingCubit, BookingState>(
      listenWhen: (previous, current) =>
          (current.error != null && previous.error != current.error) ||
          previous.createdId != current.createdId,
      listener: (context, state) {
        if (state.createdId case final id?) {
          // Lịch đã tạo nên thay màn này, quay lại sẽ về danh sách.
          context.pushReplacement(AppRoutes.appointmentPayment(id));
        } else if (state.catalog != null) {
          Toast.show.error(
            context,
            appointmentErrorText(context.l10n, state.error!),
          );
        }
      },
      builder: (context, state) {
        final cubit = context.read<BookingCubit>();
        return PopScope(
          canPop: state.step == BookingStep.information,
          onPopInvokedWithResult: (didPop, _) {
            if (didPop || state.isBusy) return;
            cubit.goTo(BookingStep.values[state.step.index - 1]);
          },
          child: AppScaffold(
            title: context.l10n.appointmentBookNew,
            isShowBackButton: true,
            body: Column(
              children: [
                BookingProgress(current: state.step.index),
                Expanded(child: _step(context, state)),
              ],
            ),
          ),
        );
      },
    ),
  );

  Widget _step(BuildContext context, BookingState state) {
    final catalog = state.catalog;
    if (catalog == null) {
      if (state.error == null) return const Center(child: AppLoading());
      return Center(
        child: AppointmentMessage(
          icon: Icons.cloud_off,
          message: context.l10n.connectionFailed,
          actionLabel: context.l10n.retry,
          onAction: context.read<BookingCubit>().load,
        ),
      );
    }
    return switch (state.step) {
      BookingStep.information => BookingInformationStep(
        catalog: catalog,
        draft: state.draft,
      ),
      BookingStep.schedule => BookingScheduleStep(
        catalog: catalog,
        draft: state.draft,
      ),
      BookingStep.review => BookingReviewStep(state: state),
    };
  }
}
