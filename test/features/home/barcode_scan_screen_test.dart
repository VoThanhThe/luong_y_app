import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:luong_y_app/features/home/presentation/pages/barcode_scan_screen.dart';
import 'package:mobile_scanner/mobile_scanner.dart';

import '../../helpers/fake_scanner.dart';
import '../../helpers/test_helpers.dart';

BarcodeCapture _capture(String code) =>
    BarcodeCapture(barcodes: [Barcode(rawValue: code)]);

void main() {
  const pickerChannel = MethodChannel('plugins.flutter.io/image_picker');
  late FakeScanner scanner;

  setUp(() {
    scanner = FakeScanner();
    MobileScannerPlatform.instance = scanner;
  });

  void mockPicker(WidgetTester tester, String? path) {
    final messenger = tester.binding.defaultBinaryMessenger;
    messenger.setMockMethodCallHandler(pickerChannel, (_) async => path);
    addTearDown(() => messenger.setMockMethodCallHandler(pickerChannel, null));
  }

  /// Không dùng pumpAndSettle vì vạch quét chạy liên tục.
  Future<void> settle(WidgetTester tester) async {
    for (var i = 0; i < 5; i++) {
      await tester.pump(const Duration(milliseconds: 100));
    }
  }

  Future<void> open(WidgetTester tester) async {
    tester.view.physicalSize = const Size(360, 740);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(localizedApp(const BarcodeScanScreen()));
    await settle(tester);
  }

  Future<void> tap(WidgetTester tester, String label) async {
    await tester.tap(find.text(label));
    await settle(tester);
  }

  /// Đợi toast và thời gian chờ quét lại kết thúc.
  Future<void> finish(WidgetTester tester) async {
    await tester.pump(const Duration(seconds: 4));
    await settle(tester);
  }

  testWidgets('quét được mã thì hiện toast, mã còn trong khung thì không lặp', (
    tester,
  ) async {
    await open(tester);
    scanner.barcodes.add(_capture('BN-001'));
    await settle(tester);
    expect(find.text('Quét thành công'), findsOneWidget);
    expect(find.text('BN-001'), findsOneWidget);

    // Mã nằm yên trong khung 5 giây: toast tắt rồi không hiện lại.
    for (var i = 0; i < 10; i++) {
      scanner.barcodes.add(_capture('BN-001'));
      await tester.pump(const Duration(milliseconds: 500));
    }
    expect(find.text('BN-001'), findsNothing);

    // Mã rời khung đủ lâu rồi quét lại thì báo lại.
    await tester.pump(const Duration(seconds: 3));
    scanner.barcodes.add(_capture('BN-001'));
    await settle(tester);
    expect(find.text('BN-001'), findsOneWidget);
    await finish(tester);
  });

  testWidgets('bật flash và đổi camera', (tester) async {
    await open(tester);
    expect(find.byIcon(Icons.flash_off), findsOneWidget);
    await tap(tester, 'Đèn flash');
    expect(find.byIcon(Icons.flash_on), findsOneWidget);

    await tap(tester, 'Đổi camera');
    expect(scanner.starts, [CameraFacing.back, CameraFacing.front]);
  });

  testWidgets('thu phóng bằng nút, đổi camera thì về 1x', (tester) async {
    await open(tester);
    await tester.tap(find.byTooltip('Phóng to'));
    await settle(tester);
    expect(find.text('1.5x'), findsOneWidget);
    expect(scanner.zooms.last, closeTo(0.5 / 9, 0.001));

    await tap(tester, 'Đổi camera');
    expect(find.text('1.0x'), findsOneWidget);
  });

  testWidgets('chụm hai ngón để phóng to', (tester) async {
    await open(tester);
    final a = await tester.startGesture(const Offset(150, 200));
    final b = await tester.startGesture(const Offset(210, 200));
    await a.moveTo(const Offset(90, 200));
    await b.moveTo(const Offset(270, 200));
    await settle(tester);
    await a.up();
    await b.up();
    await settle(tester);
    expect(find.text('1.0x'), findsNothing);
    expect(scanner.zooms.last, greaterThan(0));
  });

  testWidgets('ra nền thì tắt camera, quay lại vẫn giữ camera trước', (
    tester,
  ) async {
    await open(tester);
    await tap(tester, 'Đổi camera');
    final stopsBefore = scanner.stops;

    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.inactive);
    await settle(tester);
    expect(scanner.stops, stopsBefore + 1);

    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);
    await settle(tester);
    expect(scanner.starts.last, CameraFacing.front);
    expect(scanner.starts, hasLength(3));
  });

  testWidgets('quét từ ảnh trong thư viện', (tester) async {
    mockPicker(tester, 'anh.png');
    scanner.onAnalyze = (path) async => _capture('TU-ANH');
    await open(tester);
    await tap(tester, 'Thư viện');
    expect(find.text('TU-ANH'), findsOneWidget);
    await finish(tester);
  });

  testWidgets('ảnh không có mã, ảnh lỗi, huỷ chọn đều có thông báo', (
    tester,
  ) async {
    mockPicker(tester, 'anh.png');
    scanner.onAnalyze = (_) async => null;
    await open(tester);
    await tap(tester, 'Thư viện');
    expect(find.text('Không tìm thấy mã trong ảnh này'), findsOneWidget);
    await finish(tester);

    scanner.onAnalyze = (_) async => throw PlatformException(code: 'loi');
    await tap(tester, 'Thư viện');
    expect(find.text('Không đọc được ảnh. Vui lòng thử lại!'), findsOneWidget);
    await finish(tester);

    mockPicker(tester, null);
    await tap(tester, 'Thư viện');
    expect(find.text('Đã huỷ chọn ảnh'), findsOneWidget);
    await finish(tester);
  });

  testWidgets('từ chối quyền camera: hướng dẫn mở Cài đặt, không hỏi lại', (
    tester,
  ) async {
    scanner.startError = MobileScannerErrorCode.permissionDenied;
    await open(tester);
    expect(find.text('Mở Cài đặt'), findsOneWidget);

    scanner.startError = null;
    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.inactive);
    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);
    await settle(tester);
    expect(scanner.starts, isEmpty);
  });

  testWidgets('camera lỗi thì bấm Thử lại để mở lại', (tester) async {
    scanner.startError = MobileScannerErrorCode.genericError;
    await open(tester);
    scanner.startError = null;
    await tap(tester, 'Thử lại');
    expect(scanner.starts, [CameraFacing.back]);
    expect(find.text('Thử lại'), findsNothing);
  });
}
