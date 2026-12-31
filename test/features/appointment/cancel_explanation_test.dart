import 'package:flutter_test/flutter_test.dart';
import 'package:luong_y_app/core/localization/l10n/app_localizations_vi.dart';
import 'package:luong_y_app/features/appointment/domain/entities/appointment.dart';
import 'package:luong_y_app/features/appointment/presentation/widgets/appointment_formatters.dart';

void main() {
  final l10n = AppLocalizationsVi();

  String? explain({
    AppointmentStatus status = AppointmentStatus.cancelled,
    CancelOutcome? outcome,
    CancelReason? reason,
    String? note,
  }) => Appointment(
    id: '1',
    code: 'LY-1',
    status: status,
    patient: PatientInfo(
      fullName: 'A',
      phone: '0900000000',
      gender: Gender.male,
      birthDate: DateTime(1990),
    ),
    hasInsurance: false,
    symptoms: '',
    clinic: const CatalogItem(id: 'c', name: 'C'),
    department: const CatalogItem(id: 'k', name: 'K'),
    startAt: DateTime(2030),
    fee: 0,
    outcome: outcome,
    cancelReason: reason,
    clinicCancelNote: note,
  ).cancelExplanation(l10n);

  test('mỗi kiểu huỷ có đúng lý do', () {
    expect(
      explain(outcome: CancelOutcome.byPatient, reason: CancelReason.recovered),
      l10n.cancelReasonRecovered,
    );
    expect(
      explain(outcome: CancelOutcome.byClinic, note: 'Bác sĩ nghỉ'),
      'Bác sĩ nghỉ',
    );
    expect(
      explain(outcome: CancelOutcome.paymentExpired),
      l10n.cancelExplainExpiry,
    );
    expect(explain(outcome: CancelOutcome.noShow), l10n.cancelExplainNoShow);
  });

  test('thiếu lý do thì báo chưa có thông tin, không để trống', () {
    expect(explain(), l10n.cancelExplainUnknown);
    for (final note in [null, '  ']) {
      expect(
        explain(outcome: CancelOutcome.byClinic, note: note),
        l10n.cancelExplainUnknown,
      );
    }
  });

  test('lịch chưa huỷ thì không có lý do', () {
    expect(explain(status: AppointmentStatus.confirmed), isNull);
  });
}
