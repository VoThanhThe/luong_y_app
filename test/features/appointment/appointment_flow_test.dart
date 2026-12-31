import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:luong_y_app/core/router/app_routes.dart';
import 'package:luong_y_app/features/appointment/presentation/screens/appointment_detail_screen.dart';
import 'package:luong_y_app/features/appointment/presentation/screens/appointment_payment_screen.dart';
import 'package:luong_y_app/features/appointment/presentation/screens/appointment_screen.dart';
import 'package:luong_y_app/features/appointment/presentation/screens/appointment_ticket_screen.dart';
import 'package:luong_y_app/features/appointment/presentation/screens/booking_screen.dart';
import 'package:luong_y_app/features/appointment/presentation/screens/catalog_picker_screen.dart';
import 'package:luong_y_app/features/appointment/presentation/screens/doctor_picker_screen.dart';
import 'package:luong_y_app/features/appointment/presentation/screens/reschedule_screen.dart';
import 'package:luong_y_app/features/appointment/presentation/screens/symptom_check_screen.dart';
import 'package:luong_y_app/features/appointment/presentation/widgets/appointment_card.dart';
import 'package:luong_y_app/features/appointment/presentation/widgets/choice_tile.dart';
import 'package:luong_y_app/features/appointment/presentation/widgets/ticket_paper.dart';
import 'package:luong_y_app/features/appointment/presentation/widgets/ticket_printer.dart';
import 'package:luong_y_app/features/appointment/presentation/widgets/week_date_picker.dart';
import 'package:luong_y_app/features/navigation/widgets/app_bottom_bar.dart';
import 'package:luong_y_app/main.dart';
import 'package:mocktail/mocktail.dart';

import '../../helpers/test_helpers.dart';

void main() {
  /// Không dùng pumpAndSettle vì vòng tải chạy liên tục.
  Future<void> settle(WidgetTester tester) async {
    for (var i = 0; i < 12; i++) {
      await tester.pump(const Duration(milliseconds: 100));
    }
  }

  Future<void> tap(WidgetTester tester, Finder finder) async {
    await tester.ensureVisible(finder);
    await tester.pump();
    await tester.tap(finder);
    await settle(tester);
  }

  Future<void> closeToasts(WidgetTester tester) async {
    await tester.pump(const Duration(seconds: 5));
    await settle(tester);
  }

  Future<void> openTab(
    WidgetTester tester, {
    Size size = const Size(412, 915),
    String language = 'vi',
    String label = 'Lịch hẹn',
  }) async {
    final original = FlutterError.onError;
    FlutterError.onError = (details) {
      if (details.exception is NetworkImageLoadException) return;
      // Trang chủ (nằm dưới các tab) vốn tràn trên máy rất hẹp.
      if (details.toString().contains('home_screen.dart')) return;
      original?.call(details);
    };
    addTearDown(() => FlutterError.onError = original);
    tester.view.physicalSize = size;
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final auth = MockAuthRepository();
    when(auth.restoreSession).thenAnswer((_) async => testSession);
    await setUpDependencies(
      preferences: await createPreferences({
        'is_onboarding_completed': true,
        'language': language,
      }),
      repository: auth,
    );
    await tester.pumpWidget(const MyApp());
    await settle(tester);
    await tap(
      tester,
      find.descendant(
        of: find.byType(AppBottomBar),
        matching: find.text(label),
      ),
    );
    expect(find.byType(AppointmentScreen), findsOneWidget);
  }

  Finder tabNamed(String label) =>
      find.descendant(of: find.byType(TabBar), matching: find.text(label));

  /// Ngày làm việc đầu tiên, vì chủ nhật không có giờ khám.
  Future<void> pickFirstFreeSlot(WidgetTester tester) async {
    final slots = find.byWidgetPredicate(
      (widget) =>
          widget is ChoiceButton &&
          widget.onTap != null &&
          widget.label.contains(':'),
    );
    if (slots.evaluate().isEmpty) {
      final days = find.byWidgetPredicate(
        (widget) =>
            widget is WeekDayCell && widget.isEnabled && !widget.isSelected,
      );
      // Ngày đang chọn là chủ nhật thì ngày kế tiếp nằm ở tuần sau.
      await tap(tester, find.byIcon(Icons.chevron_right));
      await tap(tester, days.first);
    }
    await tap(tester, slots.first);
  }

  testWidgets('bốn tab, mỗi trạng thái có đúng nút', (tester) async {
    await openTab(tester);
    expect(find.byType(AppointmentCard), findsNWidgets(2));
    expect(find.text('Chưa thanh toán'), findsOneWidget);
    expect(find.text('Thanh toán'), findsOneWidget);

    await tap(tester, tabNamed('Chờ tiếp nhận'));
    expect(find.text('Còn 3 ngày'), findsOneWidget);
    for (final label in ['Hủy lịch', 'Đổi lịch', 'Phiếu khám']) {
      expect(find.text(label), findsOneWidget);
    }

    await tap(tester, tabNamed('Hoàn tất'));
    expect(find.text('Xem kết quả'), findsOneWidget);
    expect(find.text('Đặt lại'), findsNWidgets(2));

    await tap(tester, tabNamed('Đã hủy'));
    expect(find.text('Bạn đã hủy'), findsOneWidget);
    expect(find.text('Phòng khám từ chối'), findsOneWidget);
  });

  testWidgets('bốn tab rộng bằng nhau', (tester) async {
    await openTab(tester, size: const Size(320, 640));
    final cells = find.descendant(
      of: find.byType(TabBar),
      matching: find.byType(InkWell),
    );
    expect(cells, findsNWidgets(4));
    final first = tester.getRect(cells.first);
    for (var i = 1; i < 4; i++) {
      final rect = tester.getRect(cells.at(i));
      expect(rect.width, closeTo(first.width, 0.01));
      expect(rect.left, closeTo(first.left + first.width * i, 0.01));
    }
    expect(
      tester.widget<Text>(tabNamed('Chờ tiếp nhận')).overflow,
      TextOverflow.ellipsis,
    );
  });

  testWidgets('đặt lịch đủ 5 bước rồi về danh sách', (tester) async {
    await openTab(tester);
    await tap(tester, find.byIcon(Icons.add_circle));
    expect(find.byType(BookingScreen), findsOneWidget);

    // Thiếu thông tin thì ở lại và báo lỗi.
    await tap(tester, find.text('Tiếp tục chọn lịch'));
    expect(find.text('Vui lòng chọn có hoặc không'), findsOneWidget);
    expect(find.text('Vui lòng mô tả tình trạng bệnh'), findsOneWidget);

    await tap(tester, find.widgetWithText(ChoiceTile, 'Có'));
    await tap(tester, find.widgetWithText(ChoiceTile, 'Không'));
    ChoiceTile tile(String label) =>
        tester.widget(find.widgetWithText(ChoiceTile, label));
    expect(tile('Có').isSelected, isFalse);
    expect(tile('Không').isSelected, isTrue);
    await tester.enterText(find.byType(TextFormField).last, 'Đau lưng');
    await tap(tester, find.text('Tiếp tục chọn lịch'));

    await tap(tester, find.text('Chọn').last);
    expect(find.byType(CatalogPickerScreen), findsOneWidget);
    await tap(tester, find.text('Y học cổ truyền').last);
    expect(find.byType(CatalogPickerScreen), findsNothing);
    // Mặc định để phòng khám sắp xếp; quay lại không xác nhận thì giữ nguyên.
    await tap(tester, find.text('Phòng khám sắp xếp bác sĩ'));
    expect(find.byType(DoctorPickerScreen), findsOneWidget);
    expect(
      tester
          .widget<RadioGroup<DoctorChoice>>(
            find.byType(RadioGroup<DoctorChoice>),
          )
          .groupValue,
      const DoctorChoice(null),
    );
    await tap(tester, find.text('BS. Trần Minh Khoa'));
    await tap(tester, find.byIcon(Icons.arrow_back));
    expect(find.text('Phòng khám sắp xếp bác sĩ'), findsOneWidget);

    await tap(tester, find.text('Phòng khám sắp xếp bác sĩ'));
    await tap(tester, find.text('BS. Trần Minh Khoa'));
    await tap(tester, find.text('Xác nhận bác sĩ'));
    expect(find.byType(DoctorPickerScreen), findsNothing);
    expect(find.text('BS. Trần Minh Khoa'), findsOneWidget);
    await pickFirstFreeSlot(tester);
    await tap(tester, find.text('Tiếp tục kiểm tra'));

    // Quay lại không mất dữ liệu.
    await tap(tester, find.byIcon(Icons.arrow_back));
    await tap(tester, find.byIcon(Icons.arrow_back));
    expect(find.text('Đau lưng'), findsOneWidget);
    await tap(tester, find.text('Tiếp tục chọn lịch'));
    await tap(tester, find.text('Tiếp tục kiểm tra'));

    await tap(tester, find.byType(Checkbox));
    await tap(tester, find.text('Xác nhận và thanh toán'));
    expect(find.byType(AppointmentPaymentScreen), findsOneWidget);
    expect(find.byType(BookingScreen), findsNothing);
    expect(find.textContaining('Giữ chỗ còn 14:'), findsOneWidget);

    await tap(tester, find.text('Kiểm tra thanh toán'));
    expect(find.byType(AppointmentTicketScreen), findsOneWidget);
    expect(find.byType(AppointmentPaymentScreen), findsNothing);
    expect(find.text('ĐÃ THANH TOÁN'), findsOneWidget);
    expect(find.byType(TicketPrinter), findsOneWidget);
    // Đang in thì chưa có nút tải.
    expect(find.text('Tải hoặc chia sẻ PDF'), findsNothing);
    await settle(tester);
    await settle(tester);
    expect(
      tester
          .widget<SizeTransition>(find.byType(SizeTransition))
          .sizeFactor
          .value,
      1,
    );

    expect(find.text('Tải hoặc chia sẻ PDF').hitTestable(), findsOneWidget);

    await tap(tester, find.text('Về danh sách lịch hẹn'));
    await tap(tester, tabNamed('Chờ tiếp nhận'));
    expect(find.byType(AppointmentCard), findsNWidgets(2));
  });

  testWidgets('chọn bệnh viện theo khu vực, tìm không cần dấu', (tester) async {
    await openTab(tester);
    await tap(tester, find.byIcon(Icons.add_circle));
    await tap(tester, find.text('Bệnh viện Hoàn Mỹ Sài Gòn'));
    expect(find.byType(CatalogPickerScreen), findsOneWidget);
    expect(find.text('Hồ Chí Minh (4)'), findsOneWidget);
    expect(find.text('Hà Nội (2)'), findsOneWidget);
    expect(find.byIcon(Icons.check_circle), findsOneWidget);

    await tester.enterText(find.byType(TextField), 'khong co');
    await settle(tester);
    expect(find.text('Không tìm thấy kết quả phù hợp'), findsOneWidget);

    await tester.enterText(find.byType(TextField), 'da nang');
    await settle(tester);
    expect(find.text('Đà Nẵng (2)'), findsOneWidget);
    expect(find.textContaining('Hồ Chí Minh'), findsNothing);

    await tap(tester, find.text('Bệnh viện Hoàn Mỹ Đà Nẵng'));
    expect(find.byType(CatalogPickerScreen), findsNothing);
    expect(find.text('Bệnh viện Hoàn Mỹ Đà Nẵng'), findsOneWidget);
  });

  testWidgets('mở thẳng màn chọn bằng đường dẫn thì về đặt lịch', (
    tester,
  ) async {
    await openTab(tester);
    final router = GoRouter.of(tester.element(find.byType(TabBar)));
    for (final path in [
      AppRoutes.bookingClinic,
      AppRoutes.bookingDepartment,
      AppRoutes.bookingDoctor,
      AppRoutes.bookingSymptoms,
    ]) {
      router.go(path);
      await settle(tester);
      expect(find.byType(CatalogPickerScreen), findsNothing);
      expect(find.byType(BookingScreen), findsOneWidget);
    }
  });

  testWidgets('kiểm tra triệu chứng quy ra chuyên khoa và điền vào form', (
    tester,
  ) async {
    await openTab(tester);
    await tap(tester, tabNamed('Hoàn tất'));
    await tap(tester, find.text('Đặt lại').first);
    await tap(tester, find.text('Tiếp tục chọn lịch'));
    await tap(tester, find.text('Kiểm tra triệu chứng'));
    expect(find.byType(SymptomCheckScreen), findsOneWidget);
    // Người khám là nam nên không hỏi triệu chứng của nữ.
    await tester.enterText(find.byType(TextField), 'kinh nguyet');
    await settle(tester);
    expect(find.byType(FilterChip), findsNothing);

    await tester.enterText(find.byType(TextField), 'ho keo dai');
    await settle(tester);
    await tap(tester, find.text('Ho kéo dài'));
    expect(find.text('Đã chọn 1 triệu chứng'), findsOneWidget);
    await tap(tester, find.text('Xem chuyên khoa phù hợp'));
    expect(find.text('Phù hợp nhất'), findsOneWidget);
    await tap(tester, find.text('Tai mũi họng'));
    await tap(tester, find.text('Chọn chuyên khoa này'));
    expect(find.byType(SymptomCheckScreen), findsNothing);
    expect(find.text('Tai mũi họng'), findsOneWidget);
    expect(find.text('Phòng khám sắp xếp bác sĩ'), findsOneWidget);
  });

  testWidgets('mở lại phiếu từ card thì hiện ngay, không in lại', (
    tester,
  ) async {
    await openTab(tester);
    await tap(tester, tabNamed('Chờ tiếp nhận'));
    await tap(tester, find.text('Phiếu khám'));
    expect(find.byType(TicketPaper), findsOneWidget);
    expect(find.byType(TicketPrinter), findsNothing);
    expect(find.text('Tải hoặc chia sẻ PDF'), findsOneWidget);
    expect(find.text('Phí khám'), findsNothing);
  });

  testWidgets('huỷ từ card: phải chọn lý do, huỷ xong sang tab Đã hủy', (
    tester,
  ) async {
    await openTab(tester);
    await tap(tester, tabNamed('Chờ tiếp nhận'));
    await tap(tester, find.text('Hủy lịch'));
    expect(find.byType(AppointmentDetailScreen), findsOneWidget);
    expect(find.text('Hủy lịch hẹn này?'), findsOneWidget);

    final confirm = find.descendant(
      of: find.byType(BottomSheet),
      matching: find.widgetWithText(ElevatedButton, 'Hủy lịch'),
    );
    expect(tester.widget<ElevatedButton>(confirm).onPressed, isNull);
    await tap(tester, find.text('Bận việc đột xuất'));
    await tap(tester, confirm);
    expect(find.text('Đã hủy lịch hẹn'), findsOneWidget);
    await closeToasts(tester);

    await tap(tester, find.byIcon(Icons.arrow_back));
    expect(find.byType(AppointmentCard), findsNothing);
    expect(find.text('Chưa có lịch hẹn nào'), findsOneWidget);
  });

  testWidgets('chi tiết lịch đã hủy hiện lý do của người dùng và phòng khám', (
    tester,
  ) async {
    await openTab(tester);
    await tap(tester, tabNamed('Đã hủy'));
    for (final (outcome, reason) in [
      ('Bạn đã hủy', 'Bận việc đột xuất'),
      (
        'Phòng khám từ chối',
        'Bác sĩ có lịch đột xuất, chưa có người khám thay.',
      ),
    ]) {
      await tap(tester, find.text(outcome));
      expect(find.text('Lý do hủy'), findsOneWidget);
      expect(find.text(reason), findsOneWidget);
      await tap(tester, find.byIcon(Icons.arrow_back));
    }
  });

  testWidgets('đổi lịch từ chi tiết: chi tiết cập nhật, hết quyền đổi', (
    tester,
  ) async {
    await openTab(tester);
    await tap(tester, tabNamed('Chờ tiếp nhận'));
    await tap(tester, find.text('Cơ xương khớp'));
    await tap(tester, find.text('Đổi lịch'));
    expect(find.byType(RescheduleScreen), findsOneWidget);
    await pickFirstFreeSlot(tester);
    await tap(tester, find.text('Xác nhận đổi lịch'));
    expect(find.byType(RescheduleScreen), findsNothing);
    expect(find.byType(AppointmentDetailScreen), findsOneWidget);
    expect(find.text('Đổi lịch'), findsNothing);
    await closeToasts(tester);
  });

  testWidgets('đặt lại điền sẵn thông tin cũ', (tester) async {
    await openTab(tester);
    await tap(tester, tabNamed('Hoàn tất'));
    await tap(tester, find.text('Đặt lại').first);
    expect(find.byType(BookingScreen), findsOneWidget);
    expect(find.text('Đau vai gáy khoảng một tuần'), findsOneWidget);
  });

  for (final (language, label) in [
    ('vi', 'Lịch hẹn'),
    ('en', 'Appointments'),
  ]) {
    testWidgets('máy hẹp không tràn ($language)', (tester) async {
      await openTab(
        tester,
        size: const Size(320, 640),
        language: language,
        label: label,
      );
      for (var i = 1; i < 4; i++) {
        await tap(tester, find.byType(Tab).at(i));
      }
      await tap(tester, find.byType(Tab).first);
      final router = GoRouter.of(tester.element(find.byType(TabBar)));
      for (final path in [
        AppRoutes.booking,
        AppRoutes.appointmentDetail('3'),
        AppRoutes.appointmentPayment('1'),
        AppRoutes.appointmentTicket('3'),
        AppRoutes.appointmentReschedule('3'),
      ]) {
        router.go(path);
        await settle(tester);
        expect(tester.takeException(), isNull, reason: path);
      }
    });
  }
}
