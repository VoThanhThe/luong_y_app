import 'package:flutter_test/flutter_test.dart';
import 'package:luong_y_app/core/utils/search_text.dart';

void main() {
  test('bỏ dấu tiếng Việt, kể cả dấu tách rời', () {
    expect(toSearchText('Đà Nẵng'), 'da nang');
    expect(toSearchText('Nội tổng quát, Thủ Đức'), 'noi tong quat, thu duc');
    expect(toSearchText('Ha\u0300 No\u0323\u0302i'), 'ha noi');
  });

  test('khớp không cần dấu, không cần đúng thứ tự', () {
    const name = 'Bệnh viện Hoàn Mỹ Đà Nẵng';
    for (final query in ['', 'da nang', 'ĐÀ NẴNG', 'nang  hoan my']) {
      expect(matchesSearch(name, query), isTrue, reason: query);
    }
    expect(matchesSearch(name, 'hà nội'), isFalse);
  });
}
