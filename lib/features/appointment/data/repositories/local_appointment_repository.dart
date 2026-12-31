import 'dart:async';
import 'dart:typed_data';

import '../../../../core/constants/sample_data.dart';
import '../../domain/entities/appointment.dart';
import '../../domain/entities/booking.dart';
import '../../domain/repositories/appointment_repository.dart';
import '../sample_catalog.dart';
import '../sample_ticket_pdf.dart';

/// Bản mẫu chạy trong bộ nhớ, dùng tới khi có API. Tắt app là mất dữ liệu vừa
/// đặt; cố ý không ghi xuống máy vì đây là thông tin sức khoẻ.
class LocalAppointmentRepository implements AppointmentRepository {
  LocalAppointmentRepository({
    DateTime Function()? now,
    this.latency = const Duration(milliseconds: 400),
  }) : _now = now ?? DateTime.now {
    _items = _seed(_now());
  }

  final DateTime Function() _now;

  /// Giả lập thời gian chờ mạng.
  final Duration latency;

  final _changes = StreamController<void>.broadcast();
  late final List<Appointment> _items;
  var _nextId = 100;

  static const _fee = 150000;
  static final _openMinutes = [
    for (var m = 8 * 60; m <= 11 * 60; m += 30) m,
    for (var m = 14 * 60; m <= 16 * 60 + 30; m += 30) m,
  ];

  static const _saiGon = Clinic(
    id: 'c1',
    name: 'Bệnh viện Hoàn Mỹ Sài Gòn',
    region: 'Hồ Chí Minh',
    address: 'Phú Nhuận, TP. Hồ Chí Minh',
  );
  static const _thuDuc = Clinic(
    id: 'c2',
    name: 'Bệnh viện Hoàn Mỹ Thủ Đức',
    region: 'Hồ Chí Minh',
    address: 'Thủ Đức, TP. Hồ Chí Minh',
  );

  /// Phòng khám "Lương Y ..." là tên đặt ra để làm mẫu.
  static const _clinics = [
    _saiGon,
    _thuDuc,
    Clinic(
      id: 'c5',
      name: 'Phòng khám Lương Y Quận 1',
      region: 'Hồ Chí Minh',
      address: 'Quận 1, TP. Hồ Chí Minh',
    ),
    Clinic(
      id: 'c6',
      name: 'Phòng khám Lương Y Tân Bình',
      region: 'Hồ Chí Minh',
      address: 'Tân Bình, TP. Hồ Chí Minh',
    ),
    Clinic(
      id: 'c7',
      name: 'Phòng khám Lương Y Cầu Giấy',
      region: 'Hà Nội',
      address: 'Cầu Giấy, Hà Nội',
    ),
    Clinic(
      id: 'c8',
      name: 'Phòng khám Lương Y Đống Đa',
      region: 'Hà Nội',
      address: 'Đống Đa, Hà Nội',
    ),
    Clinic(
      id: 'c3',
      name: 'Bệnh viện Hoàn Mỹ Đà Nẵng',
      region: 'Đà Nẵng',
      address: 'Thanh Khê, Đà Nẵng',
    ),
    Clinic(
      id: 'c9',
      name: 'Phòng khám Lương Y Hải Châu',
      region: 'Đà Nẵng',
      address: 'Hải Châu, Đà Nẵng',
    ),
    Clinic(
      id: 'c4',
      name: 'Bệnh viện Hoàn Mỹ Cửu Long',
      region: 'Cần Thơ',
      address: 'Cái Răng, Cần Thơ',
    ),
    Clinic(
      id: 'c10',
      name: 'Phòng khám Lương Y Ninh Kiều',
      region: 'Cần Thơ',
      address: 'Ninh Kiều, Cần Thơ',
    ),
  ];
  static const _traditional = CatalogItem(id: 'k1', name: 'Y học cổ truyền');
  static const _joints = CatalogItem(id: 'k2', name: 'Cơ xương khớp');
  static const _acupuncture = CatalogItem(id: 'k3', name: 'Châm cứu');
  static const _departments = [
    _traditional,
    _joints,
    _acupuncture,
    CatalogItem(id: 'k4', name: 'Phục hồi chức năng'),
    CatalogItem(id: 'k5', name: 'Nội tổng quát'),
    CatalogItem(id: 'k6', name: 'Tim mạch'),
    CatalogItem(id: 'k7', name: 'Thần kinh'),
    CatalogItem(id: 'k8', name: 'Tiêu hóa'),
    CatalogItem(id: 'k9', name: 'Hô hấp'),
    CatalogItem(id: 'k10', name: 'Nội tiết'),
    CatalogItem(id: 'k11', name: 'Da liễu'),
    CatalogItem(id: 'k12', name: 'Tai mũi họng'),
    CatalogItem(id: 'k13', name: 'Mắt'),
    CatalogItem(id: 'k14', name: 'Răng hàm mặt'),
    CatalogItem(id: 'k15', name: 'Nhi khoa'),
    CatalogItem(id: 'k16', name: 'Sản phụ khoa'),
    CatalogItem(id: 'k17', name: 'Thận - Tiết niệu'),
    CatalogItem(id: 'k18', name: 'Sức khỏe tâm thần'),
    CatalogItem(id: 'k19', name: 'Dị ứng - Miễn dịch'),
    CatalogItem(id: 'k20', name: 'Ung bướu'),
  ];
  static const _khoa = Doctor(
    id: 'd1',
    name: 'BS. Trần Minh Khoa',
    departmentId: 'k1',
  );
  static const _ha = Doctor(
    id: 'd2',
    name: 'BS. Phạm Thu Hà',
    departmentId: 'k2',
  );
  static const _lam = Doctor(
    id: 'd3',
    name: 'BS. Lê Hoàng Lâm',
    departmentId: 'k3',
  );

  static final _self = PatientInfo(
    fullName: SampleData.userName,
    phone: SampleData.userPhone,
    gender: Gender.male,
    birthDate: DateTime(1990, 5, 12),
  );
  static final _relative = PatientInfo(
    fullName: 'Lê Thị Hoa',
    phone: '0900000000',
    gender: Gender.female,
    birthDate: DateTime(1962, 8, 20),
  );

  @override
  Stream<void> get changes => _changes.stream;

  @override
  Future<List<Appointment>> getAppointments() async {
    await _wait();
    return List.unmodifiable(_items);
  }

  @override
  Future<Appointment> getAppointment(String id) async {
    await _wait();
    return _find(id);
  }

  @override
  Future<BookingCatalog> getCatalog() async {
    await _wait();
    return BookingCatalog(
      profiles: [_self, _relative],
      clinics: _clinics,
      departments: _departments,
      doctors: const [_khoa, _ha, _lam, ...sampleDoctors],
      symptoms: sampleSymptoms,
      fee: _fee,
    );
  }

  @override
  Future<List<TimeSlot>> getSlots({
    required DateTime day,
    required CatalogItem clinic,
    required CatalogItem department,
    Doctor? doctor,
  }) async {
    await _wait();
    if (day.weekday == DateTime.sunday) return const [];
    return [
      for (final minutes in _openMinutes)
        TimeSlot(
          startAt: DateTime(day.year, day.month, day.day, 0, minutes),
          isAvailable: _isFree(
            DateTime(day.year, day.month, day.day, 0, minutes),
            doctor,
          ),
        ),
    ];
  }

  @override
  Future<Appointment> createAppointment(BookingDraft draft) async {
    await _wait();
    final startAt = draft.startAt!;
    if (!_isFree(startAt, draft.doctor)) {
      throw const AppointmentException(AppointmentErrorType.slotTaken);
    }
    final id = '${_nextId++}';
    final appointment = Appointment(
      id: id,
      code: _codeOf(id, startAt),
      status: AppointmentStatus.awaitingPayment,
      patient: draft.patient!,
      hasInsurance: draft.hasInsurance ?? false,
      symptoms: draft.symptoms,
      clinic: draft.clinic!,
      department: draft.department!,
      doctor: draft.doctor,
      startAt: startAt,
      fee: _fee,
      holdUntil: _now().add(AppointmentPolicy.holdDuration),
    );
    _items.add(appointment);
    _changes.add(null);
    return appointment;
  }

  @override
  Future<PaymentInfo> getPaymentInfo(String id) async {
    await _wait();
    final appointment = _find(id);
    return PaymentInfo(
      bankName: 'Ngân hàng mẫu',
      accountNumber: '0000000000',
      amount: appointment.fee,
      content: appointment.code.replaceAll('-', ''),
      qrData: 'QR MAU - KHONG THANH TOAN',
      isSample: true,
    );
  }

  /// Bản mẫu coi như tiền đã về ngay lần kiểm tra đầu tiên.
  @override
  Future<Appointment> checkPayment(String id) async {
    await _wait();
    final appointment = _find(id);
    if (appointment.isPaid) return appointment;
    if (appointment.status != AppointmentStatus.awaitingPayment) {
      throw const AppointmentException(AppointmentErrorType.notAllowed);
    }
    return _replace(
      appointment.copyWith(
        paidAt: _now(),
        status: appointment.doctor == null
            ? AppointmentStatus.pendingApproval
            : AppointmentStatus.confirmed,
      ),
    );
  }

  @override
  Future<Appointment> cancel(String id, CancelReason reason) async {
    await _wait();
    final appointment = _find(id);
    if (!appointment.canCancel) {
      throw const AppointmentException(AppointmentErrorType.notAllowed);
    }
    return _replace(
      appointment.copyWith(
        status: AppointmentStatus.cancelled,
        outcome: CancelOutcome.byPatient,
        cancelReason: reason,
        isRefundable: appointment.refundsOnCancel(_now()),
      ),
    );
  }

  @override
  Future<Appointment> reschedule(String id, DateTime startAt) async {
    await _wait();
    final appointment = _find(id);
    if (!appointment.canReschedule(_now())) {
      throw const AppointmentException(AppointmentErrorType.notAllowed);
    }
    if (!_isFree(startAt, appointment.doctor)) {
      throw const AppointmentException(AppointmentErrorType.slotTaken);
    }
    return _replace(
      appointment.copyWith(
        startAt: startAt,
        rescheduleCount: appointment.rescheduleCount + 1,
      ),
    );
  }

  @override
  Future<Uint8List> getTicketPdf(String id) async {
    await _wait();
    final appointment = _find(id);
    if (!appointment.hasTicket) {
      throw const AppointmentException(AppointmentErrorType.notAllowed);
    }
    return buildSampleTicketPdf(appointment);
  }

  Future<void> _wait() async {
    await Future<void>.delayed(latency);
    _expireHolds();
  }

  void _expireHolds() {
    final now = _now();
    var changed = false;
    for (var i = 0; i < _items.length; i++) {
      final item = _items[i];
      if (item.status == AppointmentStatus.awaitingPayment &&
          !item.holdUntil!.isAfter(now)) {
        _items[i] = item.copyWith(
          status: AppointmentStatus.cancelled,
          outcome: CancelOutcome.paymentExpired,
        );
        changed = true;
      }
    }
    if (changed) _changes.add(null);
  }

  Appointment _find(String id) => _items.firstWhere(
    (item) => item.id == id,
    orElse: () =>
        throw const AppointmentException(AppointmentErrorType.notFound),
  );

  Appointment _replace(Appointment appointment) {
    _items[_items.indexWhere((item) => item.id == appointment.id)] =
        appointment;
    _changes.add(null);
    return appointment;
  }

  bool _isFree(DateTime startAt, Doctor? doctor) {
    if (!startAt.isAfter(_now().add(const Duration(hours: 1)))) return false;
    // Cho vài giờ kín chỗ cố định để thấy được giao diện.
    if ((startAt.day + startAt.hour * 2 + startAt.minute ~/ 30) % 5 == 0) {
      return false;
    }
    if (doctor == null) return true;
    return !_items.any(
      (item) =>
          item.canCancel && item.doctor == doctor && item.startAt == startAt,
    );
  }

  static String _codeOf(String id, DateTime startAt) {
    String two(int value) => '$value'.padLeft(2, '0');
    return 'LY-${two(startAt.month)}${two(startAt.day)}-${id.padLeft(3, '0')}';
  }

  /// Lịch mẫu tính theo ngày hiện tại để luôn có đủ các trạng thái.
  static List<Appointment> _seed(DateTime now) {
    DateTime at(int days, int hour, [int minute = 0]) =>
        DateTime(now.year, now.month, now.day + days, hour, minute);

    Appointment item(
      String id,
      DateTime startAt,
      AppointmentStatus status, {
      PatientInfo? patient,
      Clinic clinic = _saiGon,
      CatalogItem department = _traditional,
      Doctor? doctor = _khoa,
      bool paid = true,
      CancelOutcome? outcome,
      CancelReason? reason,
      String? clinicNote,
      bool isRefundable = false,
      String? result,
    }) => Appointment(
      id: id,
      code: _codeOf(id, startAt),
      status: status,
      patient: patient ?? _self,
      hasInsurance: false,
      symptoms: 'Đau vai gáy khoảng một tuần',
      clinic: clinic,
      department: department,
      doctor: doctor,
      startAt: startAt,
      fee: _fee,
      paidAt: paid ? startAt.subtract(const Duration(days: 10)) : null,
      holdUntil: status == AppointmentStatus.awaitingPayment
          ? now.add(AppointmentPolicy.holdDuration)
          : null,
      outcome: outcome,
      cancelReason: reason,
      clinicCancelNote: clinicNote,
      isRefundable: isRefundable,
      resultSummary: result,
    );

    return [
      item(
        '1',
        at(8, 14),
        AppointmentStatus.awaitingPayment,
        patient: _relative,
        clinic: _thuDuc,
        department: _acupuncture,
        doctor: _lam,
        paid: false,
      ),
      item('2', at(5, 9, 30), AppointmentStatus.pendingApproval, doctor: null),
      item(
        '3',
        at(3, 8),
        AppointmentStatus.confirmed,
        department: _joints,
        doctor: _ha,
      ),
      item(
        '4',
        at(-13, 10),
        AppointmentStatus.completed,
        result: 'Căng cơ vùng vai gáy. Tái khám sau 2 tuần nếu còn đau.',
      ),
      item(
        '5',
        at(-50, 15, 30),
        AppointmentStatus.completed,
        patient: _relative,
        clinic: _thuDuc,
        department: _acupuncture,
        doctor: _lam,
      ),
      item(
        '6',
        at(-7, 9),
        AppointmentStatus.cancelled,
        department: _joints,
        doctor: _ha,
        outcome: CancelOutcome.byPatient,
        reason: CancelReason.busy,
        isRefundable: true,
      ),
      item(
        '7',
        at(-24, 16, 30),
        AppointmentStatus.cancelled,
        outcome: CancelOutcome.byClinic,
        clinicNote: 'Bác sĩ có lịch đột xuất, chưa có người khám thay.',
        isRefundable: true,
      ),
    ];
  }
}
