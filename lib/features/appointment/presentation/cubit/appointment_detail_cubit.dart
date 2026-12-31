import 'dart:async';

import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/entities/appointment.dart';
import '../../domain/entities/booking.dart';
import '../../domain/repositories/appointment_repository.dart';

part 'appointment_detail_state.dart';

/// Một lịch hẹn: dùng cho màn chi tiết, thanh toán, phiếu khám và đổi lịch.
class AppointmentDetailCubit extends Cubit<AppointmentDetailState> {
  AppointmentDetailCubit(this._repository, this.id)
    : super(const AppointmentDetailState()) {
    // Lịch có thể vừa đổi ở màn khác, ví dụ đổi giờ rồi quay lại chi tiết.
    _subscription = _repository.changes.listen((_) => load());
  }

  final AppointmentRepository _repository;
  final String id;
  late final StreamSubscription<void> _subscription;

  Future<void> load() => _run(() async {
    final appointment = await _repository.getAppointment(id);
    final isUnpaid = appointment.status == AppointmentStatus.awaitingPayment;
    return state.copyWith(
      appointment: appointment,
      payment: isUnpaid ? await _repository.getPaymentInfo(id) : null,
    );
  });

  Future<void> checkPayment() => _update(() => _repository.checkPayment(id));

  Future<void> cancel(CancelReason reason) =>
      _update(() => _repository.cancel(id, reason));

  Future<void> reschedule(DateTime startAt) =>
      _update(() => _repository.reschedule(id, startAt));

  Future<void> _update(Future<Appointment> Function() action) =>
      _run(() async => state.copyWith(appointment: await action()));

  Future<void> _run(Future<AppointmentDetailState> Function() action) async {
    if (state.isBusy) return;
    emit(state.copyWith(isBusy: true));
    try {
      final next = await action();
      if (!isClosed) emit(next);
    } catch (error) {
      if (!isClosed) {
        emit(state.copyWith(error: AppointmentErrorType.of(error)));
      }
    }
  }

  @override
  Future<void> close() async {
    await _subscription.cancel();
    return super.close();
  }
}
