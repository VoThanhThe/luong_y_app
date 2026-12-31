import 'package:flutter/material.dart';
import 'package:qr_flutter/qr_flutter.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_gradients.dart';
import '../../../../core/constants/app_icons.dart';
import '../../../../core/localization/l10n_extension.dart';
import '../../../../shared/widgets/app_text.dart';
import '../../../../shared/widgets/f_core_image.dart';
import '../../domain/entities/appointment.dart';
import 'appointment_formatters.dart';

/// Tờ phiếu khám: cơ sở, giờ khám, người khám, nơi khám, mã QR và con dấu.
///
/// Đổi nội dung thì sửa cả bản PDF ở `data/sample_ticket_pdf.dart`.
class TicketPaper extends StatelessWidget {
  const TicketPaper({super.key, required this.appointment});

  final Appointment appointment;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final item = appointment;
    return PhysicalShape(
      clipper: const _ZigzagClipper(),
      color: AppColors.whiteColor,
      elevation: 3,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 26, 16, 26),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Center(
              child: Container(
                width: 48,
                height: 48,
                padding: const EdgeInsets.all(9),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: AppGradients.primaryGradient,
                  ),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const FCoreImage(AppIcons.icLogo),
              ),
            ),
            const SizedBox(height: 8),
            AppText(
              item.clinic.name,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 12),
            AppText(
              l10n.ticketTitle,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w800,
                letterSpacing: 1,
                color: AppColors.primaryDarkColor,
              ),
            ),
            AppText(
              l10n.ticketSample,
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 13, color: AppColors.grayDarkColor),
            ),
            const _DashedLine(),
            _TimeBox(startAt: item.startAt),
            const SizedBox(height: 14),
            _Heading(l10n.appointmentPatientLabel),
            _InfoRow(l10n.bookingFullName, item.patient.fullName),
            _InfoRow(l10n.gender, genderLabel(l10n, item.patient.gender)),
            _InfoRow(l10n.bookingBirthDate, formatDate(item.patient.birthDate)),
            const _DashedLine(),
            _Heading(l10n.appointmentInformation),
            _InfoRow(l10n.appointmentDepartment, item.department.name),
            _InfoRow(
              l10n.appointmentDoctor,
              item.doctor?.name ?? l10n.appointmentAnyDoctor,
            ),
            _InfoRow(
              l10n.appointmentInsurance,
              item.hasInsurance ? l10n.insuranceYes : l10n.insuranceNo,
            ),
            const _DashedLine(),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                QrImageView(
                  data: item.code,
                  size: 116,
                  padding: EdgeInsets.zero,
                ),
                if (item.isPaid) const _PaidStamp(),
              ],
            ),
            const SizedBox(height: 12),
            AppText(
              item.code,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                letterSpacing: 1.5,
              ),
            ),
            AppText(
              l10n.ticketScanHint,
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 13, color: AppColors.grayDarkColor),
            ),
          ],
        ),
      ),
    );
  }
}

/// Giờ khám là thông tin cần thấy đầu tiên.
class _TimeBox extends StatelessWidget {
  const _TimeBox({required this.startAt});

  final DateTime startAt;

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
    decoration: BoxDecoration(
      color: AppColors.confirmedTintColor,
      borderRadius: BorderRadius.circular(10),
    ),
    child: Column(
      children: [
        AppText(
          formatTime(startAt),
          style: TextStyle(
            fontSize: 28,
            height: 1.2,
            fontWeight: FontWeight.w800,
            color: AppColors.confirmedInkColor,
          ),
        ),
        AppText(
          formatDay(context, startAt),
          style: TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.w600,
            color: AppColors.confirmedInkColor,
          ),
        ),
      ],
    ),
  );
}

class _Heading extends StatelessWidget {
  const _Heading(this.label);

  final String label;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(bottom: 4),
    child: AppText(
      label,
      uppercase: true,
      style: TextStyle(
        fontSize: 13,
        fontWeight: FontWeight.bold,
        color: AppColors.primaryDarkColor,
      ),
    ),
  );
}

class _InfoRow extends StatelessWidget {
  const _InfoRow(this.label, this.value);

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.symmetric(vertical: 4),
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          flex: 2,
          child: AppText(
            label,
            style: TextStyle(fontSize: 14, color: AppColors.grayDarkColor),
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          flex: 3,
          child: AppText(
            value,
            textAlign: TextAlign.end,
            style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
          ),
        ),
      ],
    ),
  );
}

/// Con dấu tròn hai viền, đóng nghiêng.
class _PaidStamp extends StatelessWidget {
  const _PaidStamp();

  @override
  Widget build(BuildContext context) {
    final color = AppColors.cancelledInkColor;
    return Transform.rotate(
      angle: -0.22,
      child: Container(
        width: 104,
        height: 104,
        padding: const EdgeInsets.all(3),
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(color: color, width: 2.5),
        ),
        child: Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(color: color),
          ),
          child: FittedBox(
            fit: BoxFit.scaleDown,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                FCoreImage(AppIcons.icLogo, height: 28, color: color),
                const SizedBox(height: 4),
                SizedBox(
                  width: 76,
                  child: AppText(
                    context.l10n.ticketPaidStamp,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 12,
                      height: 1.2,
                      fontWeight: FontWeight.w900,
                      color: color,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _DashedLine extends StatelessWidget {
  const _DashedLine();

  @override
  Widget build(BuildContext context) => const Padding(
    padding: EdgeInsets.symmetric(vertical: 14),
    child: SizedBox(height: 1, child: CustomPaint(painter: _DashPainter())),
  );
}

class _DashPainter extends CustomPainter {
  const _DashPainter();

  @override
  void paint(Canvas canvas, Size size) {
    const dash = 5.0;
    const gap = 4.0;
    final paint = Paint()..color = AppColors.grayColor;
    for (var x = 0.0; x < size.width; x += dash + gap) {
      final end = (x + dash).clamp(0.0, size.width);
      canvas.drawLine(Offset(x, 0.5), Offset(end, 0.5), paint);
    }
  }

  @override
  bool shouldRepaint(_DashPainter oldDelegate) => false;
}

/// Mép răng cưa trên và dưới, như giấy vừa xé khỏi máy in.
class _ZigzagClipper extends CustomClipper<Path> {
  const _ZigzagClipper();

  @override
  Path getClip(Size size) {
    const depth = 6.0;
    final count = (size.width / 12).round();
    final half = size.width / count / 2;
    final path = Path()..moveTo(0, depth);
    for (var i = 1; i <= count * 2; i++) {
      path.lineTo(half * i, i.isOdd ? 0 : depth);
    }
    for (var i = count * 2; i >= 0; i--) {
      path.lineTo(half * i, i.isOdd ? size.height : size.height - depth);
    }
    return path..close();
  }

  @override
  bool shouldReclip(_ZigzagClipper oldClipper) => false;
}
