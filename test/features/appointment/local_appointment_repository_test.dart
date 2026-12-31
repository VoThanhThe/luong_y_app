import 'package:flutter_test/flutter_test.dart';
import 'package:luong_y_app/features/appointment/data/repositories/local_appointment_repository.dart';
import 'package:luong_y_app/features/appointment/domain/entities/appointment.dart';
import 'package:luong_y_app/features/appointment/domain/entities/booking.dart';
import 'package:luong_y_app/features/appointment/domain/repositories/appointment_repository.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  // Thứ Sáu.
  var now = DateTime(2026, 12, 25, 9);
  late LocalAppointmentRepository repository;

  setUp(() {
    now = DateTime(2026, 12, 25, 9);
    repository = LocalAppointmentRepository(
      now: () => now,
      latency: Duration.zero,
    );
  });

  Matcher throwsType(AppointmentErrorType type) =>
      throwsA(isA<AppointmentException>().having((e) => e.type, 'type', type));

  Future<List<TimeSlot>> slotsOf(DateTime day, [Doctor? doctor]) async {
    final catalog = await repository.getCatalog();
    return repository.getSlots(
      day: day,
      clinic: catalog.clinics.first,
      department: catalog.departments.first,
      doctor: doctor,
    );
  }

  Future<BookingDraft> draft({bool withDoctor = true}) async {
    final catalog = await repository.getCatalog();
    final doctor = withDoctor ? catalog.doctors.first : null;
    final slots = await slotsOf(DateTime(2026, 12, 29), doctor);
    return BookingDraft(
      patient: catalog.profiles.first,
      hasInsurance: true,
      symptoms: 'Đau lưng',
      clinic: catalog.clinics.first,
      department: catalog.departments.first,
      doctor: doctor,
      startAt: slots.firstWhere((slot) => slot.isAvailable).startAt,
    );
  }

  test('dữ liệu mẫu có đủ mọi trạng thái', () async {
    final items = await repository.getAppointments();
    expect(
      items.map((item) => item.status).toSet(),
      AppointmentStatus.values.toSet(),
    );
  });

  test('có bác sĩ: trả tiền xong là tự xác nhận', () async {
    final created = await repository.createAppointment(await draft());
    expect(created.status, AppointmentStatus.awaitingPayment);
    expect(created.hasInsurance, isTrue);
    expect(created.holdUntil, now.add(const Duration(minutes: 15)));

    final paid = await repository.checkPayment(created.id);
    expect(paid.status, AppointmentStatus.confirmed);
    expect(paid.isPaid, isTrue);
  });

  test('để phòng khám xếp bác sĩ: trả tiền xong vẫn chờ duyệt', () async {
    final created = await repository.createAppointment(
      await draft(withDoctor: false),
    );
    final paid = await repository.checkPayment(created.id);
    expect(paid.status, AppointmentStatus.pendingApproval);
    expect(
      repository.getTicketPdf(created.id),
      throwsType(AppointmentErrorType.notAllowed),
    );
  });

  test('giờ đã giữ thì không đặt trùng, huỷ rồi thì trống lại', () async {
    final booking = await draft();
    final created = await repository.createAppointment(booking);
    await expectLater(
      repository.createAppointment(booking),
      throwsType(AppointmentErrorType.slotTaken),
    );
    await repository.cancel(created.id, CancelReason.busy);
    expect(
      (await repository.createAppointment(booking)).startAt,
      booking.startAt,
    );
  });

  test('hết thời gian giữ chỗ thì tự huỷ và không nhận tiền nữa', () async {
    final created = await repository.createAppointment(await draft());
    now = now.add(const Duration(minutes: 15));
    final expired = await repository.getAppointment(created.id);
    expect(expired.status, AppointmentStatus.cancelled);
    expect(expired.outcome, CancelOutcome.paymentExpired);
    expect(
      repository.checkPayment(created.id),
      throwsType(AppointmentErrorType.notAllowed),
    );
  });

  test('huỷ trước đúng 24 giờ được hoàn tiền, muộn hơn thì không', () async {
    final booking = await draft();
    for (final (left, isRefundable) in [
      (const Duration(hours: 24), true),
      (const Duration(hours: 23, minutes: 59), false),
    ]) {
      now = DateTime(2026, 12, 25, 9);
      final created = await repository.createAppointment(booking);
      await repository.checkPayment(created.id);
      now = booking.startAt!.subtract(left);
      final cancelled = await repository.cancel(created.id, CancelReason.other);
      expect(cancelled.outcome, CancelOutcome.byPatient);
      expect(cancelled.isRefundable, isRefundable);
      expect(
        repository.cancel(created.id, CancelReason.other),
        throwsType(AppointmentErrorType.notAllowed),
      );
    }
  });

  test('chỉ được đổi lịch một lần', () async {
    final created = await repository.createAppointment(await draft());
    await repository.checkPayment(created.id);
    final free = (await slotsOf(
      DateTime(2026, 12, 30),
      created.doctor,
    )).where((slot) => slot.isAvailable).toList();
    final moved = await repository.reschedule(created.id, free.first.startAt);
    expect(moved.startAt, free.first.startAt);
    expect(
      repository.reschedule(created.id, free.last.startAt),
      throwsType(AppointmentErrorType.notAllowed),
    );
  });

  test('chủ nhật nghỉ, giờ đã qua không đặt được', () async {
    expect(await slotsOf(DateTime(2026, 12, 27)), isEmpty);
    final today = await slotsOf(DateTime(2026, 12, 25));
    expect(today.first.isAvailable, isFalse);
  });

  test('mã không có thì báo không tìm thấy', () {
    expect(
      repository.getAppointment('nope'),
      throwsType(AppointmentErrorType.notFound),
    );
  });

  test('tạo được phiếu PDF tiếng Việt', () async {
    final confirmed = (await repository.getAppointments()).firstWhere(
      (item) => item.status == AppointmentStatus.confirmed,
    );
    final bytes = await repository.getTicketPdf(confirmed.id);
    expect(String.fromCharCodes(bytes.take(4)), '%PDF');
  });
}
