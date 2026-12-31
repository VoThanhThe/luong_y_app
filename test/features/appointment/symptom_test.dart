import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:luong_y_app/features/appointment/data/repositories/local_appointment_repository.dart';
import 'package:luong_y_app/features/appointment/domain/entities/appointment.dart';
import 'package:luong_y_app/features/appointment/domain/entities/symptom.dart';
import 'package:luong_y_app/features/appointment/presentation/screens/symptom_check_screen.dart';
import 'package:luong_y_app/features/appointment/presentation/widgets/department_suggestion_sheet.dart';

import '../../helpers/test_helpers.dart';

void main() {
  const a = CatalogItem(id: 'a', name: 'Khoa A');
  const b = CatalogItem(id: 'b', name: 'Khoa B');
  const c = CatalogItem(id: 'c', name: 'Khoa C');
  Symptom symptom(String id, List<String> departmentIds) =>
      Symptom(id: id, name: id, group: 'g', departmentIds: departmentIds);

  group('suggestDepartments', () {
    List<String> ids(List<Symptom> selected, {int limit = 3}) => [
      for (final item in suggestDepartments(
        selected: selected,
        departments: const [a, b, c],
        limit: limit,
      ))
        item.department.id,
    ];

    test('khoa ưu tiên và khớp nhiều triệu chứng đứng trước', () {
      expect(
        ids([
          symptom('1', ['b', 'a']),
        ]),
        ['b', 'a'],
      );
      expect(
        ids([
          symptom('1', ['a', 'c']),
          symptom('2', ['b', 'c']),
        ]),
        ['c', 'a', 'b'],
      );
    });

    test('bằng điểm giữ thứ tự danh mục, tôn trọng giới hạn', () {
      final selected = [
        symptom('1', ['c']),
        symptom('2', ['a']),
      ];
      expect(ids(selected), ['a', 'c']);
      expect(ids(selected, limit: 1), ['a']);
    });

    test('không chọn gì hoặc khoa không có trong danh mục thì rỗng', () {
      expect(ids([]), isEmpty);
      expect(
        ids([
          symptom('1', ['x']),
        ]),
        isEmpty,
      );
    });
  });

  test('dữ liệu mẫu: mã đúng, khoa nào cũng có bác sĩ', () async {
    final catalog = await LocalAppointmentRepository(
      latency: Duration.zero,
    ).getCatalog();
    final ids = {for (final item in catalog.departments) item.id};
    expect(ids, hasLength(catalog.departments.length));
    for (final department in catalog.departments) {
      expect(
        catalog.doctorsOf(department),
        isNotEmpty,
        reason: department.name,
      );
    }
    expect({
      for (final item in catalog.doctors) item.id,
    }, hasLength(catalog.doctors.length));
    expect({
      for (final item in catalog.symptoms) item.id,
    }, hasLength(catalog.symptoms.length));
    for (final item in catalog.symptoms) {
      expect(item.departmentIds, isNotEmpty);
      expect(ids.containsAll(item.departmentIds), isTrue, reason: item.name);
    }
  });

  for (final language in ['vi', 'en', 'zh']) {
    testWidgets('máy hẹp: cảnh báo khẩn cấp và gợi ý không tràn ($language)', (
      tester,
    ) async {
      tester.view.physicalSize = const Size(320, 640);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      final catalog = (await tester.runAsync(
        LocalAppointmentRepository(latency: Duration.zero).getCatalog,
      ))!;
      await tester.pumpWidget(
        localizedApp(
          SymptomCheckScreen(
            args: SymptomCheckArgs(
              symptoms: catalog.symptoms,
              departments: catalog.departments,
            ),
          ),
          locale: Locale(language),
        ),
      );
      await tester.pumpAndSettle();
      final confirm = find.byType(ElevatedButton);
      expect(tester.widget<ElevatedButton>(confirm).onPressed, isNull);

      await tester.enterText(find.byType(TextField), 'kho tho');
      await tester.pumpAndSettle();
      expect(find.byIcon(Icons.emergency), findsNothing);
      await tester.tap(find.text('Khó thở'));
      await tester.pumpAndSettle();
      expect(find.byIcon(Icons.emergency), findsOneWidget);

      await tester.tap(confirm);
      await tester.pumpAndSettle();
      expect(find.byType(DepartmentSuggestionSheet), findsOneWidget);
      expect(find.text('Hô hấp'), findsOneWidget);
      expect(find.text('Tim mạch'), findsOneWidget);
      expect(tester.takeException(), isNull);
    });
  }
}
