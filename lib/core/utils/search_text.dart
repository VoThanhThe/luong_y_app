const _accents = {
  'a': 'àáảãạăằắẳẵặâầấẩẫậ',
  'e': 'èéẻẽẹêềếểễệ',
  'i': 'ìíỉĩị',
  'o': 'òóỏõọôồốổỗộơờớởỡợ',
  'u': 'ùúủũụưừứửữự',
  'y': 'ỳýỷỹỵ',
  'd': 'đ',
};

final _plainOf = {
  for (final MapEntry(key: plain, value: letters) in _accents.entries)
    for (final letter in letters.split('')) letter: plain,
};

/// Chữ thường, bỏ dấu tiếng Việt: "Đà Nẵng" → "da nang".
String toSearchText(String value) {
  final buffer = StringBuffer();
  for (final letter in value.toLowerCase().split('')) {
    // Dấu tách rời (bàn phím iOS có thể gửi dạng này) thì bỏ.
    final code = letter.codeUnitAt(0);
    if (code >= 0x300 && code <= 0x36f) continue;
    buffer.write(_plainOf[letter] ?? letter);
  }
  return buffer.toString();
}

/// Có đủ mọi từ của [query] trong [text], không phân biệt dấu và thứ tự.
bool matchesSearch(String text, String query) {
  final target = toSearchText(text);
  return toSearchText(
    query,
  ).split(RegExp(r'\s+')).every((word) => target.contains(word));
}
