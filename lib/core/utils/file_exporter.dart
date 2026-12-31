import 'dart:typed_data';

import 'package:gal/gal.dart';
import 'package:printing/printing.dart';

/// Đưa file ra khỏi app: lưu ảnh vào thư viện, mở bảng chia sẻ PDF.
class FileExporter {
  const FileExporter();

  /// Trả về `false` khi không lưu được, ví dụ bị từ chối quyền.
  Future<bool> saveImage(Uint8List bytes, {required String name}) async {
    try {
      if (!await Gal.hasPermission() && !await Gal.requestPermission()) return false;
      await Gal.putImageBytes(bytes, name: name);
      return true;
    } on GalException {
      return false;
    }
  }

  Future<void> sharePdf(Uint8List bytes, {required String fileName}) =>
      Printing.sharePdf(bytes: bytes, filename: fileName);
}
