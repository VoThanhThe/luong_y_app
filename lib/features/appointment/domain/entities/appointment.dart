import 'package:equatable/equatable.dart';

enum AppointmentStatus {
  /// Đang giữ chỗ, chờ chuyển khoản.
  awaitingPayment,

  /// Đã trả tiền, chờ phòng khám xếp bác sĩ.
  pendingApproval,
  confirmed,
  completed,
  cancelled,
}

/// Vì sao lịch nằm ở trạng thái [AppointmentStatus.cancelled].
enum CancelOutcome { byPatient, byClinic, paymentExpired, noShow }

/// Lý do người dùng chọn khi tự huỷ.
enum CancelReason { busy, wantOtherSchedule, recovered, other }

enum Gender { male, female }

/// Bệnh viện, phòng khám hoặc chuyên khoa.
class CatalogItem extends Equatable {
  const CatalogItem({required this.id, required this.name});

  final String id;
  final String name;

  @override
  List<Object?> get props => [id, name];
}

/// Bệnh viện hoặc phòng khám.
class Clinic extends CatalogItem {
  const Clinic({
    required super.id,
    required super.name,
    required this.region,
    required this.address,
  });

  /// Tỉnh, thành phố; dùng để gom nhóm khi chọn.
  final String region;
  final String address;

  @override
  List<Object?> get props => [...super.props, region, address];
}

class Doctor extends CatalogItem {
  const Doctor({
    required super.id,
    required super.name,
    required this.departmentId,
  });

  final String departmentId;

  @override
  List<Object?> get props => [...super.props, departmentId];
}

class PatientInfo extends Equatable {
  const PatientInfo({
    required this.fullName,
    required this.phone,
    required this.gender,
    required this.birthDate,
  });

  final String fullName;
  final String phone;
  final Gender gender;
  final DateTime birthDate;

  @override
  List<Object?> get props => [fullName, phone, gender, birthDate];
}

/// Quy định đổi, huỷ và giữ chỗ; xem mục 3 của `docs/appointment-rules.md`.
class AppointmentPolicy {
  AppointmentPolicy._();

  static const holdDuration = Duration(minutes: 15);
  static const changeNotice = Duration(hours: 24);
  static const maxReschedules = 1;
}

class Appointment extends Equatable {
  const Appointment({
    required this.id,
    required this.code,
    required this.status,
    required this.patient,
    required this.hasInsurance,
    required this.symptoms,
    required this.clinic,
    required this.department,
    required this.startAt,
    required this.fee,
    this.doctor,
    this.holdUntil,
    this.paidAt,
    this.outcome,
    this.cancelReason,
    this.clinicCancelNote,
    this.isRefundable = false,
    this.rescheduleCount = 0,
    this.resultSummary,
  });

  final String id;

  /// Mã phiếu hiển thị cho người dùng.
  final String code;
  final AppointmentStatus status;
  final PatientInfo patient;

  /// Có khám bằng bảo hiểm y tế hay không.
  final bool hasInsurance;
  final String symptoms;
  final CatalogItem clinic;
  final CatalogItem department;

  /// `null` khi để phòng khám sắp xếp.
  final Doctor? doctor;
  final DateTime startAt;

  /// Phí khám, đơn vị đồng.
  final int fee;
  final DateTime? holdUntil;
  final DateTime? paidAt;
  final CancelOutcome? outcome;

  /// Lý do người dùng chọn khi tự huỷ.
  final CancelReason? cancelReason;

  /// Lý do phòng khám ghi khi từ chối hoặc huỷ, do server trả về.
  final String? clinicCancelNote;

  /// Lịch đã huỷ có được hoàn tiền hay không.
  final bool isRefundable;
  final int rescheduleCount;
  final String? resultSummary;

  bool get isPaid => paidAt != null;

  bool get canCancel =>
      status == AppointmentStatus.awaitingPayment ||
      status == AppointmentStatus.pendingApproval ||
      status == AppointmentStatus.confirmed;

  /// Phiếu khám chỉ có sau khi lịch được xác nhận.
  bool get hasTicket =>
      status == AppointmentStatus.confirmed ||
      status == AppointmentStatus.completed;

  bool _hasNotice(DateTime now) =>
      startAt.difference(now) >= AppointmentPolicy.changeNotice;

  bool canReschedule(DateTime now) =>
      status == AppointmentStatus.confirmed &&
      rescheduleCount < AppointmentPolicy.maxReschedules &&
      _hasNotice(now);

  /// Nếu người dùng huỷ lúc [now] thì có được hoàn tiền không.
  bool refundsOnCancel(DateTime now) => isPaid && _hasNotice(now);

  Appointment copyWith({
    AppointmentStatus? status,
    DateTime? startAt,
    DateTime? paidAt,
    CancelOutcome? outcome,
    CancelReason? cancelReason,
    bool? isRefundable,
    int? rescheduleCount,
  }) => Appointment(
    id: id,
    code: code,
    status: status ?? this.status,
    patient: patient,
    hasInsurance: hasInsurance,
    symptoms: symptoms,
    clinic: clinic,
    department: department,
    doctor: doctor,
    startAt: startAt ?? this.startAt,
    fee: fee,
    holdUntil: holdUntil,
    paidAt: paidAt ?? this.paidAt,
    outcome: outcome ?? this.outcome,
    cancelReason: cancelReason ?? this.cancelReason,
    clinicCancelNote: clinicCancelNote,
    isRefundable: isRefundable ?? this.isRefundable,
    rescheduleCount: rescheduleCount ?? this.rescheduleCount,
    resultSummary: resultSummary,
  );

  @override
  List<Object?> get props => [
    id,
    code,
    status,
    patient,
    hasInsurance,
    symptoms,
    clinic,
    department,
    doctor,
    startAt,
    fee,
    holdUntil,
    paidAt,
    outcome,
    cancelReason,
    clinicCancelNote,
    isRefundable,
    rescheduleCount,
    resultSummary,
  ];
}
