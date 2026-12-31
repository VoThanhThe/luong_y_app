part of 'booking_cubit.dart';

enum BookingStep { information, schedule, review }

class BookingState extends Equatable {
  const BookingState({
    this.catalog,
    this.draft = const BookingDraft(),
    this.step = BookingStep.information,
    this.hasConsent = false,
    this.isBusy = false,
    this.error,
    this.createdId,
  });

  final BookingCatalog? catalog;
  final BookingDraft draft;
  final BookingStep step;
  final bool hasConsent;
  final bool isBusy;
  final AppointmentErrorType? error;

  /// Có giá trị khi đã tạo lịch, chuyển sang thanh toán.
  final String? createdId;

  BookingState copyWith({
    BookingCatalog? catalog,
    BookingDraft? draft,
    BookingStep? step,
    bool? hasConsent,
    bool isBusy = false,
    AppointmentErrorType? error,
    String? createdId,
  }) => BookingState(
    catalog: catalog ?? this.catalog,
    draft: draft ?? this.draft,
    step: step ?? this.step,
    hasConsent: hasConsent ?? this.hasConsent,
    isBusy: isBusy,
    error: error,
    createdId: createdId ?? this.createdId,
  );

  @override
  List<Object?> get props => [
    catalog,
    draft,
    step,
    hasConsent,
    isBusy,
    error,
    createdId,
  ];
}
