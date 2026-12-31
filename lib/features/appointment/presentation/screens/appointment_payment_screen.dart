import 'dart:async';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:qr_flutter/qr_flutter.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/di/injector.dart';
import '../../../../core/localization/l10n_extension.dart';
import '../../../../core/router/app_routes.dart';
import '../../../../core/utils/file_exporter.dart';
import '../../../../shared/widgets/app_button.dart';
import '../../../../shared/widgets/app_loading.dart';
import '../../../../shared/widgets/app_text.dart';
import '../../../../shared/widgets/toast.dart';
import '../../domain/entities/appointment.dart';
import '../../domain/entities/booking.dart';
import '../cubit/appointment_detail_cubit.dart';
import '../widgets/appointment_detail_scope.dart';
import '../widgets/appointment_formatters.dart';
import '../widgets/appointment_section.dart';
import '../widgets/booking_progress.dart';

/// Bước 4: chuyển khoản bằng VietQR trong thời gian giữ chỗ.
class AppointmentPaymentScreen extends StatelessWidget {
  const AppointmentPaymentScreen({super.key, required this.id});

  final String id;

  @override
  Widget build(BuildContext context) => AppointmentDetailScope(
    id: id,
    title: context.l10n.appointmentPay,
    onChanged: _leaveWhenDone,
    builder: (context, state, appointment) {
      final payment = state.payment;
      if (payment == null) return const Center(child: AppLoading());
      return Column(
        children: [
          const BookingProgress(current: 3),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: [
                _HoldCountdown(
                  until: appointment.holdUntil!,
                  onExpired: context.read<AppointmentDetailCubit>().load,
                ),
                const SizedBox(height: 12),
                _QrSection(payment: payment),
                const SizedBox(height: 12),
                AppointmentSection(child: _TransferInfo(payment: payment)),
                const SizedBox(height: 12),
                AppText(context.l10n.paymentHint, size: 14),
              ],
            ),
          ),
          AppointmentBottomBar(
            child: AppButton(
              label: context.l10n.paymentCheck,
              width: double.infinity,
              isLoading: state.isBusy,
              onPressed: context.read<AppointmentDetailCubit>().checkPayment,
            ),
          ),
        ],
      );
    },
  );

  void _leaveWhenDone(BuildContext context, Appointment appointment) {
    if (appointment.isPaid) {
      context.pushReplacement(AppRoutes.appointmentTicket(id), extra: true);
    } else if (appointment.status == AppointmentStatus.cancelled) {
      Toast.show.error(context, context.l10n.paymentExpired);
      context.pop();
    }
  }
}

class _HoldCountdown extends StatefulWidget {
  const _HoldCountdown({required this.until, required this.onExpired});

  final DateTime until;
  final VoidCallback onExpired;

  @override
  State<_HoldCountdown> createState() => _HoldCountdownState();
}

class _HoldCountdownState extends State<_HoldCountdown> {
  late final Timer _timer;

  Duration get _left {
    final left = widget.until.difference(DateTime.now());
    return left.isNegative ? Duration.zero : left;
  }

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      setState(() {});
      if (_left == Duration.zero) {
        timer.cancel();
        widget.onExpired();
      }
    });
  }

  @override
  void dispose() {
    _timer.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    String two(int value) => '$value'.padLeft(2, '0');
    final left = _left;
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.pendingTintColor,
        borderRadius: BorderRadius.circular(10),
      ),
      child: AppText(
        context.l10n.paymentHoldLeft(
          '${two(left.inMinutes)}:${two(left.inSeconds % 60)}',
        ),
        textAlign: TextAlign.center,
        style: TextStyle(
          fontSize: 15,
          fontWeight: FontWeight.bold,
          color: AppColors.pendingInkColor,
        ),
      ),
    );
  }
}

class _QrSection extends StatefulWidget {
  const _QrSection({required this.payment});

  final PaymentInfo payment;

  @override
  State<_QrSection> createState() => _QrSectionState();
}

class _QrSectionState extends State<_QrSection> {
  final _qrKey = GlobalKey();
  bool _isSaving = false;

  Future<void> _save() async {
    setState(() => _isSaving = true);
    var isSaved = false;
    try {
      final boundary =
          _qrKey.currentContext!.findRenderObject()! as RenderRepaintBoundary;
      final image = await boundary.toImage(pixelRatio: 3);
      final data = await image.toByteData(format: ui.ImageByteFormat.png);
      image.dispose();
      isSaved = await sl<FileExporter>().saveImage(
        data!.buffer.asUint8List(),
        name: widget.payment.content,
      );
    } catch (_) {
      isSaved = false;
    }
    if (!mounted) return;
    setState(() => _isSaving = false);
    final l10n = context.l10n;
    if (isSaved) {
      Toast.show.success(context, l10n.paymentQrSaved);
    } else {
      Toast.show.error(context, l10n.paymentQrSaveFailed);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final payment = widget.payment;
    return AppointmentSection(
      child: Column(
        children: [
          RepaintBoundary(
            key: _qrKey,
            child: ColoredBox(
              color: AppColors.whiteColor,
              child: Column(
                children: [
                  AppText(l10n.paymentScan, size: 14),
                  AppText(
                    formatMoney(payment.amount),
                    style: const TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  QrImageView(data: payment.qrData, size: 290),
                  if (payment.isSample)
                    AppText(
                      l10n.paymentSampleQr,
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                        color: AppColors.cancelledInkColor,
                      ),
                    ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 12),
          AppButton.outlined(
            label: l10n.paymentSaveQr,
            width: double.infinity,
            isLoading: _isSaving,
            onPressed: _save,
          ),
        ],
      ),
    );
  }
}

class _TransferInfo extends StatelessWidget {
  const _TransferInfo({required this.payment});

  final PaymentInfo payment;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Column(
      children: [
        _row(context, l10n.paymentBank, payment.bankName),
        _row(
          context,
          l10n.paymentAccount,
          payment.accountNumber,
          canCopy: true,
        ),
        _row(context, l10n.paymentContent, payment.content, canCopy: true),
      ],
    );
  }

  Widget _row(
    BuildContext context,
    String label,
    String value, {
    bool canCopy = false,
  }) => ConstrainedBox(
    constraints: const BoxConstraints(minHeight: 44),
    child: Row(
      children: [
        SizedBox(width: 104, child: AppText(label, size: 14)),
        Expanded(
          child: AppText(
            value,
            style: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
          ),
        ),
        if (canCopy)
          AppButton.text(
            label: context.l10n.paymentCopy,
            color: AppColors.primaryDarkColor,
            onPressed: () async {
              await Clipboard.setData(ClipboardData(text: value));
              if (!context.mounted) return;
              Toast.show.success(context, context.l10n.paymentCopied);
            },
          ),
      ],
    ),
  );
}
