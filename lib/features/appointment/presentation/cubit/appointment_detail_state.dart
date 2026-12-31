part of 'appointment_detail_cubit.dart';

class AppointmentDetailState extends Equatable {
  const AppointmentDetailState({
    this.appointment,
    this.payment,
    this.isBusy = false,
    this.error,
  });

  final Appointment? appointment;

  /// Chỉ có khi lịch đang chờ thanh toán.
  final PaymentInfo? payment;
  final bool isBusy;

  /// Lỗi của thao tác vừa rồi, tự mất khi bắt đầu thao tác mới.
  final AppointmentErrorType? error;

  AppointmentDetailState copyWith({
    Appointment? appointment,
    PaymentInfo? payment,
    bool isBusy = false,
    AppointmentErrorType? error,
  }) => AppointmentDetailState(
    appointment: appointment ?? this.appointment,
    payment: payment ?? this.payment,
    isBusy: isBusy,
    error: error,
  );

  @override
  List<Object?> get props => [appointment, payment, isBusy, error];
}
