import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/entities/appointment.dart';
import '../../domain/entities/booking.dart';
import '../../domain/repositories/appointment_repository.dart';

part 'booking_state.dart';

/// Giữ dữ liệu của bước 1 đến 3, tới khi tạo được lịch để thanh toán.
class BookingCubit extends Cubit<BookingState> {
  BookingCubit(this._repository, {BookingDraft? initialDraft})
    : _initialDraft = initialDraft,
      super(const BookingState());

  final AppointmentRepository _repository;
  final BookingDraft? _initialDraft;

  Future<void> load() async {
    emit(state.copyWith(isBusy: true));
    try {
      final catalog = await _repository.getCatalog();
      if (isClosed) return;
      emit(
        state.copyWith(
          catalog: catalog,
          draft:
              _initialDraft ??
              BookingDraft(
                patient: catalog.profiles.first,
                clinic: catalog.clinics.first,
              ),
        ),
      );
    } catch (error) {
      if (isClosed) return;
      emit(state.copyWith(error: AppointmentErrorType.of(error)));
    }
  }

  void submitInformation({
    required PatientInfo patient,
    required bool hasInsurance,
    required String symptoms,
    required CatalogItem clinic,
  }) {
    final old = state.draft;
    emit(
      state.copyWith(
        step: BookingStep.schedule,
        draft: BookingDraft(
          patient: patient,
          hasInsurance: hasInsurance,
          symptoms: symptoms,
          clinic: clinic,
          department: old.department,
          doctor: old.doctor,
          startAt: clinic == old.clinic ? old.startAt : null,
        ),
      ),
    );
  }

  void selectDepartment(CatalogItem department) => _schedule(
    department: department,
    doctor: department == state.draft.department ? state.draft.doctor : null,
  );

  void selectDoctor(Doctor? doctor) =>
      _schedule(department: state.draft.department, doctor: doctor);

  void selectTime(DateTime? startAt) => _schedule(
    department: state.draft.department,
    doctor: state.draft.doctor,
    startAt: startAt,
  );

  void _schedule({
    required CatalogItem? department,
    required Doctor? doctor,
    DateTime? startAt,
  }) => emit(
    state.copyWith(
      draft: state.draft.withSchedule(
        clinic: state.draft.clinic,
        department: department,
        doctor: doctor,
        startAt: startAt,
      ),
    ),
  );

  void goTo(BookingStep step) => emit(state.copyWith(step: step));

  void setConsent(bool value) => emit(state.copyWith(hasConsent: value));

  Future<void> submit() async {
    if (state.isBusy || !state.hasConsent || state.draft.startAt == null) {
      return;
    }
    emit(state.copyWith(isBusy: true));
    try {
      final appointment = await _repository.createAppointment(state.draft);
      if (!isClosed) emit(state.copyWith(createdId: appointment.id));
    } catch (error) {
      if (isClosed) return;
      final type = AppointmentErrorType.of(error);
      if (type == AppointmentErrorType.slotTaken) {
        selectTime(null);
        emit(state.copyWith(step: BookingStep.schedule, error: type));
      } else {
        emit(state.copyWith(error: type));
      }
    }
  }
}
