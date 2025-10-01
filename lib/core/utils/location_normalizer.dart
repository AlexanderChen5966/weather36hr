import 'location_aliases.dart';

/// Normalizes user-provided location strings and returns both canonical and raw
/// representations.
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

/// Sanitizes [input] according to normalization notes. Returns `null` when the
/// input is unusable and should trigger `InvalidInputError`.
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
  // Allow CJK characters, whitespace, and the middot used in some names.
  final pattern = RegExp(r'^[\u4E00-\u9FFF\s·]+$');
  return !pattern.hasMatch(value);
}
