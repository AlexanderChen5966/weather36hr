import 'location_aliases.dart';

/// 正規化使用者輸入的地名，並保留原始與標準寫法。
class NormalizedLocation {
  const NormalizedLocation({
    required this.original,
    required this.trimmed,
    required this.canonical,
    required this.aliasApplied,
  });

  final String original;
  final String trimmed;
  final String canonical;
  final bool aliasApplied;
}

/// 依筆記整理輸入；若不可用則回傳 null，讓呼叫端觸發 `InvalidInputError`。
NormalizedLocation? normalizeLocationInput(String input) {
  final original = input;
  final trimmed = _collapseWhitespace(input);
  if (trimmed.isEmpty) {
    return null;
  }

  if (_containsInvalidCharacters(trimmed)) {
    return null;
  }

  final canonical = canonicalizeTaiVariants(trimmed);
  return NormalizedLocation(
    original: original,
    trimmed: trimmed,
    canonical: canonical,
    aliasApplied: canonical != trimmed,
  );
}

String _collapseWhitespace(String value) {
  final replaced = value.replaceAll(RegExp(r'[\u3000\s]+'), ' ').trim();
  return replaced;
}

bool _containsInvalidCharacters(String value) {
  // 允許中文、空白與部分地名常見的間隔點。
  final pattern = RegExp(r'^[\u4E00-\u9FFF\s·]+$');
  return !pattern.hasMatch(value);
}
