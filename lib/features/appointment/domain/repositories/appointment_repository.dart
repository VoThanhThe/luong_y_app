import 'dart:typed_data';

import '../entities/appointment.dart';
import '../entities/booking.dart';

enum AppointmentErrorType {
  notFound,

  /// Khung giờ vừa có người khác giữ.
  slotTaken,
  paymentNotReceived,

  /// Trạng thái hoặc thời hạn hiện tại không cho phép thao tác.
  notAllowed,
  unknown;

  static AppointmentErrorType of(Object error) =>
      error is AppointmentException ? error.type : unknown;
}

class AppointmentException implements Exception {
  const AppointmentException(this.type);

  final AppointmentErrorType type;

  @override
  String toString() => 'AppointmentException(${type.name})';
}

/// Nguồn dữ liệu lịch hẹn. Khi có API chỉ cần viết thêm một bản cài đặt và
/// đăng ký lại ở `core/di/injector.dart`; cubit và màn hình giữ nguyên.
abstract interface class AppointmentRepository {
  /// Báo khi có lịch thay đổi để danh sách tải lại.
  Stream<void> get changes;

  Future<List<Appointment>> getAppointments();

  Future<Appointment> getAppointment(String id);

  Future<BookingCatalog> getCatalog();

  Future<List<TimeSlot>> getSlots({
    required DateTime day,
    required CatalogItem clinic,
    required CatalogItem department,
    Doctor? doctor,
  });

  /// Tạo lịch và giữ chỗ để chờ thanh toán.
  Future<Appointment> createAppointment(BookingDraft draft);

  Future<PaymentInfo> getPaymentInfo(String id);

  /// Hỏi xem đã nhận tiền chưa; chưa thì ném
  /// [AppointmentErrorType.paymentNotReceived].
  Future<Appointment> checkPayment(String id);

  Future<Appointment> cancel(String id, CancelReason reason);

  Future<Appointment> reschedule(String id, DateTime startAt);

  Future<Uint8List> getTicketPdf(String id);
}
