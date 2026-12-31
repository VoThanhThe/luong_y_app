part of 'appointment_list_cubit.dart';

enum AppointmentTab {
  pending([
    AppointmentStatus.awaitingPayment,
    AppointmentStatus.pendingApproval,
  ]),
  confirmed([AppointmentStatus.confirmed]),
  completed([AppointmentStatus.completed]),
  cancelled([AppointmentStatus.cancelled]);

  const AppointmentTab(this.statuses);

  final List<AppointmentStatus> statuses;

  /// Lịch còn phải theo dõi: có đếm số lượng, giờ gần nhất lên trước.
  bool get isUpcoming => this == pending || this == confirmed;
}

enum LoadStatus { loading, ready, failure }

class AppointmentListState extends Equatable {
  const AppointmentListState({
    this.status = LoadStatus.loading,
    this.items = const [],
  });

  final LoadStatus status;
  final List<Appointment> items;

  List<Appointment> of(AppointmentTab tab) {
    final result = [
      for (final item in items)
        if (tab.statuses.contains(item.status)) item,
    ];
    result.sort(
      (a, b) => tab.isUpcoming
          ? a.startAt.compareTo(b.startAt)
          : b.startAt.compareTo(a.startAt),
    );
    return result;
  }

  @override
  List<Object?> get props => [status, items];
}
