import 'package:equatable/equatable.dart';

import 'appointment.dart';
import 'symptom.dart';

/// Dữ liệu để chọn khi đặt lịch.
class BookingCatalog extends Equatable {
  const BookingCatalog({
    required this.profiles,
    required this.clinics,
    required this.departments,
    required this.doctors,
    required this.fee,
    this.symptoms = const [],
  });

  /// Chủ tài khoản đứng đầu, sau đó là người thân.
  final List<PatientInfo> profiles;
  final List<Clinic> clinics;
  final List<CatalogItem> departments;
  final List<Doctor> doctors;
  final int fee;

  /// Rỗng thì ẩn phần kiểm tra triệu chứng.
  final List<Symptom> symptoms;

  List<Doctor> doctorsOf(CatalogItem? department) => [
    for (final doctor in doctors)
      if (doctor.departmentId == department?.id) doctor,
  ];

  @override
  List<Object?> get props => [
    profiles,
    clinics,
    departments,
    doctors,
    fee,
    symptoms,
  ];
}

class TimeSlot extends Equatable {
  const TimeSlot({required this.startAt, required this.isAvailable});

  final DateTime startAt;
  final bool isAvailable;

  @override
  List<Object?> get props => [startAt, isAvailable];
}

/// Thông tin người dùng đang điền qua các bước đặt lịch.
class BookingDraft extends Equatable {
  const BookingDraft({
    this.patient,
    this.hasInsurance,
    this.symptoms = '',
    this.clinic,
    this.department,
    this.doctor,
    this.startAt,
  });

  /// Đặt lại từ lịch cũ: giữ thông tin, chọn giờ mới.
  factory BookingDraft.from(Appointment appointment) => BookingDraft(
    patient: appointment.patient,
    hasInsurance: appointment.hasInsurance,
    symptoms: appointment.symptoms,
    clinic: appointment.clinic,
    department: appointment.department,
    doctor: appointment.doctor,
  );

  final PatientInfo? patient;

  /// `null` khi chưa chọn có hay không.
  final bool? hasInsurance;
  final String symptoms;
  final CatalogItem? clinic;
  final CatalogItem? department;
  final Doctor? doctor;
  final DateTime? startAt;

  /// Đổi nơi khám hoặc bác sĩ thì giờ đã chọn không còn đúng.
  BookingDraft withSchedule({
    required CatalogItem? clinic,
    required CatalogItem? department,
    required Doctor? doctor,
    DateTime? startAt,
  }) => BookingDraft(
    patient: patient,
    hasInsurance: hasInsurance,
    symptoms: symptoms,
    clinic: clinic,
    department: department,
    doctor: doctor,
    startAt: startAt,
  );

  @override
  List<Object?> get props => [
    patient,
    hasInsurance,
    symptoms,
    clinic,
    department,
    doctor,
    startAt,
  ];
}

class PaymentInfo extends Equatable {
  const PaymentInfo({
    required this.bankName,
    required this.accountNumber,
    required this.amount,
    required this.content,
    required this.qrData,
    this.isSample = false,
  });

  final String bankName;
  final String accountNumber;
  final int amount;
  final String content;

  /// Chuỗi để vẽ mã VietQR.
  final String qrData;

  /// Mã mẫu, không dùng để trả tiền được.
  final bool isSample;

  @override
  List<Object?> get props => [
    bankName,
    accountNumber,
    amount,
    content,
    qrData,
    isSample,
  ];
}
