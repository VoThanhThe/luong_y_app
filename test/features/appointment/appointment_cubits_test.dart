import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:luong_y_app/features/appointment/presentation/cubit/booked_days_cubit.dart';
import 'package:luong_y_app/features/appointment/data/repositories/local_appointment_repository.dart';
import 'package:luong_y_app/features/appointment/domain/entities/appointment.dart';
import 'package:luong_y_app/features/appointment/domain/entities/booking.dart';
import 'package:luong_y_app/features/appointment/domain/repositories/appointment_repository.dart';
import 'package:luong_y_app/features/appointment/presentation/cubit/appointment_detail_cubit.dart';
import 'package:luong_y_app/features/appointment/presentation/cubit/appointment_list_cubit.dart';
import 'package:luong_y_app/features/appointment/presentation/cubit/booking_cubit.dart';
import 'package:luong_y_app/features/appointment/presentation/cubit/slot_cubit.dart';
import 'package:mocktail/mocktail.dart';

import '../../helpers/test_helpers.dart';

void main() {
  late LocalAppointmentRepository local;
  late MockAppointmentRepository mock;

  setUpAll(() {
    registerFallbackValue(const BookingDraft());
    registerFallbackValue(DateTime(2026));
    registerFallbackValue(const CatalogItem(id: '', name: ''));
  });

  setUp(() {
    local = LocalAppointmentRepository(latency: Duration.zero);
    mock = MockAppointmentRepository();
    when(() => mock.changes).thenAnswer((_) => const Stream.empty());
  });

  group('AppointmentListCubit', () {
    test('chia tab, sắp xếp và tự tải lại khi có thay đổi', () async {
      final cubit = AppointmentListCubit(local);
      addTearDown(cubit.close);
      await cubit.load();
      expect(cubit.state.status, LoadStatus.ready);
      final pending = cubit.state.of(AppointmentTab.pending);
      expect(pending, hasLength(2));
      expect(pending.first.startAt.isBefore(pending.last.startAt), isTrue);
      final cancelled = cubit.state.of(AppointmentTab.cancelled);
      expect(cancelled.first.startAt.isAfter(cancelled.last.startAt), isTrue);

      await local.cancel(pending.first.id, CancelReason.busy);
      await Future<void>.delayed(const Duration(milliseconds: 20));
      expect(cubit.state.of(AppointmentTab.pending), hasLength(1));
      expect(cubit.state.of(AppointmentTab.cancelled), hasLength(3));
    });

    test('tải lỗi thì báo lỗi, thử lại được', () async {
      when(() => mock.getAppointments()).thenThrow(Exception());
      final cubit = AppointmentListCubit(mock);
      addTearDown(cubit.close);
      await cubit.load();
      expect(cubit.state.status, LoadStatus.failure);

      when(() => mock.getAppointments()).thenAnswer((_) async => []);
      await cubit.load();
      expect(cubit.state.status, LoadStatus.ready);

      // Đã có danh sách thì lỗi tải lại không xoá mất.
      when(() => mock.getAppointments()).thenThrow(Exception());
      await cubit.load();
      expect(cubit.state.status, LoadStatus.ready);
    });
  });

  group('AppointmentDetailCubit', () {
    test(
      'chờ thanh toán có thông tin chuyển khoản, trả xong đổi trạng thái',
      () async {
        final cubit = AppointmentDetailCubit(local, '1');
        addTearDown(cubit.close);
        await cubit.load();
        expect(cubit.state.payment, isNotNull);
        await cubit.checkPayment();
        expect(cubit.state.appointment!.status, AppointmentStatus.confirmed);
      },
    );

    test('lỗi giữ lại lịch đang xem và mất khi thao tác lại', () async {
      final item = await local.getAppointment('3');
      when(() => mock.getAppointment('3')).thenAnswer((_) async => item);
      when(() => mock.checkPayment('3')).thenThrow(
        const AppointmentException(AppointmentErrorType.paymentNotReceived),
      );
      final cubit = AppointmentDetailCubit(mock, '3');
      addTearDown(cubit.close);
      await cubit.load();
      await cubit.checkPayment();
      expect(cubit.state.error, AppointmentErrorType.paymentNotReceived);
      expect(cubit.state.appointment, item);
      expect(cubit.state.isBusy, isFalse);
      await cubit.load();
      expect(cubit.state.error, isNull);
    });
  });

  group('BookingCubit', () {
    Future<BookingCubit> ready(AppointmentRepository repository) async {
      final cubit = BookingCubit(repository);
      addTearDown(cubit.close);
      await cubit.load();
      final catalog = cubit.state.catalog!;
      cubit
        ..submitInformation(
          patient: catalog.profiles.first,
          hasInsurance: false,
          symptoms: 'Đau lưng',
          clinic: catalog.clinics.first,
        )
        ..selectDepartment(catalog.departments.first)
        ..selectDoctor(catalog.doctors.first)
        ..selectTime(DateTime(2030, 1, 2, 9))
        ..goTo(BookingStep.review);
      return cubit;
    }

    test('đổi chuyên khoa, bác sĩ hoặc cơ sở thì bỏ giờ đã chọn', () async {
      final cubit = await ready(local);
      final catalog = cubit.state.catalog!;
      cubit.selectDoctor(null);
      expect(cubit.state.draft.startAt, isNull);

      cubit
        ..selectDoctor(catalog.doctors.first)
        ..selectTime(DateTime(2030, 1, 2, 9))
        ..selectDepartment(catalog.departments.last);
      expect(cubit.state.draft.doctor, isNull);
      expect(cubit.state.draft.startAt, isNull);

      void resubmit(CatalogItem clinic) => cubit.submitInformation(
        patient: catalog.profiles.first,
        hasInsurance: true,
        symptoms: 'Đau lưng',
        clinic: clinic,
      );
      cubit.selectTime(DateTime(2030, 1, 2, 9));
      resubmit(catalog.clinics.first);
      expect(cubit.state.draft.startAt, isNotNull);
      resubmit(catalog.clinics.last);
      expect(cubit.state.draft.startAt, isNull);
    });

    test('chưa đồng ý thì không gửi', () async {
      final cubit = await ready(local);
      await cubit.submit();
      expect(cubit.state.createdId, isNull);
    });

    test('giờ vừa bị đặt thì về chọn lịch, giữ phần còn lại', () async {
      final catalog = await local.getCatalog();
      when(() => mock.getCatalog()).thenAnswer((_) async => catalog);
      when(
        () => mock.createAppointment(any()),
      ).thenThrow(const AppointmentException(AppointmentErrorType.slotTaken));
      final cubit = await ready(mock);
      cubit.setConsent(true);
      await cubit.submit();
      expect(cubit.state.step, BookingStep.schedule);
      expect(cubit.state.error, AppointmentErrorType.slotTaken);
      expect(cubit.state.isBusy, isFalse);
      expect(cubit.state.draft.startAt, isNull);
      expect(cubit.state.draft.symptoms, 'Đau lưng');
    });

    test('tải danh mục lỗi thì báo lỗi', () async {
      when(() => mock.getCatalog()).thenThrow(Exception());
      final cubit = BookingCubit(mock);
      addTearDown(cubit.close);
      await cubit.load();
      expect(cubit.state.error, AppointmentErrorType.unknown);
    });
  });

  test('SlotCubit bỏ qua kết quả của ngày cũ và báo lỗi', () async {
    final first = Completer<List<TimeSlot>>();
    final day1 = DateTime(2030, 1, 2);
    final day2 = DateTime(2030, 1, 3);
    Future<List<TimeSlot>> call(DateTime day) => mock.getSlots(
      day: day,
      clinic: any(named: 'clinic'),
      department: any(named: 'department'),
      doctor: any(named: 'doctor'),
    );
    when(() => call(day1)).thenAnswer((_) => first.future);
    when(() => call(day2)).thenThrow(Exception());
    const item = CatalogItem(id: '1', name: 'A');
    final cubit = SlotCubit(
      mock,
      clinic: item,
      department: item,
      doctor: null,
      day: day1,
    );
    addTearDown(cubit.close);
    final pending = cubit.load(day1);
    await cubit.load(day2);
    first.complete([TimeSlot(startAt: day1, isAvailable: true)]);
    await pending;
    expect(cubit.state.day, day2);
    expect(cubit.state.hasError, isTrue);
    expect(cubit.state.slots, isEmpty);
  });

  test('BookedDaysCubit chỉ đếm lịch còn hiệu lực, lỗi thì để trống', () async {
    final now = DateTime(2030, 1, 7, 8);
    final cubit = BookedDaysCubit(
      LocalAppointmentRepository(now: () => now, latency: Duration.zero),
    );
    addTearDown(cubit.close);
    await cubit.load();
    expect(cubit.state, {
      DateTime(2030, 1, 10): 1,
      DateTime(2030, 1, 12): 1,
      DateTime(2030, 1, 15): 1,
    });

    when(mock.getAppointments).thenThrow(Exception());
    final failed = BookedDaysCubit(mock);
    addTearDown(failed.close);
    await failed.load();
    expect(failed.state, isEmpty);
  });
}
