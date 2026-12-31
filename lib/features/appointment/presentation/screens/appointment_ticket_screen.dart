import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/di/injector.dart';
import '../../../../core/localization/l10n_extension.dart';
import '../../../../core/router/app_routes.dart';
import '../../../../core/utils/file_exporter.dart';
import '../../../../shared/widgets/app_button.dart';
import '../../../../shared/widgets/app_text.dart';
import '../../../../shared/widgets/toast.dart';
import '../../domain/entities/appointment.dart';
import '../../domain/repositories/appointment_repository.dart';
import '../widgets/appointment_detail_scope.dart';
import '../widgets/appointment_section.dart';
import '../widgets/booking_progress.dart';
import '../widgets/ticket_paper.dart';
import '../widgets/ticket_printer.dart';

/// Bước 5: phiếu khám đã thanh toán.
class AppointmentTicketScreen extends StatefulWidget {
  const AppointmentTicketScreen({
    super.key,
    required this.id,
    this.isNew = false,
  });

  final String id;

  /// Vừa thanh toán xong: chạy hiệu ứng in phiếu.
  final bool isNew;

  @override
  State<AppointmentTicketScreen> createState() =>
      _AppointmentTicketScreenState();
}

class _AppointmentTicketScreenState extends State<AppointmentTicketScreen> {
  /// Phiếu ra hết khỏi máy in thì mới cho tải.
  late bool _isPrinted = !widget.isNew;

  @override
  Widget build(BuildContext context) => AppointmentDetailScope(
    id: widget.id,
    title: context.l10n.appointmentTicket,
    builder: (context, state, appointment) {
      final l10n = context.l10n;
      return Column(
        children: [
          const BookingProgress(current: 4),
          Expanded(
            // Không dùng ListView để cuộn khỏi màn hình rồi quay lại không in lại.
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  AppText(
                    appointment.hasTicket
                        ? l10n.ticketConfirmed
                        : l10n.ticketPending,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: appointment.hasTicket
                          ? AppColors.completedInkColor
                          : AppColors.pendingInkColor,
                    ),
                  ),
                  const SizedBox(height: 4),
                  AppText(
                    appointment.hasTicket
                        ? l10n.appointmentNoteConfirmed
                        : l10n.ticketPendingHint,
                    size: 14,
                    textAlign: TextAlign.center,
                  ),
                  if (appointment.hasTicket) ...[
                    const SizedBox(height: 14),
                    if (widget.isNew)
                      TicketPrinter(
                        onPrinted: () => setState(() => _isPrinted = true),
                        child: TicketPaper(appointment: appointment),
                      )
                    else
                      TicketPaper(appointment: appointment),
                  ],
                ],
              ),
            ),
          ),
          AppointmentBottomBar(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (appointment.hasTicket)
                  _Reveal(
                    isVisible: _isPrinted,
                    animatesIn: widget.isNew,
                    child: Padding(
                      padding: const EdgeInsets.only(bottom: 10),
                      child: _ShareButton(appointment: appointment),
                    ),
                  ),
                AppButton(
                  label: l10n.ticketBackToList,
                  width: double.infinity,
                  onPressed: () => context.go(AppRoutes.appointments),
                ),
              ],
            ),
          ),
        ],
      );
    },
  );
}

/// Mở chỗ rồi cho [child] trượt lên, nảy nhẹ và hiện dần.
class _Reveal extends StatelessWidget {
  const _Reveal({
    required this.isVisible,
    required this.animatesIn,
    required this.child,
  });

  final bool isVisible;

  /// `false` thì hiện luôn, không chạy hiệu ứng.
  final bool animatesIn;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final isStill = !animatesIn || MediaQuery.disableAnimationsOf(context);
    if (isStill) return isVisible ? child : const SizedBox.shrink();
    return AnimatedSize(
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeOutCubic,
      alignment: Alignment.topCenter,
      child: !isVisible
          ? const SizedBox(width: double.infinity)
          : TweenAnimationBuilder(
              tween: Tween(begin: 0.0, end: 1.0),
              duration: const Duration(milliseconds: 500),
              child: child,
              builder: (_, value, child) => Opacity(
                opacity: value,
                child: Transform.translate(
                  offset: Offset(
                    0,
                    32 * (1 - Curves.easeOutBack.transform(value)),
                  ),
                  child: child,
                ),
              ),
            ),
    );
  }
}

class _ShareButton extends StatefulWidget {
  const _ShareButton({required this.appointment});

  final Appointment appointment;

  @override
  State<_ShareButton> createState() => _ShareButtonState();
}

class _ShareButtonState extends State<_ShareButton> {
  bool _isLoading = false;

  Future<void> _share() async {
    setState(() => _isLoading = true);
    var isShared = true;
    try {
      final bytes = await sl<AppointmentRepository>().getTicketPdf(
        widget.appointment.id,
      );
      await sl<FileExporter>().sharePdf(
        bytes,
        fileName: '${widget.appointment.code}.pdf',
      );
    } catch (_) {
      isShared = false;
    }
    if (!mounted) return;
    setState(() => _isLoading = false);
    if (!isShared) {
      Toast.show.error(context, context.l10n.ticketShareFailed);
    }
  }

  @override
  Widget build(BuildContext context) => AppButton.outlined(
    label: context.l10n.ticketShare,
    width: double.infinity,
    isLoading: _isLoading,
    onPressed: _share,
  );
}
