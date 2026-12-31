import 'package:flutter/services.dart';
import 'package:intl/intl.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_icons.dart';
import '../domain/entities/appointment.dart';

/// Phiếu khám mẫu tạo ở máy, cùng nội dung với `TicketPaper`. Phiếu thật do
/// server tạo và đóng dấu.
Future<Uint8List> buildSampleTicketPdf(Appointment appointment) async {
  final font = pw.Font.ttf(await rootBundle.load('assets/fonts/NotoSans.ttf'));
  final logo = pw.MemoryImage(
    (await rootBundle.load(AppIcons.icLogo)).buffer.asUint8List(),
  );
  // Font mặc định của PDF không có tiếng Việt nên chữ đậm cũng dùng NotoSans.
  final document = pw.Document(
    theme: pw.ThemeData.withFont(base: font, bold: font),
  );
  PdfColor colorOf(Color color) => PdfColor.fromInt(color.toARGB32());
  final brand = colorOf(AppColors.primaryColor);
  final brandDark = colorOf(AppColors.primaryDarkColor);
  final muted = colorOf(AppColors.grayDarkColor);
  final timeInk = colorOf(AppColors.confirmedInkColor);
  final stamp = colorOf(AppColors.cancelledInkColor);

  pw.Widget heading(String label) => pw.Padding(
    padding: const pw.EdgeInsets.only(bottom: 3),
    child: pw.Text(label, style: pw.TextStyle(fontSize: 11, color: brandDark)),
  );

  pw.Widget row(String label, String value) => pw.Padding(
    padding: const pw.EdgeInsets.symmetric(vertical: 3),
    child: pw.Row(
      crossAxisAlignment: pw.CrossAxisAlignment.start,
      children: [
        pw.SizedBox(
          width: 110,
          child: pw.Text(label, style: pw.TextStyle(color: muted)),
        ),
        pw.Expanded(child: pw.Text(value, textAlign: pw.TextAlign.right)),
      ],
    ),
  );

  pw.Widget line() => pw.Divider(
    height: 22,
    thickness: 0.8,
    color: colorOf(AppColors.grayColor),
    borderStyle: pw.BorderStyle.dashed,
  );

  document.addPage(
    pw.Page(
      pageFormat: PdfPageFormat.a5,
      margin: const pw.EdgeInsets.all(32),
      build: (_) => pw.Column(
        crossAxisAlignment: pw.CrossAxisAlignment.stretch,
        children: [
          pw.Center(
            child: pw.Container(
              width: 40,
              height: 40,
              padding: const pw.EdgeInsets.all(7),
              decoration: pw.BoxDecoration(
                color: brand,
                borderRadius: pw.BorderRadius.circular(10),
              ),
              child: pw.Image(logo),
            ),
          ),
          pw.SizedBox(height: 6),
          pw.Text(appointment.clinic.name, textAlign: pw.TextAlign.center),
          pw.SizedBox(height: 8),
          pw.Text(
            'PHIẾU KHÁM BỆNH',
            textAlign: pw.TextAlign.center,
            style: pw.TextStyle(fontSize: 20, color: brandDark),
          ),
          pw.Text(
            'Bản mẫu, không có giá trị sử dụng',
            textAlign: pw.TextAlign.center,
            style: pw.TextStyle(fontSize: 10, color: muted),
          ),
          line(),
          pw.Container(
            padding: const pw.EdgeInsets.symmetric(vertical: 6),
            decoration: pw.BoxDecoration(
              color: colorOf(AppColors.confirmedTintColor),
              borderRadius: pw.BorderRadius.circular(8),
            ),
            child: pw.Column(
              children: [
                pw.Text(
                  DateFormat('HH:mm').format(appointment.startAt),
                  style: pw.TextStyle(fontSize: 24, color: timeInk),
                ),
                pw.Text(
                  DateFormat('dd/MM/yyyy').format(appointment.startAt),
                  style: pw.TextStyle(color: timeInk),
                ),
              ],
            ),
          ),
          pw.SizedBox(height: 12),
          heading('NGƯỜI KHÁM'),
          row('Họ và tên', appointment.patient.fullName),
          row(
            'Giới tính',
            appointment.patient.gender == Gender.male ? 'Nam' : 'Nữ',
          ),
          row(
            'Ngày sinh',
            DateFormat('dd/MM/yyyy').format(appointment.patient.birthDate),
          ),
          line(),
          heading('THÔNG TIN KHÁM'),
          row('Chuyên khoa', appointment.department.name),
          row(
            'Bác sĩ',
            appointment.doctor?.name ?? 'Phòng khám sắp xếp bác sĩ',
          ),
          row('Bảo hiểm y tế', appointment.hasInsurance ? 'Có' : 'Không'),
          line(),
          pw.Row(
            mainAxisAlignment: pw.MainAxisAlignment.spaceEvenly,
            children: [
              pw.Column(
                children: [
                  pw.BarcodeWidget(
                    barcode: pw.Barcode.qrCode(),
                    data: appointment.code,
                    drawText: false,
                    width: 84,
                    height: 84,
                  ),
                  pw.SizedBox(height: 4),
                  pw.Text(appointment.code),
                ],
              ),
              if (appointment.isPaid)
                pw.Transform.rotate(
                  angle: 0.22,
                  child: pw.Container(
                    width: 84,
                    height: 84,
                    alignment: pw.Alignment.center,
                    decoration: pw.BoxDecoration(
                      shape: pw.BoxShape.circle,
                      border: pw.Border.all(color: stamp, width: 2),
                    ),
                    child: pw.Text(
                      'ĐÃ\nTHANH TOÁN',
                      textAlign: pw.TextAlign.center,
                      style: pw.TextStyle(fontSize: 11, color: stamp),
                    ),
                  ),
                ),
            ],
          ),
        ],
      ),
    ),
  );
  return document.save();
}
