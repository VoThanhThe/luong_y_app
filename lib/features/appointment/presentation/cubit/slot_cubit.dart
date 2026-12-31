import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/entities/appointment.dart';
import '../../domain/entities/booking.dart';
import '../../domain/repositories/appointment_repository.dart';

part 'slot_state.dart';

/// Giờ khám còn trống của một ngày.
class SlotCubit extends Cubit<SlotState> {
  SlotCubit(
    this._repository, {
    required this.clinic,
    required this.department,
    required this.doctor,
    required DateTime day,
  }) : super(SlotState(day: day));

  final AppointmentRepository _repository;
  final CatalogItem clinic;
  final CatalogItem department;
  final Doctor? doctor;

  Future<void> load(DateTime day) async {
    emit(SlotState(day: day));
    try {
      final slots = await _repository.getSlots(
        day: day,
        clinic: clinic,
        department: department,
        doctor: doctor,
      );
      // Người dùng có thể đã chuyển sang ngày khác trong lúc chờ.
      if (isClosed || state.day != day) return;
      emit(SlotState(day: day, slots: slots, isLoading: false));
    } catch (_) {
      if (isClosed || state.day != day) return;
      emit(SlotState(day: day, isLoading: false, hasError: true));
    }
  }
}
