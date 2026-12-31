import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/repositories/appointment_repository.dart';

/// Số lịch hẹn còn hiệu lực của người dùng theo từng ngày (giờ đã bỏ).
class BookedDaysCubit extends Cubit<Map<DateTime, int>> {
  BookedDaysCubit(this._repository) : super(const {});

  final AppointmentRepository _repository;

  /// Chỉ để gợi ý trên lịch, nên lỗi thì bỏ qua và không hiện số.
  Future<void> load() async {
    try {
      final counts = <DateTime, int>{};
      for (final item in await _repository.getAppointments()) {
        if (!item.canCancel) continue;
        final at = item.startAt;
        final day = DateTime(at.year, at.month, at.day);
        counts[day] = (counts[day] ?? 0) + 1;
      }
      if (!isClosed) emit(Map.unmodifiable(counts));
    } catch (_) {}
  }
}
