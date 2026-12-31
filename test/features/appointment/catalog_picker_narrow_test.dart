import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:luong_y_app/features/appointment/data/repositories/local_appointment_repository.dart';
import 'package:luong_y_app/features/appointment/domain/entities/appointment.dart';
import 'package:luong_y_app/features/appointment/presentation/screens/catalog_picker_screen.dart';
import 'package:luong_y_app/features/appointment/presentation/screens/doctor_picker_screen.dart';

import '../../helpers/test_helpers.dart';

void main() {
  for (final language in ['vi', 'en', 'zh']) {
    testWidgets('máy hẹp không tràn: bác sĩ ($language)', (tester) async {
      tester.view.physicalSize = const Size(320, 640);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      const doctor = Doctor(id: 'd', name: 'BS. A', departmentId: 'k');
      await tester.pumpWidget(
        localizedApp(
          const DoctorPickerScreen(
            args: DoctorPickerArgs(doctors: [doctor], selected: doctor),
          ),
          locale: Locale(language),
        ),
      );
      expect(
        tester
            .widget<RadioGroup<DoctorChoice>>(
              find.byType(RadioGroup<DoctorChoice>),
            )
            .groupValue,
        const DoctorChoice(doctor),
      );
      expect(tester.takeException(), isNull);
    });
    for (final kind in CatalogPickerKind.values) {
      testWidgets('máy hẹp không tràn: ${kind.name} ($language)', (
        tester,
      ) async {
        tester.view.physicalSize = const Size(320, 640);
        tester.view.devicePixelRatio = 1;
        addTearDown(tester.view.reset);
        final catalog = (await tester.runAsync(
          LocalAppointmentRepository(latency: Duration.zero).getCatalog,
        ))!;
        final items = kind == CatalogPickerKind.clinic
            ? catalog.clinics
            : catalog.departments;
        await tester.pumpWidget(
          localizedApp(
            CatalogPickerScreen(
              kind: kind,
              args: CatalogPickerArgs(items: items, selected: items.first),
            ),
            locale: Locale(language),
          ),
        );
        await tester.pumpAndSettle();
        expect(find.text(items.first.name), findsOneWidget);
        expect(tester.takeException(), isNull);
      });
    }
  }
}
