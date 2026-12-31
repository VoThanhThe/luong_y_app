import 'package:equatable/equatable.dart';

import 'appointment.dart';

/// Triệu chứng để người dùng chọn khi chưa biết khám khoa nào.
class Symptom extends Equatable {
  const Symptom({
    required this.id,
    required this.name,
    required this.group,
    required this.departmentIds,
    this.isUrgent = false,
    this.onlyFor,
  });

  final String id;
  final String name;

  /// Vùng cơ thể, dùng để gom nhóm.
  final String group;

  /// Chuyên khoa nên khám, phù hợp nhất đứng trước.
  final List<String> departmentIds;

  /// Dấu hiệu có thể nguy hiểm: nhắc đi cấp cứu thay vì chờ lịch.
  final bool isUrgent;

  /// `null` là dành cho mọi giới tính.
  final Gender? onlyFor;

  @override
  List<Object?> get props => [
    id,
    name,
    group,
    departmentIds,
    isUrgent,
    onlyFor,
  ];
}

class DepartmentSuggestion extends Equatable {
  const DepartmentSuggestion({required this.department, required this.matches});

  final CatalogItem department;

  /// Các triệu chứng đã chọn dẫn tới chuyên khoa này.
  final List<Symptom> matches;

  @override
  List<Object?> get props => [department, matches];
}

/// Quy triệu chứng ra chuyên khoa, phù hợp nhất đứng đầu.
///
/// Khoa đứng đầu danh sách của một triệu chứng được 3 điểm, kế tiếp 2 rồi 1.
/// Bằng điểm thì giữ thứ tự của [departments].
List<DepartmentSuggestion> suggestDepartments({
  required Iterable<Symptom> selected,
  required List<CatalogItem> departments,
  int limit = 3,
}) {
  final results = <({DepartmentSuggestion item, int score, int order})>[];
  for (final (order, department) in departments.indexed) {
    final matches = <Symptom>[];
    var score = 0;
    for (final symptom in selected) {
      final rank = symptom.departmentIds.indexOf(department.id);
      if (rank < 0) continue;
      matches.add(symptom);
      score += rank < 2 ? 3 - rank : 1;
    }
    if (matches.isEmpty) continue;
    results.add((
      item: DepartmentSuggestion(department: department, matches: matches),
      score: score,
      order: order,
    ));
  }
  results.sort((a, b) {
    final byScore = b.score.compareTo(a.score);
    return byScore != 0 ? byScore : a.order.compareTo(b.order);
  });
  return [for (final result in results.take(limit)) result.item];
}
