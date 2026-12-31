import 'dart:async';

import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/entities/appointment.dart';
import '../../domain/repositories/appointment_repository.dart';

part 'appointment_list_state.dart';

class AppointmentListCubit extends Cubit<AppointmentListState> {
  AppointmentListCubit(this._repository) : super(const AppointmentListState()) {
    _subscription = _repository.changes.listen((_) => load());
  }

  final AppointmentRepository _repository;
  late final StreamSubscription<void> _subscription;

  /// Đang có danh sách thì giữ nguyên trên màn trong lúc tải lại.
  Future<void> load() async {
    if (state.status == LoadStatus.failure) emit(const AppointmentListState());
    try {
      final items = await _repository.getAppointments();
      if (isClosed) return;
      emit(AppointmentListState(status: LoadStatus.ready, items: items));
    } catch (_) {
      if (isClosed || state.status == LoadStatus.ready) return;
      emit(const AppointmentListState(status: LoadStatus.failure));
    }
  }

  @override
  Future<void> close() async {
    await _subscription.cancel();
    return super.close();
  }
}
