import 'dart:async';
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import 'package:permission_handler/permission_handler.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/localization/l10n_extension.dart';
import '../../../../shared/widgets/app_button.dart';
import '../../../../shared/widgets/app_text.dart';
import '../../../../shared/widgets/toast.dart';
import '../widgets/scan_control_panel.dart';
import '../widgets/scan_frame_overlay.dart';

/// Quét mã QR/mã vạch bằng camera hoặc từ ảnh trong thư viện.
/// Hiện chỉ báo kết quả bằng toast.
class BarcodeScanScreen extends StatefulWidget {
  const BarcodeScanScreen({super.key});

  @override
  State<BarcodeScanScreen> createState() => _BarcodeScanScreenState();
}

class _BarcodeScanScreenState extends State<BarcodeScanScreen>
    with WidgetsBindingObserver {
  static const _minZoom = 1.0;
  static const _maxZoom = 10.0;

  /// Mã phải rời khung hình chừng này thì mới được báo lại.
  static const _sameCodeCooldown = Duration(seconds: 2);

  final _controller = MobileScannerController();

  double _zoom = _minZoom;
  double _zoomAtPinchStart = _minZoom;
  Timer? _zoomThrottle;

  String? _lastCode;
  Timer? _cooldown;

  bool _isPickingImage = false;
  bool _isWaitingForSettings = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _controller.addListener(_onCameraChanged);
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _zoomThrottle?.cancel();
    _cooldown?.cancel();
    _controller.removeListener(_onCameraChanged);
    _controller.dispose();
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    switch (state) {
      case AppLifecycleState.resumed:
        // Bị từ chối quyền thì không tự mở lại, tránh hỏi quyền liên tục;
        // trừ khi người dùng vừa đi bật quyền trong Cài đặt về.
        if (_controller.value.hasCameraPermission || _isWaitingForSettings) {
          _isWaitingForSettings = false;
          _startCamera();
        }
      case AppLifecycleState.inactive:
        _controller.stop();
      case AppLifecycleState.paused:
      case AppLifecycleState.hidden:
      case AppLifecycleState.detached:
        break;
    }
  }

  /// Không dùng ValueListenableBuilder: MobileScanner mở camera ngay trong
  /// initState nên controller có thể báo đổi trạng thái giữa lúc đang build.
  void _onCameraChanged() {
    final scheduler = SchedulerBinding.instance;
    if (scheduler.schedulerPhase == SchedulerPhase.persistentCallbacks) {
      scheduler.addPostFrameCallback((_) {
        if (mounted) setState(() {});
      });
    } else if (mounted) {
      setState(() {});
    }
  }

  Future<void> _startCamera() async {
    final camera = _controller.value;
    if (camera.isStarting || camera.isRunning) return;
    _resetZoom();
    // Giữ nguyên camera trước/sau đang dùng.
    await _controller.start(
      cameraDirection: camera.cameraDirection == CameraFacing.unknown
          ? null
          : camera.cameraDirection,
    );
  }

  Future<void> _switchCamera() async {
    if (!_controller.value.isRunning) return;
    _resetZoom();
    await _controller.switchCamera();
  }

  /// Camera khởi động lại luôn ở mức 1x nên thanh trượt cũng phải về 1x.
  void _resetZoom() {
    _zoomThrottle?.cancel();
    _zoomThrottle = null;
    setState(() => _zoom = _minZoom);
  }

  void _setZoom(double value) {
    setState(() => _zoom = value.clamp(_minZoom, _maxZoom));
    // Gộp các thay đổi liên tiếp, tránh gọi xuống camera quá dày.
    _zoomThrottle ??= Timer(const Duration(milliseconds: 50), () {
      _zoomThrottle = null;
      if (!_controller.value.isRunning) return;
      _controller.setZoomScale((_zoom - _minZoom) / (_maxZoom - _minZoom));
    });
  }

  void _onDetect(BarcodeCapture capture) {
    if (!mounted || _isPickingImage) return;
    final code = _firstCode(capture);
    if (code == null) return;

    // Camera báo liên tục khi mã còn trong khung: chỉ báo lần đầu.
    if (_lastCode != null) {
      if (code == _lastCode) _startCooldown();
      return;
    }
    _lastCode = code;
    _startCooldown();
    _showResult(code);
  }

  void _startCooldown() {
    _cooldown?.cancel();
    _cooldown = Timer(_sameCodeCooldown, () => _lastCode = null);
  }

  String? _firstCode(BarcodeCapture? capture) {
    for (final barcode in capture?.barcodes ?? const <Barcode>[]) {
      final value = barcode.rawValue;
      if (value != null && value.isNotEmpty) return value;
    }
    return null;
  }

  void _showResult(String code) {
    HapticFeedback.mediumImpact();
    Toast.show.success(context, code, title: context.l10n.scanSuccess);
  }

  Future<void> _scanFromGallery() async {
    if (_isPickingImage) return;
    setState(() => _isPickingImage = true);
    try {
      final image = await ImagePicker().pickImage(source: ImageSource.gallery);
      if (!mounted) return;
      if (image == null) {
        Toast.show.info(context, context.l10n.scanImageCanceled);
        return;
      }

      final code = _firstCode(await _controller.analyzeImage(image.path));
      if (!mounted) return;
      if (code == null) {
        Toast.show.warning(context, context.l10n.scanNoCodeInImage);
      } else {
        _showResult(code);
      }
    } on Exception {
      if (mounted) Toast.show.error(context, context.l10n.scanImageFailed);
    } finally {
      if (mounted) setState(() => _isPickingImage = false);
    }
  }

  Future<void> _openSettings() async {
    _isWaitingForSettings = true;
    await openAppSettings();
  }

  @override
  Widget build(BuildContext context) {
    final camera = _controller.value;
    return Scaffold(
      backgroundColor: AppColors.blackColor,
      body: AnnotatedRegion<SystemUiOverlayStyle>(
        value: SystemUiOverlayStyle.light,
        child: Stack(
          fit: StackFit.expand,
          children: [
            GestureDetector(
              behavior: HitTestBehavior.opaque,
              onScaleStart: (_) => _zoomAtPinchStart = _zoom,
              onScaleUpdate: (details) {
                if (details.pointerCount < 2) return;
                _setZoom(_zoomAtPinchStart * details.scale);
              },
              child: MobileScanner(
                controller: _controller,
                onDetect: _onDetect,
                errorBuilder: (_, _) => ColoredBox(color: AppColors.blackColor),
              ),
            ),
            if (camera.error == null)
              IgnorePointer(
                child: ScanFrameOverlay(hint: context.l10n.scanHint),
              )
            else
              _buildCameraError(camera.error!),
            Align(alignment: Alignment.topCenter, child: _buildTopBar()),
            Align(
              alignment: Alignment.bottomCenter,
              child: ScanControlPanel(
                zoom: _zoom,
                minZoom: _minZoom,
                maxZoom: _maxZoom,
                onZoomChanged: camera.isRunning ? _setZoom : null,
                isFlashOn: camera.torchState == TorchState.on,
                onFlashTap:
                    camera.isRunning &&
                        camera.torchState != TorchState.unavailable
                    ? _controller.toggleTorch
                    : null,
                onSwitchCameraTap: camera.isRunning ? _switchCamera : null,
                onGalleryTap: _isPickingImage ? null : _scanFromGallery,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTopBar() {
    return SafeArea(
      bottom: false,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        child: Row(
          children: [
            IconButton(
              onPressed: () => context.pop(),
              icon: const Icon(Icons.arrow_back),
              iconSize: 28,
              color: AppColors.whiteColor,
              style: IconButton.styleFrom(
                backgroundColor: AppColors.blackColor.withValues(alpha: 0.35),
              ),
            ),
            Expanded(
              child: AppText(
                context.l10n.scanTitle,
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: AppColors.whiteColor,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            // Cân với nút quay lại để tiêu đề nằm đúng giữa.
            const SizedBox(width: 48),
          ],
        ),
      ),
    );
  }

  Widget _buildCameraError(MobileScannerException error) {
    final l10n = context.l10n;
    final isDenied = error.errorCode == MobileScannerErrorCode.permissionDenied;
    return Center(
      child: SizedBox(
        width: min(320, MediaQuery.sizeOf(context).width - 48),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.no_photography_outlined,
              size: 56,
              color: AppColors.whiteColor,
            ),
            const SizedBox(height: 16),
            AppText(
              isDenied ? l10n.scanCameraDenied : l10n.scanCameraError,
              textAlign: TextAlign.center,
              style: TextStyle(color: AppColors.whiteColor, fontSize: 16),
            ),
            const SizedBox(height: 20),
            AppButton(
              label: isDenied ? l10n.openSettings : l10n.retry,
              onPressed: isDenied ? _openSettings : _startCamera,
            ),
          ],
        ),
      ),
    );
  }
}
