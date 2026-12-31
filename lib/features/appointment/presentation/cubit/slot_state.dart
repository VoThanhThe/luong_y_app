part of 'slot_cubit.dart';

class SlotState extends Equatable {
  const SlotState({
    required this.day,
    this.slots = const [],
    this.isLoading = true,
    this.hasError = false,
  });

  final DateTime day;
  final List<TimeSlot> slots;
  final bool isLoading;
  final bool hasError;

  @override
  List<Object?> get props => [day, slots, isLoading, hasError];
}
