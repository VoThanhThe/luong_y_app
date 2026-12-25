import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:mobile_scanner/mobile_scanner.dart';

/// Camera giả: ghi lại lệnh gọi xuống và cho test tự phát mã.
class FakeScanner extends MobileScannerPlatform {
  final barcodes = StreamController<BarcodeCapture?>.broadcast();
  final torch = StreamController<TorchState>.broadcast();
  final starts = <CameraFacing>[];
  final zooms = <double>[];
  int stops = 0;
  MobileScannerErrorCode? startError;
  Future<BarcodeCapture?> Function(String path)? onAnalyze;

  @override
  Stream<BarcodeCapture?> get barcodesStream => barcodes.stream;
  @override
  Stream<TorchState> get torchStateStream => torch.stream;
  @override
  Stream<double> get zoomScaleStateStream => const Stream.empty();
  @override
  Widget buildCameraView() => const SizedBox.expand();

  @override
  Future<MobileScannerViewAttributes> start(StartOptions options) async {
    final error = startError;
    if (error != null) throw MobileScannerException(errorCode: error);
    starts.add(options.cameraDirection);
    return MobileScannerViewAttributes(
      cameraDirection: options.cameraDirection,
      currentTorchMode: TorchState.off,
      size: const Size(1080, 1920),
      numberOfCameras: 2,
    );
  }

  @override
  Future<void> stop() async => stops++;
  @override
  Future<void> dispose() async {}
  @override
  Future<void> toggleTorch() async => torch.add(TorchState.on);
  @override
  Future<void> setZoomScale(double zoomScale) async => zooms.add(zoomScale);
  @override
  Future<BarcodeCapture?> analyzeImage(
    String path, {
    List<BarcodeFormat> formats = const [],
  }) => onAnalyze!(path);
}
